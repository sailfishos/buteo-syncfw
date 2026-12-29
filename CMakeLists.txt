cmake_minimum_required(VERSION 3.27)
project(buteo-syncfw
    VERSION 0.11.11
    DESCRIPTION "Buteo synchronization framework backend"
    HOMEPAGE_URL "https://github.com/sailfishos/buteo-syncfw"
    LANGUAGES C CXX
)

set(CMAKE_INCLUDE_CURRENT_DIR ON)

# Default to Qt5 for now
set(QT_MAJOR_VERSION 5 CACHE STRING "Qt major version")

# Set up AUTOMOC and some sensible defaults for runtime execution
# When using Qt 6.3, you can replace the code block below with
# qt_standard_project_setup()
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
include(GNUInstallDirs)

find_package(Qt${QT_MAJOR_VERSION} REQUIRED COMPONENTS DBus Gui Network Qml Sql Xml)
find_package(Qt${QT_MAJOR_VERSION} OPTIONAL_COMPONENTS Test)
find_package(PkgConfig REQUIRED)

if(DEFINED USE_IPHB)
    add_definitions(-DUSE_IPHB)
elseif(DEFINED USE_KEEPALIVE)
    add_definitions(-DUSE_KEEPALIVE)
endif()

add_subdirectory(declarative)
add_subdirectory(doc)
add_subdirectory(libbuteosyncfw)
add_subdirectory(msyncd)
add_subdirectory(oopp-runner)
add_subdirectory(unittests)
