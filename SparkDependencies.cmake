# Libraries

spark_lib(
    Widgetry 2.1.0
    QT_MODULES Widgets
    DEPENDENCIES Jsoner DataGate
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
    QT_MODULES Network
    CMAKE_ARGS
        -DRESTLINK_BUILD_CLI:BOOL=ON
)

spark_lib(
    QEloquent 1.1.0
    QT_MODULES Sql
)
