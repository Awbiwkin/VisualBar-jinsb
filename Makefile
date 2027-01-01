TARGET := iphone:clang:latest:15.0
ARCHS = arm64e
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = VisualBar
VisualBar_FILES = Tweak.x
VisualBar_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
