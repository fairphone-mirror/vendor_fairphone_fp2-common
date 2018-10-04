# Copyright 2018-2019 Fairphone B.V.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#


# AOSP
PRODUCT_PACKAGES := \
	Calculator \
	Calendar \
	Email \
	Exchange2 \
	LiveWallpapersPicker \
	QuickSearchBox \

# Fairphone
PRODUCT_PACKAGES += \
	CameraSwapInfo \
	FairphoneCheckup \
	FairphoneLauncher3 \
	ModuleDetect \
	ProgrammableButton \
	ProximitySensorTools \
	Updater

# Include crash reporting service and client
$(call inherit-product-if-exists, vendor/fairphone/hiccup/hiccup.mk)

# Boot animation
PRODUCT_COPY_FILES += \
    vendor/fairphone/media/bootanimation/fp2.zip:system/media/bootanimation.zip

# Ringtones
PRODUCT_COPY_FILES += \
	vendor/fairphone/media/ringtones/Sunbeam.mp3:system/media/audio/ringtones/Fairphone.mp3 \
	vendor/fairphone/media/ringtones/Fiesta.mp3:system/media/audio/ringtones/Fiesta.mp3

PRODUCT_PROPERTY_OVERRIDES += ro.config.ringtone=Fairphone.mp3

# SELinux policy variable definitions
BOARD_SEPOLICY_DIRS += \
	vendor/fairphone/fp2-common/sepolicy

PRODUCT_PROPERTY_OVERRIDES += \
     ro.com.google.clientidbase=android-fairphone

PRODUCT_PACKAGE_OVERLAYS += \
	vendor/fairphone/fp2-common/overlay

DEVICE_PACKAGE_OVERLAYS += \
	vendor/fairphone/fp2-common/overlay

# Inherit some common AOSP stuff
# TODO Remove
$(warning Pulling in AOSP config)
$(call inherit-product, vendor/aosp/common.mk)
