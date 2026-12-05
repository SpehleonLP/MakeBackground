
CONFIG -= qt

CONFIG += c++2a

# fx-gltf and the Schema reader it is built on come from the enclosing tree.
ENGINE_ROOT = $$PWD/../..

# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

INCLUDEPATH += \
	$$ENGINE_ROOT/ThirdParty/fx-gltf/src \
	$$ENGINE_ROOT/ThirdParty \
	$$ENGINE_ROOT/ThirdParty/loguru \
	$$ENGINE_ROOT/Spehleon/lib \
	$$ENGINE_ROOT/ThirdParty/squish \
	/mnt/Passport/Libraries/glfw-3.3/include/ \
	/mnt/Passport/Libraries/nativefiledialog/src/include/ \
	/mnt/Passport/Libraries/Boxer/include/ \
	/mnt/Passport/Libraries/fx-gltf/test/thirdparty/ \
	/mnt/Passport/Libraries/basis_universal/ \
	/mnt/Passport/Libraries/

LIBS += -pthread -ldl -lpng \
	-L\"/mnt/Passport/Libraries/lz4/build/cmake\" -llz4 \
	`pkg-config --libs gtk+-3.0`

QMAKE_CXXFLAGS += `pkg-config --cflags gtk+-3.0`
QMAKE_CFLAGS += `pkg-config --cflags gtk+-3.0`

# The engine's vendored squish, scalar like the engine's own build (cmake/sources_squish.cmake).
DEFINES += SQUISH_USE_SSE=0

SOURCES += \
    $$ENGINE_ROOT/ThirdParty/squish/alpha.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/clusterfit.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/colourblock.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/colourfit.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/colourset.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/maths.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/rangefit.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/singlecolourfit.cpp \
    $$ENGINE_ROOT/ThirdParty/squish/squish.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/errors.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/list.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/native_posix.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/native_win32.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/ops.cpp \
    $$ENGINE_ROOT/Spehleon/lib/fs/path.cpp \
    /mnt/Passport/Libraries/Boxer/src/boxer_linux.cpp \
    $$ENGINE_ROOT/ThirdParty/fx-gltf/src/fx/gltf.cpp \
    $$ENGINE_ROOT/ThirdParty/fx-gltf/src/fx/gltf_tables.cpp \
    $$ENGINE_ROOT/ThirdParty/fx-gltf/src/fx/gltf_validate.cpp \
    $$ENGINE_ROOT/ThirdParty/yyjson/src/yyjson.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborencoder.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborencoder_close_container_checked.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborencoder_float.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborerrorstrings.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborparser.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborparser_float.c \
    $$ENGINE_ROOT/ThirdParty/tinycbor/src/cborvalidation.c \
    $$ENGINE_ROOT/Spehleon/lib/Json/json_document.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Schema/schema_cbor.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Schema/schema_json.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Schema/schema_raw.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Schema/schema_read.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Schema/schema_write.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Support/load_record.cpp \
    $$ENGINE_ROOT/Spehleon/lib/Support/strings.cpp \
    $$ENGINE_ROOT/ThirdParty/loguru/loguru.cpp \
    /mnt/Passport/Libraries/nativefiledialog/src/nfd_common.c \
    /mnt/Passport/Libraries/nativefiledialog/src/nfd_gtk.c \
    main.cpp \
    src/alphafile.cpp \
    src/backgroundexception.cpp \
    src/backgroundfile.cpp \
    src/backgroundlayer.cpp \
    src/blur_config.cpp \
    src/blurheightmap.cpp \
    src/ddsfile.cpp \
    src/depthfile.cpp \
    src/filebase.cpp \
    src/generatenormals.cpp \
    src/generateocclusion.cpp \
    src/gltffile.cpp \
    src/height_mask.cpp \
    src/linearimage.cpp \
    src/png_file.cpp

HEADERS += \
    $$ENGINE_ROOT/ThirdParty/fx-gltf/src/fx/gltf.h \
    /mnt/Passport/Libraries/fx-gltf/test/thirdparty/nlohmann/json.hpp \
    /mnt/Passport/Libraries/nativefiledialog/src/common.h \
    /mnt/Passport/Libraries/nativefiledialog/src/include/nfd.h \
    /mnt/Passport/Libraries/nativefiledialog/src/nfd_common.h \
    /mnt/Passport/Libraries/nativefiledialog/src/simple_exec.h \
    src/UniqueCPtr.h \
    src/alphafile.h \
    src/backgroundexception.h \
    src/backgroundfile.h \
    src/backgroundlayer.h \
    src/bg_type.h \
    src/blur_config.h \
    src/blurheightmap.h \
    src/dds_header.h \
    src/ddsfile.h \
    src/depthfile.h \
    src/filebase.h \
    src/generatenormals.h \
    src/generateocclusion.h \
    src/glm_iostream.hpp \
    src/gltffile.h \
    src/height_mask.h \
    src/linearimage.h \
    src/png_file.h

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

DISTFILES += \
	/mnt/Passport/Libraries/nativefiledialog/src/nfd_cocoa.m
