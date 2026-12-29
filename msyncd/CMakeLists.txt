find_package(Qt${QT_MAJOR_VERSION} REQUIRED COMPONENTS DBus Network Sql Xml)

add_library(libmsyncd
    AccountsHelper.cpp AccountsHelper.h
    ClientPluginRunner.cpp ClientPluginRunner.h
    ClientThread.cpp ClientThread.h
    PluginRunner.cpp PluginRunner.h
    ServerActivator.cpp ServerActivator.h
    ServerPluginRunner.cpp ServerPluginRunner.h
    ServerThread.cpp ServerThread.h
    StorageBooker.cpp StorageBooker.h
    StorageChangeNotifier.cpp StorageChangeNotifier.h
    SyncBackup.cpp SyncBackup.h
    SyncBackupAdaptor.cpp SyncBackupAdaptor.h
    SyncBackupProxy.h
    SyncDBusAdaptor.cpp SyncDBusAdaptor.h
    SyncDBusInterface.h
    SyncOnChange.cpp SyncOnChange.h
    SyncOnChangeScheduler.cpp SyncOnChangeScheduler.h
    SyncQueue.cpp SyncQueue.h
    SyncScheduler.cpp SyncScheduler.h
    SyncSession.cpp SyncSession.h
    SyncSigHandler.cpp SyncSigHandler.h
    synchronizer.cpp synchronizer.h
)
set_target_properties(libmsyncd PROPERTIES PREFIX "")

pkg_check_modules(DBUS REQUIRED dbus-1)
pkg_check_modules(GIO REQUIRED gio-2.0)
pkg_check_modules(SIGNON REQUIRED libsignon-qt${QT_MAJOR_VERSION})
pkg_check_modules(ACCOUNTS REQUIRED accounts-qt${QT_MAJOR_VERSION})

pkg_check_modules(MCE QUIET mce-qt5)
if(MCE_FOUND)
    target_compile_definitions(libmsyncd PUBLIC HAS_MCE)
endif()

pkg_check_modules(BOOSTER QUIET qt${QT_MAJOR_VERSION}-boostable)
if(BOOSTER_FOUND)
    #    add_definitions(-DHAS_BOOSTER)
    target_compile_definitions(libmsyncd PUBLIC HAS_BOOSTER)
    target_compile_definitions(msyncd PUBLIC HAS_BOOSTER)
else()
    message(WARNING "qt${QT_MAJOR_VERSION}-boostable not available; startup times will be slower")
endif()

if(DEFINED USE_KEEPALIVE)
    pkg_check_modules(KEEPALIVE QUIET keepalive)
    target_sources(libmsyncd PUBLIC
        BackgroundSync.cpp BackgroundSync.h
    )
endif()

if(DEFINED USE_IPHB AND NOT DEFINED USE_KEEPALIVE)
    pkg_check_modules(IPHB QUIET libiphb)
    target_sources(libmsyncd PUBLIC
        IPHeartBeat.cpp IPHeartBeat.h
        SyncAlarmInventory.cpp SyncAlarmInventory.h
    )
endif()

target_include_directories(libmsyncd PUBLIC
    ..
    ../libbuteosyncfw/common
    ../libbuteosyncfw/pluginmgr
    ../libbuteosyncfw/profile
    ${GIO_INCLUDE_DIRS}
    ${SIGNON_INCLUDE_DIRS}
    ${ACCOUNTS_INCLUDE_DIRS}
    ${MCE_INCLUDE_DIRS}
    ${BOOSTER_INCLUDE_DIRS}
)

target_link_libraries(libmsyncd PUBLIC
    # Remove flag: -gui
    Qt::DBus
    Qt::Network
    Qt::Sql
    Qt::Xml
    buteosyncfw${QT_MAJOR_VERSION}
    ${GIO_LIBRARIES}
    ${SIGNON_LIBRARIES}
    ${ACCOUNTS_LIBRARIES}
    ${MCE_LIBRARIES}
    ${BOOSTER_LIBRARIES}
)

target_compile_options(libmsyncd PUBLIC
    ${GIO_CFLAGS_OTHER}
    ${SIGNON_CFLAGS_OTHER}
    ${ACCOUNTS_CFLAGS_OTHER}
    ${MCE_CFLAGS_OTHER}
    ${BOOSTER_CFLAGS_OTHER}
)

add_executable(msyncd
    UnitTest.cpp
    main.cpp
)
target_include_directories(msyncd PRIVATE
    .
    ..
    ../libbuteosyncfw/common
    ../libbuteosyncfw/pluginmgr
    ../libbuteosyncfw/profile
)

target_link_directories(msyncd PRIVATE
    .
    ../libbuteosyncfw
)

target_link_libraries(msyncd PRIVATE
    # Remove flag: -gui
    Qt::DBus
    Qt::Network
    Qt::Sql
    Qt::Xml
    buteosyncfw${QT_MAJOR_VERSION}
    libmsyncd
)

install(TARGETS msyncd
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
install(FILES bin/msyncd.service DESTINATION ${CMAKE_INSTALL_PREFIX}/lib/systemd/user)
install(FILES com.meego.msyncd DESTINATION ${CMAKE_INSTALL_SYSCONFDIR}/syncwidget)
install(FILES gschemas/com.meego.msyncd.gschema.xml
    DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/glib-2.0/schemas)
