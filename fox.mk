#
# SPDX-License-Identifier: GPL-3.0-or-later
#

# Dedicated A/B recovery partition
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1

# Ramdisk compression
export OF_USE_LZ4_COMPRESSION := 1

# Skip decryption during initial bring-up
export OF_SKIP_FBE_DECRYPTION := 1
