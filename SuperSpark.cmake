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

foreach (dep ${SPARK_DEPENDENCIES})
    spark_dep_get(${dep})

    spark_go(${NAME} ${VERSION}
        GIT_REPO ${GIT_REPO}
        GIT_TAG  ${GIT_TAG}
        DEPENDENCIES ${DEPENDENCIES}
        CMAKE_ARGS ${CMAKE_ARGS}
    )
endforeach()

find_package(Spark COMPONENTS Core ORM Net Widgets PATHS ${TMP_INSTALL_PREFIX})
if (NOT Spark_FOUND)
    message(WARNING "Spark can't find all it components !")
    set(SPARK_BUILD_ORM OFF)
    set(SPARK_BUILD_NET OFF)
    set(SPARK_BUILD_WIDGETS OFF)
endif()
