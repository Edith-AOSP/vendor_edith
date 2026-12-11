EDITH_BUILD_TYPE ?= Community

EDITH_VERSION_NUMBER := 17.0.0
EDITH_VERSION_CODENAME := Amber_Amaryllis

EDITH_BUILD_VERSION := edith_$(EDITH_BUILD)-$(EDITH_VERSION_NUMBER)

# Edith Build information properties
# {EDITH_BUILD_DATE} is expanded at build.prop generation time from BUILD_DATETIME_FILE
# so product config stays stable across builds and avoids Soong/Kati regeneration.
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
   ro.edith.device=$(EDITH_BUILD) \
   ro.edith.version=$(EDITH_VERSION_NUMBER) \
   ro.edith.version_codename=$(EDITH_VERSION_CODENAME) \
   ro.edith.build.version=$(EDITH_BUILD_VERSION)-{EDITH_BUILD_DATE}-$(EDITH_BUILD_TYPE) \
   ro.edith.build.number=$(EDITH_VERSION_NUMBER).{EDITH_BUILD_DATE} \
   ro.edith.build.type=$(EDITH_BUILD_TYPE)
