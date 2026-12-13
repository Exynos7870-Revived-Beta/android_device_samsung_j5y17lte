#
# Copyright 2017 The Android Open Source Project
#
# Copyright (C) 2018-2020 OrangeFox Recovery Project
# Copyright (C) 2026 samsungexynos7870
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

DEVICE_PATH := device/samsung/j5y17lte

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_USES_64_BIT_BINDER := true

# Bootloader
BOARD_VENDOR := samsung
TARGET_BOARD_PLATFORM := exynos5
TARGET_SOC := exynos7870
TARGET_BOOTLOADER_BOARD_NAME := universal7870
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Build
ALLOW_MISSING_DEPENDENCIES := true

# Crypto & FBE Decryption (m10lte Q blobs patched)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_FORCE_KEYMASTER_VER := true
TW_DEFAULT_KEYMASTER_VERSION := 3.0
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2023-03-01
# TW_USE_FSCRYPT_POLICY := 1
TW_INCLUDE_LIBRESETPROP := true

# Kernel
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64
TARGET_KERNEL_CONFIG := exynos7870-j5y17lte_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/exynos7870
# GCC 4.9 for the 3.18 kernel, clang for the host tools (dtc, kconfig)
TARGET_KERNEL_CLANG_COMPILE := false
TARGET_KERNEL_ADDITIONAL_FLAGS := HOSTCFLAGS="-fuse-ld=lld -Wno-unused-command-line-argument"

# Extracted with libbootimg; --dt is the Samsung DTBH image packed by
# build/tasks/dtb.mk (the bootloader picks the dtb by chip / hw_rev).
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x01000000 --tags_offset 0x00000100 --dt $(OUT_DIR)/target/product/j5y17lte/obj/KERNEL_OBJ/arch/$(TARGET_ARCH)/boot/dtb.img
# sboot reads only the first 32 MiB of the recovery partition and the kernel
# unpacks an lzma ramdisk only; tools/mkbootimg-dt fails the build otherwise.
BOARD_MKBOOTIMG_ARGS += --max-image-size 0x2000000 --expect-ramdisk-compression lzma
# Recursively expanded on purpose: BoardConfig.mk is read before
# HOST_OUT_EXECUTABLES exists.
BOARD_CUSTOM_MKBOOTIMG = $(DEVICE_PATH)/tools/mkbootimg-dt $(HOST_OUT_EXECUTABLES)/mkbootimg
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_IMAGE_NAME := Image

# File systems
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USES_MKE2FS := true

# Partitions (sizes from the stock PIT); the recovery one is also what makes
# the build system set BUILDING_RECOVERY_IMAGE.
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 39845888

# Ramdisk compression (CONFIG_RD_LZMA, and ~25% smaller than gzip)
BOARD_RAMDISK_USE_LZMA := true

TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# Recovery
TARGET_RECOVERY_PIXEL_FORMAT := "ABGR_8888"

# System as root
BOARD_BUILD_SYSTEM_ROOT_IMAGE := true
AB_OTA_UPDATER := false

# TWRP specific build flags
TARGET_OTA_ASSERT_DEVICE := j5y17lte,j5y17ltexx,j5y17ltextc
RECOVERY_SDCARD_ON_DATA := true
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel/brightness"
TW_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone0/temp"
TW_BACKUP_EXCLUSIONS := /data/fonts
TW_EXCLUDE_DEFAULT_USB_INIT := true
# Off on purpose: the extra fonts and translations do not fit the 32 MiB window
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 162
TW_THEME := portrait_hdpi
TW_USE_LEGACY_BATTERY_SERVICES := true
TW_USE_TOOLBOX := true
TW_EXCLUDE_ZIP := true
TW_NO_EXFAT_FUSE := true
TW_EXCLUDE_ENCRYPTED_BACKUPS := false
TW_NO_REBOOT_BOOTLOADER := true
TW_HAS_DOWNLOAD_MODE := true

# Vendor separation
TARGET_COPY_OUT_VENDOR := vendor

# PitchBlack Recovery Project
MAINTAINER := batuhantrkgl
PB_DISABLE_DEFAULT_TREBLE_COMP := true
PB_GO := true
TW_EXCLUDE_SUPERSU := true
TWRP_INCLUDE_LOGCAT := false
TARGET_USES_LOGD := false
TW_INCLUDE_RESETPROP := false
TW_USE_NEW_MINADBD := false
TW_EXCLUDE_APEX := true
TW_EXCLUDE_PYTHON := true
TW_EXCLUDE_TWRPAPP := true
TW_EXCLUDE_LPDUMP := true
TW_INCLUDE_REPACKTOOLS := false
TW_INCLUDE_NTFS_3G := false
TW_INCLUDE_FUSE_NTFS := false
TW_EXCLUDE_TZDATA := true
TW_EXCLUDE_BASH := true
TW_EXCLUDE_NANO := true
