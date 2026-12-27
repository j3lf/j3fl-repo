TARGET := iphone:clang:latest:15.0
ARCHS = arm64
THEOS_PACKAGE_SCHEME = rootless
INSTALL_TARGET_PROCESSES = JurassicPark-prod

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ParkLogin
ParkLogin_FILES = Tweak.x
ParkLogin_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
