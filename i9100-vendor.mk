# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2026 Wilson Ying <wilson@exynos-theseus.org>
#
# Exynos Theseus: Galaxy S II (GT-I9100) proprietary files
# Populated by device/samsung/i9100/extract-files.sh from the user's own stock firmware.
#   Wi-Fi: BCM4330 (Semco module, CID "samsung"), for mainline brcmfmac
#   Bluetooth: BCM4330B1 patchram, for btbcm/hci_uart
#   MFC v5 (video codec) firmware s5p-mfc.fw, for mainline s5p-mfc: not in the stock firmware; an
#   unmodified copy from linux-firmware, redistributable under proprietary/LICENSE.s5p-mfc
# The kernel requests brcm/<name>; ueventd serves /vendor/firmware.

THESEUS_VENDOR_DIR := vendor/samsung/i9100/proprietary

PRODUCT_COPY_FILES += \
    $(THESEUS_VENDOR_DIR)/vendor/firmware/brcm/brcmfmac4330-sdio.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/brcmfmac4330-sdio.bin \
    $(THESEUS_VENDOR_DIR)/vendor/firmware/brcm/brcmfmac4330-sdio.samsung,i9100.txt:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/brcmfmac4330-sdio.samsung,i9100.txt \
    $(THESEUS_VENDOR_DIR)/vendor/firmware/brcm/BCM4330B1.hcd:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/BCM4330B1.hcd \
    $(THESEUS_VENDOR_DIR)/vendor/firmware/s5p-mfc.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/s5p-mfc.fw
