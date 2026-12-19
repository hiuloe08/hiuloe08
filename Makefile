##############################################################################
#  8Ball Pool — Theos tweak
#  Build: make clean && make package FINALPACKAGE=1
#  Output: packages/com.dkhoa.8ball_<version>_iphoneos-arm64.deb
##############################################################################

ARCHS = arm64
DEBUG = 0
FINALPACKAGE = 1
FOR_RELEASE = 1

# Dùng SDK mới nhất có sẵn (Theos tự lấy từ $THEOS/sdks hoặc từ Xcode).
# Deployment target 14.0 để chạy được trên jailbreak rootless.
TARGET = iphone:clang:latest:14.0
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = 8Ball

8Ball_FRAMEWORKS = UIKit Foundation Metal MetalKit CoreFoundation CoreGraphics QuartzCore CoreText IOKit

# --- C (file .m) -----------------------------------------------------------
8Ball_CFLAGS = -fobjc-arc -Wall \
	-Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value \
	-Wno-unused-function -fno-unwind-tables -fno-asynchronous-unwind-tables \
	-Wno-error -Wno-uninitialized-const-pointer

# --- C++ (file .cpp) -------------------------------------------------------
8Ball_CCFLAGS = -std=c++17 -fno-rtti -fexceptions -DNDEBUG -Wall \
	-Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value \
	-Wno-unused-function -fvisibility=hidden \
	-Wno-unused-private-field -Wno-tautological-undefined-compare \
	-Wno-error -Wno-uninitialized-const-pointer

# --- Objective-C++ (file .mm) ---------------------------------------------
# BẮT BUỘC: ESP.h dùng `inline constexpr` (C++17) nên .mm cũng phải -std=c++17,
# nếu không clang sẽ báo: "inline variables are a C++17 extension".
8Ball_OBJCCFLAGS = -std=c++17 -fobjc-arc -fexceptions -Wall \
	-Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value \
	-Wno-unused-function -Wno-unused-private-field \
	-fno-unwind-tables -fno-asynchronous-unwind-tables \
	-Wno-error -Wno-uninitialized-const-pointer

8Ball_LDFLAGS = -Wl,-w

8Ball_FILES = ImGuiDrawView.mm \
	$(wildcard LoadView/*.m) \
	$(wildcard ImGui/*.cpp) \
	$(wildcard ImGui/*.mm) \
	$(wildcard autoclick/*.m)

include $(THEOS_MAKE_PATH)/tweak.mk

# LƯU Ý: KHÔNG dùng <name>_INSTALL_TARGET_PROCESSES = 8 Ball Pool
# Theos chạy `killall -9 8 Ball Pool` KHÔNG có nháy kép -> tên có dấu cách bị tách
# thành 3 tiến trình ("8", "Ball", "Pool") nên không kill được game.
# Sau khi `make install`, tự tắt/mở lại game hoặc chạy tay:
#   killall -9 "8 Ball Pool"

.PHONY: all clean package install run

run: package install