#ifndef SPARK_GLOBAL_H
#define SPARK_GLOBAL_H

#include <Jsoner/global.h>
#include <DataGate/global.h>

#ifdef SPARK_SHARED
#   ifdef SPARK_BUILD
#       define SPARK_EXPORT Q_DECL_EXPORT
#   else
#       define SPARK_EXPORT Q_DECL_IMPORT
#   endif
#else
#   define SPARK_EXPORT
#endif

namespace Spark {}

#endif // SPARK_GLOBAL_H
