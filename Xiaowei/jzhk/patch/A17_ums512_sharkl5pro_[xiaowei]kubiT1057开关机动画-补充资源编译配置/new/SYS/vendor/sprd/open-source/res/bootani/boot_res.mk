# Copyright 2013 The Android Open Source Project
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

LOCAL_PATH:= vendor/sprd/open-source/res/bootani/res
LOCAL_WALLPAPER_PATH:= vendor/sprd/open-source/res/bootani/wallpapers
### default  ###

ifeq ($(LOCAL_PATH)/bootanimation.zip ,$(wildcard $(LOCAL_PATH)/bootanimation.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation.zip:$(TARGET_COPY_OUT_SYSTEM)/media/bootanimation.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation.zip:$(TARGET_COPY_OUT_SYSTEM)/media/shutdownanimation.zip
endif
ifeq ($(LOCAL_PATH)/bootsound.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound.mp3:$(TARGET_COPY_OUT_SYSTEM)/media/bootsound.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound.mp3:$(TARGET_COPY_OUT_SYSTEM)/media/shutdownsound.mp3
endif

### default  ###

### 2  ###

ifeq ($(LOCAL_PATH)/bootanimation2.zip ,$(wildcard $(LOCAL_PATH)/bootanimation2.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation2.zip:system/media/bootanimation2.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation2.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation2.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation2.zip:system/media/shutdownanimation2.zip
endif
ifeq ($(LOCAL_PATH)/bootsound2.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound2.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound2.mp3:system/media/bootsound2.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound2.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound2.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound2.mp3:system/media/shutdownsound2.mp3
endif

### 2  ###

### 3  ###

ifeq ($(LOCAL_PATH)/bootanimation3.zip ,$(wildcard $(LOCAL_PATH)/bootanimation3.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation3.zip:system/media/bootanimation3.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation3.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation3.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation3.zip:system/media/shutdownanimation3.zip
endif
ifeq ($(LOCAL_PATH)/bootsound3.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound3.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound3.mp3:system/media/bootsound3.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound3.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound3.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound3.mp3:system/media/shutdownsound3.mp3
endif

### 3  ###

### 4  ###

ifeq ($(LOCAL_PATH)/bootanimation4.zip ,$(wildcard $(LOCAL_PATH)/bootanimation4.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation4.zip:system/media/bootanimation4.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation4.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation4.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation4.zip:system/media/shutdownanimation4.zip
endif
ifeq ($(LOCAL_PATH)/bootsound4.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound4.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound4.mp3:system/media/bootsound4.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound4.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound4.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound4.mp3:system/media/shutdownsound4.mp3
endif

### 4  ###

### 5  ###

ifeq ($(LOCAL_PATH)/bootanimation5.zip ,$(wildcard $(LOCAL_PATH)/bootanimation5.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation5.zip:system/media/bootanimation5.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation5.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation5.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation5.zip:system/media/shutdownanimation5.zip
endif
ifeq ($(LOCAL_PATH)/bootsound5.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound5.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound5.mp3:system/media/bootsound5.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound5.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound5.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound5.mp3:system/media/shutdownsound5.mp3
endif

### 5  ###

### 6  ###

ifeq ($(LOCAL_PATH)/bootanimation6.zip ,$(wildcard $(LOCAL_PATH)/bootanimation6.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation6.zip:system/media/bootanimation6.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation6.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation6.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation6.zip:system/media/shutdownanimation6.zip
endif
ifeq ($(LOCAL_PATH)/bootsound6.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound6.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound6.mp3:system/media/bootsound6.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound6.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound6.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound6.mp3:system/media/shutdownsound6.mp3
endif

### 6  ###


### 7  ###

ifeq ($(LOCAL_PATH)/bootanimation7.zip ,$(wildcard $(LOCAL_PATH)/bootanimation7.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation7.zip:system/media/bootanimation7.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation7.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation7.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation7.zip:system/media/shutdownanimation7.zip
endif
ifeq ($(LOCAL_PATH)/bootsound7.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound7.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound7.mp3:system/media/bootsound7.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound7.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound7.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound7.mp3:system/media/shutdownsound7.mp3
endif

### 7  ###


### 8  ###

ifeq ($(LOCAL_PATH)/bootanimation8.zip ,$(wildcard $(LOCAL_PATH)/bootanimation8.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation8.zip:system/media/bootanimation8.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation8.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation8.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation8.zip:system/media/shutdownanimation8.zip
endif
ifeq ($(LOCAL_PATH)/bootsound8.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound8.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound8.mp3:system/media/bootsound8.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound8.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound8.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound8.mp3:system/media/shutdownsound8.mp3
endif

### 8  ###

### 9  ###

ifeq ($(LOCAL_PATH)/bootanimation9.zip ,$(wildcard $(LOCAL_PATH)/bootanimation9.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation9.zip:system/media/bootanimation9.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation9.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation9.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation9.zip:system/media/shutdownanimation9.zip
endif
ifeq ($(LOCAL_PATH)/bootsound9.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound9.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound9.mp3:system/media/bootsound9.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound9.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound9.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound9.mp3:system/media/shutdownsound9.mp3
endif

### 9  ###


### 10  ###

ifeq ($(LOCAL_PATH)/bootanimation10.zip ,$(wildcard $(LOCAL_PATH)/bootanimation10.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootanimation10.zip:system/media/bootanimation10.zip
endif
ifeq ($(LOCAL_PATH)/shutdownanimation10.zip ,$(wildcard $(LOCAL_PATH)/shutdownanimation10.zip))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownanimation10.zip:system/media/shutdownanimation10.zip
endif
ifeq ($(LOCAL_PATH)/bootsound10.mp3 ,$(wildcard $(LOCAL_PATH)/bootsound10.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/bootsound10.mp3:system/media/bootsound10.mp3
endif
ifeq ($(LOCAL_PATH)/shutdownsound10.mp3 ,$(wildcard $(LOCAL_PATH)/shutdownsound10.mp3))
PRODUCT_COPY_FILES +=   \
	$(LOCAL_PATH)/shutdownsound10.mp3:system/media/shutdownsound10.mp3
endif

### 10  ###

###copy wallpaper###
ifeq ($(LOCAL_WALLPAPER_PATH),$(wildcard $(LOCAL_WALLPAPER_PATH)))
PRODUCT_COPY_FILES += \
	$(call find-copy-subdir-files,*,$(LOCAL_WALLPAPER_PATH),system/ibingo/wallpapers)
endif
###copy wallpaper###
