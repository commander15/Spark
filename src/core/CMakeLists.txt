spark_add_module(Core DEPENDENCIES Jsoner DataGate)

target_compile_definitions(Core
    PUBLIC
        SPARK_$<IF:$<BOOL:BUILD_SHARED_LIBS>,SHARED,STATIC>
)

target_headers(Core
    PUBLIC
        global.h
)
