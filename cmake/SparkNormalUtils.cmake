function(spark_lib name version)
    set(options)
    set(oneValueArgs DEPENDENCIES)
    set(multiValueArgs CMAKE_ARGS)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    find_package(${name} VERSION ${version} REQUIRED)
endfunction()
