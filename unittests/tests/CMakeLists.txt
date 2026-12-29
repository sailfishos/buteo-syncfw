install(FILES runstarget.sh tests.xml
    DESTINATION opt/tests/buteo-syncfw
)

add_subdirectory(msyncdtests)
add_subdirectory(pluginmanagertests)
add_subdirectory(syncfwclienttests)
add_subdirectory(syncprofiletests)
