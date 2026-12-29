add_executable(buteo-oopp-runner WIN32 MACOSX_BUNDLE
    ButeoPluginIfaceAdaptor.cpp ButeoPluginIfaceAdaptor.h
    PluginCbImpl.cpp PluginCbImpl.h
    PluginServiceObj.cpp PluginServiceObj.h
    main.cpp
)
target_include_directories(buteo-oopp-runner PRIVATE
    .
    ../libbuteosyncfw/clientfw
    ../libbuteosyncfw/common
    ../libbuteosyncfw/pluginmgr
    ../libbuteosyncfw/profile
)

target_link_directories(buteo-oopp-runner PRIVATE
    ../libbuteosyncfw
)

target_link_libraries(buteo-oopp-runner PRIVATE
    Qt::Core
    Qt::DBus
    buteosyncfw${QT_MAJOR_VERSION}
)

install(TARGETS buteo-oopp-runner
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_LIBEXECDIR}
)
