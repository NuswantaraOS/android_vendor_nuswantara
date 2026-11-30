#
# Copyright (C) 2026 NuswantaraOS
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
#

# NuswantaraOS versioning & branding
NUSWANTARA_VERSION_MAJOR := 6
NUSWANTARA_VERSION_MINOR := 0
NUSWANTARA_VERSION_BASE := $(NUSWANTARA_VERSION_MAJOR).$(NUSWANTARA_VERSION_MINOR)
NUSWANTARA_ANDROID_VERSION := 17

NUSWANTARA_CODENAME ?= Majapahit
NUSWANTARA_BUILD_TYPE ?= UNOFFICIAL
NUSWANTARA_MAINTAINER ?= Community

# Normalize build type to known values
ifeq ($(filter OFFICIAL UNOFFICIAL BETA NIGHTLY RELEASE,$(NUSWANTARA_BUILD_TYPE)),)
    NUSWANTARA_BUILD_TYPE := UNOFFICIAL
endif

_nuswantara_empty :=
_nuswantara_space := $(_nuswantara_empty) $(_nuswantara_empty)
NUSWANTARA_CODENAME_PROP := $(subst $(_nuswantara_space),_,$(strip $(NUSWANTARA_CODENAME)))
NUSWANTARA_MAINTAINER_PROP := $(subst $(_nuswantara_space),_,$(strip $(NUSWANTARA_MAINTAINER)))

NUSWANTARA_BUILD_DATE := $(LINEAGE_BUILD_DATE)

# Full package & internal version string (whitespace-free)
NUSWANTARA_VERSION := NuswantaraOS-v$(NUSWANTARA_VERSION_BASE)-$(NUSWANTARA_ANDROID_VERSION)-$(NUSWANTARA_CODENAME_PROP)-$(NUSWANTARA_BUILD_DATE)-$(NUSWANTARA_BUILD_TYPE)-$(LINEAGE_BUILD)

# Compact display version for Settings / About
NUSWANTARA_DISPLAY_VERSION := v$(NUSWANTARA_VERSION_BASE)-$(NUSWANTARA_CODENAME_PROP)-$(NUSWANTARA_BUILD_TYPE)

# NuswantaraOS system properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.nuswantara.version=$(NUSWANTARA_VERSION) \
    ro.nuswantara.display.version=$(NUSWANTARA_DISPLAY_VERSION) \
    ro.nuswantara.build.version=$(NUSWANTARA_VERSION_BASE) \
    ro.nuswantara.android.version=$(NUSWANTARA_ANDROID_VERSION) \
    ro.nuswantara.codename=$(NUSWANTARA_CODENAME_PROP) \
    ro.nuswantara.build.type=$(NUSWANTARA_BUILD_TYPE) \
    ro.nuswantara.build.date=$(NUSWANTARA_BUILD_DATE) \
    ro.nuswantara.maintainer=$(NUSWANTARA_MAINTAINER_PROP) \
    ro.nuswantara.device=$(LINEAGE_BUILD)

# NuswantaraOS customization hub
ifeq ($(PRODUCT_IS_AUTOMOTIVE),)
PRODUCT_PACKAGES += \
    NuswantaraWings
endif
