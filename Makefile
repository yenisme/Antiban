export THEOS=/home/codespace/theos
ARCHS = arm64 arm64e
TARGET := iphone:clang:latest:14.0
INSTALL_TARGET_PROCESSES = kgame

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = UnityFramework_Patch

# Đổi tên file .xm cho đồng bộ
UnityFramework_Patch_FILES = Tweak.xm
UnityFramework_Patch_FRAMEWORKS = UIKit Foundation CoreGraphics QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
