# Device-specific kernel and Qualcomm device-tree image build rules.
LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),kltetmo)

kltetmo_kernel_source := $(abspath $(TARGET_KERNEL_SOURCE))
kltetmo_kernel_out := $(abspath $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ)
kltetmo_cross_compile := $(abspath prebuilts/gcc/linux-x86/arm/arm-eabi-4.7/bin/arm-eabi-)
kltetmo_make_kernel := $(MAKE) -C $(kltetmo_kernel_source) O=$(kltetmo_kernel_out) \
	ARCH=arm CROSS_COMPILE=$(kltetmo_cross_compile) \
	HOSTCFLAGS="-Wall -Wstrict-prototypes -O2 -fcommon -std=gnu11" \
	VARIANT_DEFCONFIG=$(TARGET_KERNEL_VARIANT_CONFIG) \
	SELINUX_DEFCONFIG=$(TARGET_KERNEL_SELINUX_CONFIG)

$(kltetmo_kernel_out)/.config: $(kltetmo_kernel_source)/arch/arm/configs/$(TARGET_KERNEL_CONFIG) \
		$(kltetmo_kernel_source)/arch/arm/configs/$(TARGET_KERNEL_VARIANT_CONFIG) \
		$(kltetmo_kernel_source)/arch/arm/configs/$(TARGET_KERNEL_SELINUX_CONFIG) \
		$(LOCAL_PATH)/Android.mk
	mkdir -p $(kltetmo_kernel_out)
	+$(kltetmo_make_kernel) $(TARGET_KERNEL_CONFIG)

$(kltetmo_kernel_out)/usr: $(kltetmo_kernel_out)/.config
	+$(kltetmo_make_kernel) headers_install

.PHONY: kltetmo-kernel
kltetmo-kernel: $(kltetmo_kernel_out)/usr
	+$(kltetmo_make_kernel) zImage dtbs

$(INSTALLED_KERNEL_TARGET): kltetmo-kernel
	mkdir -p $(dir $@)
	cmp -s $(kltetmo_kernel_out)/arch/arm/boot/zImage $@ || cp $(kltetmo_kernel_out)/arch/arm/boot/zImage $@

$(BOARD_KERNEL_DT_IMAGE): kltetmo-kernel $(HOST_OUT_EXECUTABLES)/qcdtpack$(HOST_EXECUTABLE_SUFFIX)
	$(HOST_OUT_EXECUTABLES)/qcdtpack$(HOST_EXECUTABLE_SUFFIX) -o $@.tmp -s $(BOARD_KERNEL_PAGESIZE) -p $(kltetmo_kernel_out)/scripts/dtc/ $(kltetmo_kernel_out)/arch/arm/boot/
	cmp -s $@.tmp $@ || mv $@.tmp $@
	rm -f $@.tmp

endif
