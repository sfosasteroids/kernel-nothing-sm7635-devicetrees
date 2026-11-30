vendor := $(srctree)/$(src)

ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif

subdir-y += noth

# Complete Volcano base consumed by the Nothing Asteroids board overlays.
DTC_INCLUDE += $(srctree)/../sm7635-modules/qcom/opensource/camera-kernel
DTC_INCLUDE += $(srctree)/../sm7635-modules/qcom/opensource/audio-kernel/include

asteroids-ubports-dtbs := \
	qcom/volcano.dtb \
	qcom/video/volcano-vidc.dtbo \
	qcom/graphics/gpu/volcano-gpu.dtbo \
	qcom/dsp/volcano-dsp.dtbo \
	qcom/display/display/volcano-sde.dtbo \
	qcom/data/volcano-ipa.dtbo \
	qcom/camera/volcano-camera-qrd.dtbo \
	qcom/camera/volcano-camera.dtbo \
	qcom/audio/volcano-audio.dtbo

# sailfish: Lineage merge_dtbs.py builds the merged dtb itself and hangs
# in fdtoverlay when given this ready-made composite.
# dtb-y += asteroids-ubports.dtb

# The same blobs are emitted by the subdirectory descents. Never let this
# directory's DTC rules run concurrently with them.
$(addprefix $(obj)/, $(asteroids-ubports-dtbs)): | $(obj)/qcom $(obj)/noth
