cmake_minimum_required(VERSION 3.30)

project(
    Spark
    VERSION 1.0.0
    DESCRIPTION "The ultimate Qt framework for RAD !"
    HOMEPAGE_URL "commander15.github.io/Spark"
    LANGUAGES CXX C
)

# Spark Modules
set(SPARK_BUILD_CORE                                  ON)
option(SPARK_BUILD_ORM      "Build ORM module"        ON)
option(SPARK_BUILD_NET      "Build Networking module" ON)
option(SPARK_BUILD_WIDGETS  "Build Widgets module"    ON)

# Spark Extras
option(SPARK_BUILD_TESTS    "Build tests"             ON)
option(SPARK_BUILD_DOC      "Build documentation"     ON)
option(SPARK_BUILD_EXAMPLES "Build examples"          ON)

# General
option(BUILD_SHARED "Build shared libs" ON)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Targets output dirs
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_LIBDIR})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_LIBDIR})
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_BINDIR})

# Default install dir
set(SPARK_INSTALL_SUFFIX Spark/${PROJECT_VERSION})
if (LINUX)
    # On Linux systems, we install on /opt
    set(CMAKE_INSTALL_PREFIX "/opt/${SPARK_INSTALL_SUFFIX}/gcc_64" CACHE PATH "install location")
elseif (WIN32)
    # On Windows, we install on system drive
    set(CMAKE_INSTALL_PREFIX "C:/${SPARK_INSTALL_SUFFIX}")
endif()

set(SPARK_DEPENDENCIES)
set(SPARK_QT_MODULES)
macro(spark_dep name version)
    set(options)
    set(oneValueArgs GIT_TAG USED_BY)
    set(multiValueArgs DEPENDENCIES CMAKE_ARGS QT_MODULES)
    cmake_parse_arguments(ARG "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN})

    string(TOUPPER ${ARG_USED_BY} MODULE)

    if (SPARK_BUILD_${MODULE})
        set(SPARK_${name}_VERSION ${version})
        set(SPARK_${name}_DEPENDENCIES ${ARG_DEPENDENCIES})
        set(SPARK_${name}_CMAKE_ARGS ${ARG_CMAKE_ARGS})

        set(SPARK_${name}_GIT_REPO https://github.com/commander15/${name}.git)
        if (ARG_GIT_TAG)
            set(SPARK_${name}_GIT_TAG ${ARG_GIT_TAG})
        else()
            set(SPARK_${name}_GIT_TAG v${version})
        endif()

        list(APPEND SPARK_DEPENDENCIES ${name})

        if (ARG_QT_MODULES)
            list(APPEND SPARK_QT_MODULES ${ARG_QT_MODULES})
        endif()
    endif()
endmacro()

macro(spark_dep_get name)
    set(NAME ${name})
    set(VERSION ${SPARK_${name}_VERSION})
    set(CMAKE_ARGS ${SPARK_${name}_CMAKE_ARGS})
    set(DEPENDENCIES ${SPARK_${name}_DEPENDENCIES})
    set(GIT_REPO ${SPARK_${name}_GIT_REPO})
    set(GIT_TAG ${SPARK_${name}_GIT_TAG})
endmacro()

spark_dep(
    Widgetry 2.1.0
    QT_MODULES Widgets
    DEPENDENCIES Jsoner DataGate
    USED_BY Widgets
)

spark_dep(
    DataGate 3.0.0
    DEPENDENCIES Jsoner
    USED_BY Core
)

spark_dep(
    Jsoner 1.0.0
    USED_BY Core
)

spark_dep(
    RestLink 2.2.4
    QT_MODULES Network
    CMAKE_ARGS
        -DRESTLINK_BUILD_CLI:BOOL=ON
    USED_BY Net
)

spark_dep(
    QEloquent 1.1.0
    GIT_TAG 57a7db5
    QT_MODULES Sql
    USED_BY ORM
)

# Finding Qt
list(REMOVE_DUPLICATES SPARK_QT_MODULES)
find_package(Qt6 REQUIRED COMPONENTS ${SPARK_QT_MODULES})

qt_standard_project_setup(
    I18N_SOURCE_LANGUAGE en
    I18N_TRANSLATED_LANGUAGES en fr
)

# Libraries type must follow BUILD_SHARED_LIBS
if (${Qt6Core_VERSION} VERSION_GREATER_EQUAL 6.7.0)
    qt_policy(SET QTP0003 NEW)
endif()

# CI/CD
include(SparkCI.cmake)

# Utils
include(cmake/SparkUtils.cmake)

option(SPARK_SUPER_HERO "Build with dependencies" OFF)
if (SPARK_SUPER_HERO)
    # Super Hero Mode !
    message(STATUS "Spark Super Hero Mode Enabled !")
    include(SuperSpark.cmake)
else()
    include(StandardSpark.cmake)
endif()

if (SPARK_BUILD_TESTS)
    enable_testing()
endif()

if (SPARK_BUILD_EXAMPLES)
    add_subdirectory(examples)
endif()

# Packaging

set(CPACK_PACKAGE_NAME ${PROJECT_NAME})
set(CPACK_PACKAGE_VENDOR "Amadou Benjamain")
set(CPACK_PACKAGE_DIRECTORY packages)

set(CPACK_GENERATOR ZIP)
if (LINUX)
    list(APPEND CPACK_GENERATOR TGZ)
endif()

include(CPack)
