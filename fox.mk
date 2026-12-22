#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2025 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#


# Display
OF_SCREEN_H := 2400
OF_STATUS_H := 115
OF_HIDE_NOTCH := 1
OF_CLOCK_POS := 1
OF_STATUS_INDENT_LEFT := 56
OF_STATUS_INDENT_RIGHT := 48

# Dedicated A/B recovery
OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1

# Ramdisk compression
OF_USE_LZ4_COMPRESSION := 1

# Initial bring-up without decryption
OF_SKIP_FBE_DECRYPTION := 1

# Boot control
OF_USE_AIDL_BOOT_CONTROL := 1

# Disable automatic ORS reboot
OF_DISABLE_ORS_AUTO_REBOOT := 1
