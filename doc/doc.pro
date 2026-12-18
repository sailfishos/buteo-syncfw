TEMPLATE = aux

DOXYGEN_BIN = $$system(command -v doxygen)
isEmpty(DOXYGEN_BIN):error("Unable to detect doxygen in PATH")

QMAKE_CLEAN += $${PWD}/html/* $${PWD}/buteo-syncfw.tag

htmldocs.CONFIG += no_check_exist
htmldocs.commands = cd $${PWD} && $${DOXYGEN_BIN} Doxyfile

PRE_TARGETDEPS += htmldocs
QMAKE_EXTRA_TARGETS = htmldocs

# work around newer qmake versions not able to install wildcard names
install_docs.path = /usr/share/doc/
install_docs.extra = cp -r $$PWD/html $(INSTALL_ROOT)$$install_docs.path/buteo-syncfw-doc
install_docs.depends = htmldocs

INSTALLS += install_docs
