VOLCANO_BASE_DTB += ../qcom/volcano.dtb

NOTH_VOLCANO_BOARDS += \
	asteroids-base-overlay.dtbo \
	asteroids-pro-overlay.dtbo

# Board overlays with their QRD techpack overlays merged in (dtbo partition)
# They include the audio and camera techpack headers. Set the paths here: the
# kernel's own dtbs pass reaches this directory through the vendor symlink
# without the top-level Makefile's additions in its environment.
DTC_INCLUDE += $(srctree)/../sm7635-modules/qcom/opensource/camera-kernel
DTC_INCLUDE += $(srctree)/../sm7635-modules/qcom/opensource/audio-kernel/include
NOTH_VOLCANO_BOARDS += \
	asteroids-ubports-overlay.dtbo \
	asteroids-pro-ubports-overlay.dtbo

dtb-y += $(NOTH_VOLCANO_BOARDS) $(VOLCANO_BASE_DTB)

always-y	:= $(dtb-y)
subdir-y	:= $(dts-dirs)
clean-files	:= *.dtb *.dtbo
