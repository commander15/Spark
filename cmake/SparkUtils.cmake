option(Spark_SHOW_HEADERS "add headers on targets as sources" ON)

function(spark_add_module module)
    set(options)
    set(oneValueArgs)
    set(multiValueArgs DEPENDENCIES)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    if (NOT ${module} STREQUAL Core)
        list(APPEND ARG_DEPENDENCIES Core)
    endif()

    qt_add_library(${module} ${ARG_UNPARSED_ARGUMENTS})

    set_target_properties(${module}
        PROPERTIES
            OUTPUT_NAME Spark${module}
            VERSION ${PROJECT_VERSION}
    )

    string(TOUPPER MACRO ${module})
    target_compile_definitions(${module}
        PUBLIC  SPARK_${MACRO}_LIB
        PRIVATE SPARK_BUILD
    )

    target_link_libraries(${module} PUBLIC ${ARG_DEPENDENCIES})

    _spark_call(generate_module_headers ${module})
    _spark_call(install_module ${module})
endfunction()

function(_spark_generate_module_headers module)
    generate_target_headers(${module} FOLDER Spark${module})
    target_include_directories(${module} PUBLIC $<INSTALL_INTERFACE:include/Spark${module}>)
endfunction()

function(_spark_install_module module)
    install(TARGETS ${module}
        EXPORT SparkTargets
        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
        PUBLIC_HEADER  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${module}
        PRIVATE_HEADER DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/${module}/private
    )
endfunction()

macro(_spark_call function)
    cmake_language(EVAL CODE "cmake_language(DEFER CALL _spark_${function} ${ARGN})")
endmacro()

function(target_headers target)
    set(options)
    set(oneValueArgs)
    set(multiValueArgs PUBLIC PRIVATE)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    # Adding public headers to the target
    if (ARG_PUBLIC)
        list(TRANSFORM ARG_PUBLIC PREPEND ${CMAKE_CURRENT_SOURCE_DIR}/)
        set_property(TARGET ${target} APPEND PROPERTY PUBLIC_HEADER ${ARG_PUBLIC})
    endif()

    # Adding private headers to the target
    if (ARG_PRIVATE)
        list(TRANSFORM ARG_PRIVATE PREPEND ${CMAKE_CURRENT_SOURCE_DIR}/)
        set_property(TARGET ${target} APPEND PROPERTY PRIVATE_HEADER ${ARG_PRIVATE})
    endif()
    
    if (Spark_SHOW_HEADERS)
        target_sources(${target} PRIVATE ${ARG_PUBLIC} ${ARG_PRIVATE})
    endif()
endfunction()

function(generate_target_headers target)
    set(options)
    set(oneValueArgs DESTINATION FOLDER)
    set(multiValueArgs)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    if (NOT ARG_DESTINATION)
        set(ARG_DESTINATION ${CMAKE_BINARY_DIR}/include)
    endif()

    if (NOT ARG_FOLDER)
        set(destination ${ARG_DESTINATION})
    else()
        set(destination ${ARG_DESTINATION}/${ARG_FOLDER})
    endif()

    # Generating public headers on destination
    get_target_property(PUBLIC_HEADERS ${target} PUBLIC_HEADER)
    if (PUBLIC_HEADERS)
        generate_nested_headers(${destination} ${PUBLIC_HEADERS})
    endif()

    # Generating private headers on destination
    get_target_property(PRIVATE_HEADERS ${target} PRIVATE_HEADER)
    if (PRIVATE_HEADERS)
        generate_nested_headers(${destination}/private ${PRIVATE_HEADERS})
    endif()

    # Adding destination to target's include path
    target_include_directories(${target} PUBLIC $<BUILD_INTERFACE:${ARG_DESTINATION}>)
endfunction()

function(generate_nested_headers destination)
    # Check if the header file exists and generate nested header file accordingly
    foreach (header ${ARGN})
        if (EXISTS ${header})
            file(RELATIVE_PATH path ${destination} ${header})
        elseif (EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/${header})
            file(RELATIVE_PATH path ${destination} ${CMAKE_CURRENT_SOURCE_DIR}/${header})
        else()
            message(FATAL_ERROR "Can't find header file ${header}")
        endif()

        get_filename_component(header ${header} NAME)
        file(WRITE ${destination}/${header} "#include \"${path}\"")
    endforeach()
endfunction()
