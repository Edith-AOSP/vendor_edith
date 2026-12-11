# Copyright (C) 2017 Unlegacy-Android
# Copyright (C) 2017,2020 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

SHA256 := prebuilts/build-tools/path/$(HOST_PREBUILT_TAG)/sha256sum

.PHONY: edith
edith: $(INTERNAL_OTA_PACKAGE_TARGET) $(DEFAULT_GOAL)
	$(hide) _cdate=$$(date -u -d @$$(cat $(BUILD_DATETIME_FILE)) +%Y%m%d-%H%M); \
		_pkg="$(PRODUCT_OUT)/$(EDITH_BUILD_VERSION)-$${_cdate}-$(EDITH_BUILD_TYPE).zip"; \
		rm -f "$(PRODUCT_OUT)"/$(EDITH_BUILD_VERSION)-*-$(EDITH_BUILD_TYPE).zip "$(PRODUCT_OUT)"/$(EDITH_BUILD_VERSION)-*-$(EDITH_BUILD_TYPE).zip.sha256sum; \
		ln -f $(INTERNAL_OTA_PACKAGE_TARGET) "$$_pkg"; \
		$(SHA256) "$$_pkg" | sed "s|$(PRODUCT_OUT)/||" > "$${_pkg}.sha256sum"; \
		echo " "; \
		echo -e "\t ================================================= Build complete ================================================="; \
		echo -e "\t Zip: $$_pkg"; \
		echo -e "\t SHA256: `cat $${_pkg}.sha256sum | awk '{print $$1}' `"; \
		echo -e "\t Size: `du -sh "$$_pkg" | awk '{print $$1}' `"; \
		echo -e "\t =================================================================================================================="

# Target-files and OTA from one build invocation, so the saved target-files zip is the exact
# baseline the running build came from.
EDITH_TARGET_FILES := $(PRODUCT_OUT)/obj/PACKAGING/target_files_intermediates/$(PRODUCT_NAME)-target_files.zip

.PHONY: edith-ota-full edith-ota-incremental
edith-ota-full: target-files-package ota_from_target_files
	$(hide) _cdate=$$(date -u -d @$$(cat $(BUILD_DATETIME_FILE)) +%Y%m%d-%H%M); \
		_pkg="$(PRODUCT_OUT)/$(EDITH_BUILD_VERSION)-$${_cdate}-$(EDITH_BUILD_TYPE)-full-ota.zip"; \
		$(HOST_OUT_EXECUTABLES)/ota_from_target_files $(EDITH_TARGET_FILES) "$$_pkg"; \
		$(SHA256) "$$_pkg" | sed "s|$(PRODUCT_OUT)/||" > "$${_pkg}.sha256sum"; \
		echo "Target files baseline: $(EDITH_TARGET_FILES)"; \
		echo "Full OTA: $$_pkg"

edith-ota-incremental: target-files-package ota_from_target_files
	$(hide) test -n "$(EDITH_TARGET_FILES_BASELINE)" || (echo "EDITH_TARGET_FILES_BASELINE is required (the target-files zip the device is running)"; false)
	$(hide) _cdate=$$(date -u -d @$$(cat $(BUILD_DATETIME_FILE)) +%Y%m%d-%H%M); \
		_pkg="$(PRODUCT_OUT)/$(EDITH_BUILD_VERSION)-$${_cdate}-$(EDITH_BUILD_TYPE)-incremental-ota.zip"; \
		$(HOST_OUT_EXECUTABLES)/ota_from_target_files -i $(EDITH_TARGET_FILES_BASELINE) $(EDITH_TARGET_FILES) "$$_pkg"; \
		$(SHA256) "$$_pkg" | sed "s|$(PRODUCT_OUT)/||" > "$${_pkg}.sha256sum"; \
		echo "Incremental OTA: $$_pkg"
