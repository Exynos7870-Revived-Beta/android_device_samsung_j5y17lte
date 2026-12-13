# OrangeFox 12.1 build environment variables
export ALLOW_MISSING_DEPENDENCIES=true
export FOX_BUILD_DEVICE="j5y17lte"
export LC_ALL="C"

export OF_MAINTAINER="batuhantrkgl"
export OF_TWRP_COMPATIBILITY_MODE=1
export FOX_VANILLA_BUILD=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_USE_LZMA_COMPRESSION=1
export FOX_DELETE_AROMAFM=1
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_ALLOW_DISABLE_NAVBAR=1
# Standard 16:9 height (1920)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "${SCRIPT_DIR}/patches/apply-patches.sh" ]; then
    bash "${SCRIPT_DIR}/patches/apply-patches.sh"
fi
export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/platform/13540000.dwmmc0/by-name/RECOVERY"
export FOX_RECOVERY_BOOT_PARTITION="/dev/block/platform/13540000.dwmmc0/by-name/BOOT"
export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/platform/13540000.dwmmc0/by-name/SYSTEM"
export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/platform/13540000.dwmmc0/by-name/VENDOR"
export OF_DEFAULT_KEYMASTER_VERSION=3.0
