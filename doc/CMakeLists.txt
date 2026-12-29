find_package(Doxygen REQUIRED)

configure_file(Doxyfile.in Doxyfile)
doxygen_add_docs(buteodocs
    src/api-usage.dox
    src/introduction.dox
    src/mainpage.dox
    src/plugin-guide.dox
    ALL
    USE_STAMP_FILE
    CONFIG_FILE ${CMAKE_CURRENT_BINARY_DIR}/Doxyfile)

install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/html/
        DESTINATION ${CMAKE_INSTALL_DATADIR}/doc/buteo-syncfw-doc
)

#if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/buteo-syncfw.tag)
#    install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/buteo-syncfw.tag
#            DESTINATION /usr/share/doc/buteo-syncfw-doc/)
