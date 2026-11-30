OUTDIR := ./bin/
EXEC := shwaggi_nz

CRYMBLE_LIBS := ./rsrc/crymble/sfml3/lib/macos/libsfml-graphics.dylib \
	./rsrc/crymble/sfml3/lib/macos/libsfml-window.dylib \
	./rsrc/crymble/sfml3/lib/macos/libsfml-system.dylib \
	./rsrc/crymble/csfml3/lib/macos/libcsfml-graphics.dylib \
	./rsrc/crymble/csfml3/lib/macos/libcsfml-window.dylib \
	./rsrc/crymble/csfml3/lib/macos/libcsfml-system.dylib
CHANGE_LIB_NAMES := install_name_tool -change "@rpath/libsfml-graphics.3.0.dylib" "./libsfml-graphics.dylib" $(OUTDIR)/$(EXEC) && \
	install_name_tool -change "@rpath/libsfml-window.3.0.dylib" "./libsfml-window.dylib" $(OUTDIR)/$(EXEC) && \
	install_name_tool -change "@rpath/libsfml-system.3.0.dylib" "./libsfml-system.dylib" $(OUTDIR)/$(EXEC) && \
	install_name_tool -change "@rpath/libcsfml-graphics.3.0.dylib" "./libcsfml-graphics.dylib" $(OUTDIR)/$(EXEC) && \
	install_name_tool -change "@rpath/libcsfml-window.3.0.dylib" "./libcsfml-window.dylib" $(OUTDIR)/$(EXEC) && \
	install_name_tool -change "@rpath/libcsfml-system.3.0.dylib" "./libcsfml-system.dylib" $(OUTDIR)/$(EXEC)
CRYMBLE := -L$(CURDIR)/rsrc/crymble/sfml3/lib/macos -L$(CURDIR)/rsrc/crymble/csfml3/lib/macos

.PHONY: all
all:
	shards update
	crystal build src/shwaggi_nz.cr -o $(OUTDIR)/$(EXEC) --link-flags="$(CRYMBLE)"

	cp -Lf $(CRYMBLE_LIBS) ./bin
	$(CHANGE_LIB_NAMES)
	cd ./bin && ./$(EXEC)
