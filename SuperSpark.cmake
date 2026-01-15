include(cmake/SparkSuperUtils.cmake)

# Init

spark_init(
    FORWARD
        CMAKE_BUILD_TYPE
        CMAKE_COLOR_DIAGNOSTICS
        CMAKE_CXX_COMPILER
        CMAKE_CXX_FLAGS_INIT
        CMAKE_C_COMPILER
        CMAKE_PREFIX_PATH
        CMAKE_GENERATOR
        CMAKE_PROJECT_INCLUDE_BEFORE
        QT_MAINTENANCE_TOOL
        QT_QMAKE_EXECUTABLE
)

include(SparkDependencies.cmake)

find_package(Spark COMPONENTS Core ORM Net Widgets PATHS ${TMP_INSTALL_PREFIX})
if (NOT Spark_FOUND)
    message(FATAL_ERROR "Spark can't find all it components !")
    return()
endif()
