# Init

spark_init(
    FORWARD
        CMAKE_BUILD_TYPE
        CMAKE_COLOR_DIAGNOSTICS
        CMAKE_CXX_COMPILER
        CMAKE_CXX_FLAGS_INIT
        CMAKE_C_COMPILER
        CMAKE_GENERATOR
        CMAKE_PREFIX_PATH
        CMAKE_PROJECT_INCLUDE_BEFORE
        QT_MAINTENANCE_TOOL
        QT_QMAKE_EXECUTABLE
)

# Libraries

spark_lib(
    Widgetry 2.1.0
    DEPENDENCIES DataGate
)

spark_lib(
    DataGate 3.0.0
    DEPENDENCIES Jsoner
)

spark_lib(
    Jsoner 1.0.0
)

spark_lib(
    RestLink 2.2.4
    CMAKE_ARGS
        -DRESTLINK_BUILD_TRANSLATIONS:BOOL=ON
)

spark_lib(
    QEloquent 1.0.0
)
