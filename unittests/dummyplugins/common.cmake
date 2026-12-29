add_library(${_TEST} MODULE
    ${_FILE}.cpp ${_FILE}.h
)
target_include_directories(${_TEST} PRIVATE
    .
    ../../..
    ../../../libbuteosyncfw/common
    ../../../libbuteosyncfw/pluginmgr
    ../../../libbuteosyncfw/profile
)

target_link_libraries(${_TEST} PRIVATE
    Qt::Core
)

install(TARGETS ${_TEST}
    LIBRARY DESTINATION opt/tests/buteo-syncfw
)
