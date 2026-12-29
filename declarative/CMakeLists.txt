if(QT_MAJOR_VERSION EQUAL 6)
    qt_add_qml_module(buteoprofiles
        URI buteoprofiles
        VERSION ${PROJECT_VERSION}
        PLUGIN_TARGET buteoprofiles
    )

    target_sources(buteoprofiles PRIVATE
        multisyncresultmodel.cpp multisyncresultmodel.h
        plugin.cpp
        profileentry.h
        syncmanager.cpp syncmanager.h
        syncprofilewatcher.cpp syncprofilewatcher.h
        syncresultmodel.cpp syncresultmodel.h
        syncresultmodelbase.cpp syncresultmodelbase.h
    )
else()
    add_library(buteoprofiles SHARED
        multisyncresultmodel.cpp multisyncresultmodel.h
        plugin.cpp
        profileentry.h
        syncmanager.cpp syncmanager.h
        syncprofilewatcher.cpp syncprofilewatcher.h
        syncresultmodel.cpp syncresultmodel.h
        syncresultmodelbase.cpp syncresultmodelbase.h
    )
    install(FILES qmldir DESTINATION ${CMAKE_INSTALL_LIBDIR}/qt5/qml/Buteo/Profiles)
    install(TARGETS buteoprofiles
        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}/qt5/qml/Buteo/Profiles
        FRAMEWORK DESTINATION ${CMAKE_INSTALL_LIBDIR}
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
endif()

target_include_directories(buteoprofiles PRIVATE
    ../libbuteosyncfw
    ../libbuteosyncfw/common
    ../libbuteosyncfw/profile
)

target_link_directories(buteoprofiles PRIVATE
    ../libbuteosyncfw
)

target_link_libraries(buteoprofiles PRIVATE
    Qt::Core
    Qt::DBus
    Qt::Qml
    buteosyncfw${QT_MAJOR_VERSION}
)

