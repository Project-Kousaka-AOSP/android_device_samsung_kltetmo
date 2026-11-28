# Minimal make helpers for the imported KitKat Qualcomm CAF makefiles.
is-board-platform = $(if $(filter $(1),$(TARGET_BOARD_PLATFORM)),true,false)
is-board-platform-in-list = $(if $(filter $(1),$(TARGET_BOARD_PLATFORM)),true,false)
is-platform-sdk-version-at-least = $(if $(shell test "$(PLATFORM_SDK_VERSION)" -ge "$(strip $(1))" && echo yes),true,false)
is-vendor-board-platform = $(if $(and $(filter QCOM,$(1)),$(filter true,$(BOARD_USES_QCOM_HARDWARE))),true,false)
