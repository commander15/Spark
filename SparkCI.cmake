# CI/CD workflow

string(JOIN " " CMAKE_CONFIG_ARGS ${CMAKE_CONFIG_ARGS})

set(QT_VERSION ${Qt6Core_VERSION})

file(READ notes/RELEASE-${PROJECT_VERSION}.md MAIL_TEXT)
string(JOIN "\\n\\n" MAIL_TEXT ${MAIL_TEXT})
string(REPLACE "\"" "\\\"" MAIL_TEXT ${MAIL_TEXT})
string(REPLACE "\n" "\\n" MAIL_TEXT ${MAIL_TEXT})

configure_file(.github/workflows/ci-cd.yml.in ${CMAKE_CURRENT_SOURCE_DIR}/.github/workflows/ci-cd.yml @ONLY)
