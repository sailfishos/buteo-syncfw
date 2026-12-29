install(DIRECTORY testprofiles/system testprofiles/expected testprofiles/user
    DESTINATION opt/tests/buteo-syncfw/syncprofiletests/testprofiles
)

install(FILES testprofiles/testsync-ovi.service
    DESTINATION share/accounts/services
)

add_subdirectory(ProfileFactoryTest)
add_subdirectory(ProfileFieldTest)
add_subdirectory(ProfileManagerTest)
add_subdirectory(ProfileTest)
add_subdirectory(StorageProfileTest)
add_subdirectory(SyncLogTest)
add_subdirectory(SyncProfileTest)
add_subdirectory(SyncScheduleTest)
