qt_add_executable(Store
    main.h main.cpp
    migrations.cpp
    seeders.cpp
)

target_link_libraries(Store PRIVATE Spark::Widgets Spark::ORM)

install(TARGETS Store RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
