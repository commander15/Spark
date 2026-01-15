add_subdirectory(core)

if (SPARK_BUILD_ORM)
    add_subdirectory(orm)
endif()

if (SPARK_BUILD_NET)
    add_subdirectory(net)
endif()

if (SPARK_BUILD_WIDGETS)
    add_subdirectory(widgets)
endif()

# CMake Packaging

set(LIB_DIR ${PROJECT_BINARY_DIR}/lib)
set(PACKAGE_DIR ${LIB_DIR}/cmake/Spark)

include(CMakePackageConfigHelpers)

configure_package_config_file(
    SparkConfig.cmake.in
    ${PACKAGE_DIR}/SparkConfig.cmake
    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/Spark
)

write_basic_package_version_file(
    ${PACKAGE_DIR}/SparkConfigVersion.cmake
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
)

install(FILES
    ${PACKAGE_DIR}/SparkConfig.cmake
    ${PACKAGE_DIR}/SparkConfigVersion.cmake
    SparkMacros.cmake
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/Spark
)

install(EXPORT SparkTargets
    NAMESPACE Spark
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/Spark
)

configure_file(spark.pc.in ${LIB_DIR}/pkgconfig/spark.pc @ONLY)
install(FILES ${LIB_DIR}/pkgconfig/spark.pc DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig)
