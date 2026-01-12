# Target iOS và kiến trúc (arm64 cho các máy đời mới)
TARGET = iphone:clang:latest:14.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

# Đổi tên thành Library thay vì Tweak
LIBRARY_NAME = AntibanKhongManhYen

# Các file nguồn
AntibanKhongManhYen_FILES = Tweak.x

# Cờ biên dịch
AntibanKhongManhYen_CFLAGS = -fobjc-arc

# Các framework cần thiết của Apple
AntibanKhongManhYen_FRAMEWORKS = UIKit Foundation CoreGraphics

# Dòng này quan trọng: build ra library
include $(THEOS_MAKE_PATH)/library.mk
