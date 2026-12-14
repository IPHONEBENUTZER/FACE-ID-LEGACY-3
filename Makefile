TARGET := iphone:clang:latest:9.3
ARCHS = armv7
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FaceIDLegacy
FaceIDLegacy_FILES = Tweak.xm
FaceIDLegacy_CFLAGS = -fobjc-arc
FaceIDLegacy_FRAMEWORKS = UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
