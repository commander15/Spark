#include "main.h"

#include <SparkWidgets/application.h>

#include <QMessageBox>

int main(int argc, char *argv[])
{
    Spark::Application app(argc, argv);

    auto migrationResult = migrate();
    if (migrationResult) {
        QMessageBox::critical(
            nullptr, "Critical error", "Faillure during initialisation.");
        return -1;
    }

    auto seedingResult = seed();
    if (migrationResult) {
        QMessageBox::warning(
            nullptr, "Initialisation error",
            "Something went wrong during intialisation, please restart the app to avoid misbehaviours.");
    }

    return 0;

    return app.exec(Widgetry::Application::ManualLaunch);
}
