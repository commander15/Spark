#ifndef SPARK_APPLICATION_H
#define SPARK_APPLICATION_H

#include <SparkCore/global.h>

#include <Widgetry/application.h>

namespace Spark {

class SPARK_EXPORT Application : public Widgetry::Application
{
    Q_OBJECT

public:
    explicit Application(int &argc, char **argv);
    virtual ~Application();
};

} // namespace Spark

#endif // SPARK_APPLICATION_H
