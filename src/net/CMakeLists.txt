if (SPARK_BUILD_ORM)
    spark_add_module(Net DEPENDENCIES ORM RestLink)

    target_headers(Net PUBLIC resourcecontroller.h)
    target_sources(Net PRIVATE resourcecontroller.cpp)
else()
    spark_add_module(Net DEPENDENCIES RestLink)
endif()
