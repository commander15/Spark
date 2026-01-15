include(FetchContent)
# set(FETCHCONTENT_TRY_FIND_PACKAGE_MODE ALWAYS CACHE STRING "" FORCE)

# Geting dependencies though FetchContent
set(LIBRARIES)
foreach (dependency ${SPARK_DEPENDENCIES})
    spark_dep_get(${dependency})

    # Libraries will be embedded in Spark modules
    set(BUILD_SHARED_LIBS OFF)

    FetchContent_Declare(${NAME}
        GIT_REPOSITORY ${GIT_REPO}
        GIT_TAG ${GIT_TAG}
        FIND_PACKAGE_ARGS NAMES ${NAME} ${VERSION}
    )

    list(APPEND LIBRARIES ${ARG_DEPENDENCIES} ${NAME})
endforeach()

# Process dep resolution
list(REMOVE_DUPLICATES LIBRARIES)
FetchContent_MakeAvailable(${LIBRARIES})

# Checking for availability
foreach (name ${LIBRARIES})
    if (${name}_FOUND AND NOT TARGET ${name})
        add_library(${name} ALIAS ${name}::${name})
    else()
        message(WARNING "${name} not resolved !")
    endif()
endforeach()

# Adding Spark modules libraries
add_subdirectory(src)

# Adding aliases
if (TARGET Core)
    add_library(Spark::Core ALIAS Core)
endif()

if (TARGET ORM)
    add_library(Spark::ORM ALIAS ORM)
endif()

if (TARGET Net)
    add_library(Spark::Net ALIAS Net)
endif()

if (TARGET Widgets)
    add_library(Spark::Widgets ALIAS Widgets)
endif()
