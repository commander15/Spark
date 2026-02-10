set(TMP_INSTALL_PREFIX ${PROJECT_BINARY_DIR}/Spark)
set_directory_properties(PROPERTIES ADDITIONAL_CLEAN_FILES ${TMP_INSTALL_PREFIX})

set(SPARK_LIBRARIES)
set(SPARK_CMAKE_ARGS)

include(ExternalProject)

function(spark_init)
    set(options)
    set(oneValueArgs)
    set(multiValueArgs FORWARD)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    set(VARS)
    foreach (var ${ARG_FORWARD})
        set(NAME ${var})
        set(VAL  ${${var}})
        set(TYPE "STRING")

        if (NAME STREQUAL CMAKE_PREFIX_PATH)
            list(PREPEND VAL ${TMP_INSTALL_PREFIX}/lib/cmake)
        endif()

        list(APPEND VARS "-D${NAME}:${TYPE}=${VAL}")
    endforeach()
    set(SPARK_CMAKE_ARGS ${SPARK_CMAKE_ARGS} ${VARS} PARENT_SCOPE)

    _spark_call(show_libs)
    _spark_call(build_gtest)
    # _spark_call(build_super_module)
    _spark_call(install_libs)
endfunction()

function(spark_go name version)
    set(options)
    set(oneValueArgs GIT_REPO GIT_TAG)
    set(multiValueArgs DEPENDENCIES CMAKE_ARGS)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    # Macro
    string(TOUPPER ${name} MACRO)

    # Git
    set(REPO_GIT commander15/${name})
    set(REPO_README https://raw.githubusercontent.com/${REPO_GIT}/refs/heads/main/README.md)

    file(MAKE_DIRECTORY ${TMP_INSTALL_PREFIX}/share/Spark)
    set(README_FILE ${TMP_INSTALL_PREFIX}/share/Spark/${name}.md)
    file(DOWNLOAD ${REPO_README} ${README_FILE})

    ExternalProject_Add(${name}
        GIT_REPOSITORY ${ARG_GIT_REPO}
        GIT_TAG ${ARG_GIT_TAG}
        CMAKE_CACHE_ARGS
            -D${MACRO}_BUILD_TRANSLATIONS:BOOL=${SPARK_BUILD_TRANSLATIONS}
            -D${MACRO}_BUILD_TESTS:BOOL=${SPARK_BUILD_TESTS}
            -D${MACRO}_BUILD_DOC:BOOL=${SPARK_BUILD_DOC}
            -D${MACRO}_BUILD_EXAMPLES:BOOL=${SPARK_BUILD_EXAMPLES}
            -DBUILD_SHARED_LIBS:BOOL=${BUILD_SHARED_LIBS}
            -DCMAKE_INSTALL_PREFIX:PATH=${TMP_INSTALL_PREFIX}
            ${ARG_CMAKE_ARGS} ${SPARK_CMAKE_ARGS}
        TEST_BEFORE_INSTALL
    )

    target_sources(${name} PRIVATE ${README_FILE})

    set(SPARK_${name}_VERSION ${version} PARENT_SCOPE)
    set(SPARK_LIBRARIES ${SPARK_LIBRARIES} ${name} PARENT_SCOPE)

    _spark_call(enforce_dependencies ${name} ${ARG_DEPENDENCIES} GTest)
endfunction()

function(_spark_enforce_dependencies target)
    add_dependencies(${target} GTest ${ARGN})
endfunction()

function(_spark_show_libs)
    set(LIBS)
    foreach (LIB ${SPARK_LIBRARIES})
        set(NAME ${LIB})
        set(VERS ${SPARK_${LIB}_VERSION})
        list(APPEND LIBS "   - ${NAME} ${VERS}")
    endforeach()

    list(JOIN LIBS "\n" LIBS)
    message(STATUS "Spark ${PROJECT_VERSION}\n${LIBS}")
endfunction()

function(_spark_build_gtest)
    set(GTEST_VERSION "1.14.0" CACHE STRING "Google Test Version")

    ExternalProject_Add(GTest
        GIT_REPOSITORY https://github.com/google/googletest.git
        GIT_TAG v${GTEST_VERSION}
        CMAKE_CACHE_ARGS
            -DCMAKE_INSTALL_PREFIX:PATH=${TMP_INSTALL_PREFIX}
    )
endfunction()

function(_spark_build_super_module)
    return()

    spark_go(Spark 1.0.0
        DEPENDENCIES ${SPARK_LIBRARIES}
        CMAKE_ARGS
            -DSPARK_SUPER_HERO:BOOL=OFF
    )
endfunction()

function(_spark_install_libs)
    install(
        DIRECTORY ${TMP_INSTALL_PREFIX}/
        DESTINATION .
        USE_SOURCE_PERMISSIONS
    )
endfunction()
