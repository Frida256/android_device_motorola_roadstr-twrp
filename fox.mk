#
# SPDX-License-Identifier: GPL-3.0-or-later
#

# Dedicated A/B recovery partition
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1

# Ramdisk compression
export OF_USE_LZ4_COMPRESSION := 1

# Skip decryption during initial bring-up
export OF_SKIP_FBE_DECRYPTION := 1

# Display
export OF_SCREEN_H := 2712
export OF_STATUS_H := 115
export OF_HIDE_NOTCH := 1
export OF_CLOCK_POS := 1
export OF_STATUS_INDENT_LEFT := 56
export OF_STATUS_INDENT_RIGHT := 48

# Recovery bring-up
export OF_DISABLE_ORS_AUTO_REBOOT := 1
