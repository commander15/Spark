#ifndef MAIN_H
#define MAIN_H

#include <QEloquent/result.h>

// Migrations
QEloquent::Result<int> migrate();

// Seeding
QEloquent::Result<int> seed();

#endif // MAIN_H
