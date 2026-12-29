cmake_path(GET CMAKE_CURRENT_SOURCE_DIR FILENAME testname)
cmake_path(GET CMAKE_CURRENT_SOURCE_DIR PARENT_PATH parent_path)
cmake_path(GET parent_path FILENAME testdir)

add_executable(${testname}
    ${CMAKE_SOURCE_DIR}/msyncd/UnitTest.cpp
    ${testname}.cpp ${testname}.h
)
target_include_directories(${testname} PRIVATE
    ${CMAKE_SOURCE_DIR}/libbuteosyncfw/clientfw
    ${CMAKE_SOURCE_DIR}/libbuteosyncfw/common
    ${CMAKE_SOURCE_DIR}/libbuteosyncfw/pluginmgr
    ${CMAKE_SOURCE_DIR}/libbuteosyncfw/profile
    ${CMAKE_SOURCE_DIR}/msyncd
)

target_compile_definitions(${testname} PRIVATE SYNCFW_UNIT_TESTS)

target_link_directories(${testname} PRIVATE
    ${CMAKE_BINARY_DIR}/libbuteosyncfw
)

target_link_libraries(${testname} PRIVATE
    # Remove flag: -gui
    Qt::Core
    Qt::DBus
    Qt::Network
    Qt::Sql
    Qt::Test
    Qt::Xml
    libmsyncd
    buteosyncfw${QT_MAJOR_VERSION}
)

install(TARGETS ${testname}
    BUNDLE DESTINATION .
    RUNTIME DESTINATION opt/tests/buteo-syncfw/${testdir}/${testname}
)
