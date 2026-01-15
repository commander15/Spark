#include "main.h"

#include <QEloquent/migration.h>
#include <QEloquent/migrator.h>

using namespace QEloquent;

void createMigrations()
{
    Migration::createTable("user_roles", [](TableBlueprint &table) {
        table.id();
        table.string("name", 30).unique();
    }, QDateTime(QDate(2026, 1, 15), QTime(12, 10)));

    Migration::createTable("users", [](TableBlueprint &table) {
        table.id();
        table.string("last_name", 30);
        table.string("first_name", 15).nullable();
        table.string("email").unique();
        table.foreignId("user_roles").on("user_roles").references("id");
        table.timestamps();
    }, QDateTime(QDate(2026, 1, 15), QTime(12, 10)));
}

QEloquent::Result<int> migrate()
{
    Migration::enableAutoRegistration();
    createMigrations();
    Migration::disableAutoRegistration();

    return Migrator::migrate();
}
