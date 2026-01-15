spark_add_module(Widgets DEPENDENCIES Widgetry)

target_headers(Widgets
  PUBLIC
    application.h
)

target_sources(Widgets
  PRIVATE
    application.cpp
)
