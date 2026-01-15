#include "application.h"

namespace Spark {

Application::Application(int &argc, char **argv)
    : Widgetry::Application(argc, argv)
{}

Application::~Application() = default;

} // namespace Spark
