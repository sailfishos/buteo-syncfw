set(PUBLIC_HEADERS
    common/Logger.h
    common/LogMacros.h
    common/SyncCommonDefs.h
    common/TransportTracker.h
    common/NetworkManager.h
    clientfw/SyncClientInterface.h
    pluginmgr/ClientPlugin.h
    pluginmgr/DeletedItemsIdStorage.h
    pluginmgr/PluginCbInterface.h
    pluginmgr/PluginManager.h
    pluginmgr/ServerPlugin.h
    pluginmgr/StorageChangeNotifierPlugin.h
    pluginmgr/StorageChangeNotifierPluginLoader.h
    pluginmgr/StorageItem.h
    pluginmgr/StoragePlugin.h
    pluginmgr/StoragePluginLoader.h
    pluginmgr/SyncPluginBase.h
    pluginmgr/SyncPluginLoader.h
    profile/BtHelper.h
    profile/Profile.h
    profile/ProfileEngineDefs.h
    profile/ProfileFactory.h
    profile/ProfileField.h
    profile/ProfileManager.h
    profile/StorageProfile.h
    profile/SyncLog.h
    profile/SyncProfile.h
    profile/SyncResults.h
    profile/SyncSchedule.h
    profile/TargetResults.h
    pluginmgr/OOPClientPlugin.h
    pluginmgr/OOPServerPlugin.h
    pluginmgr/ButeoPluginIface.h
)

add_library(buteosyncfw${QT_MAJOR_VERSION} SHARED
    ${PUBLIC_HEADERS}
    clientfw/SyncClientInterface.cpp
    clientfw/SyncClientInterfacePrivate.cpp clientfw/SyncClientInterfacePrivate.h
    clientfw/SyncDaemonProxy.cpp clientfw/SyncDaemonProxy.h
    common/Logger.cpp
    common/NetworkManager.cpp
    common/TransportTracker.cpp
    pluginmgr/ButeoPluginIface.cpp
    pluginmgr/ClientPlugin.cpp
    pluginmgr/DeletedItemsIdStorage.cpp
    pluginmgr/OOPClientPlugin.cpp
    pluginmgr/OOPServerPlugin.cpp
    pluginmgr/PluginManager.cpp
    pluginmgr/ServerPlugin.cpp
    pluginmgr/StorageItem.cpp
    pluginmgr/StoragePlugin.cpp
    pluginmgr/SyncPluginBase.cpp
    pluginmgr/SyncPluginLoader.cpp
    profile/BtHelper.cpp
    profile/Profile.cpp profile/Profile_p.h
    profile/ProfileFactory.cpp
    profile/ProfileField.cpp
    profile/ProfileManager.cpp
    profile/StorageProfile.cpp
    profile/SyncLog.cpp
    profile/SyncProfile.cpp
    profile/SyncResults.cpp
    profile/SyncSchedule.cpp profile/SyncSchedule_p.h
    profile/TargetResults.cpp
)
set_target_properties(buteosyncfw${QT_MAJOR_VERSION} PROPERTIES
    VERSION 0.1.0
    SOVERSION 0
)
target_include_directories(buteosyncfw${QT_MAJOR_VERSION} PUBLIC
    .
    clientfw
    common
    pluginmgr
    profile
)

target_compile_definitions(buteosyncfw${QT_MAJOR_VERSION} PUBLIC
    DEFAULT_PLUGIN_PATH="${CMAKE_SHARED_MODULE_PREFIX}/buteo-plugins-qt${QT_MAJOR_VERSION}"
)

target_link_libraries(buteosyncfw${QT_MAJOR_VERSION} PUBLIC
    Qt::Core
    Qt::DBus
    Qt::Network
    Qt::Sql
    Qt::Xml
)
pkg_check_modules(USBMODED QUIET usb-moded)
if(USBMODED_FOUND)
    target_sources(buteosyncfw${QT_MAJOR_VERSION} PUBLIC
        common/USBModedProxy.cpp common/USBModedProxy.h
    )

    target_compile_definitions(buteosyncfw${QT_MAJOR_VERSION} PUBLIC __USBMODED__)
endif()

configure_file(${CMAKE_CURRENT_SOURCE_DIR}/buteosyncfw.pc.in
    ${CMAKE_CURRENT_BINARY_DIR}/buteosyncfw${QT_MAJOR_VERSION}.pc @ONLY
)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/buteosyncfw${QT_MAJOR_VERSION}.pc
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig
)

install(FILES ${PUBLIC_HEADERS}
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/buteosyncfw${QT_MAJOR_VERSION}
)

install(TARGETS buteosyncfw${QT_MAJOR_VERSION})
