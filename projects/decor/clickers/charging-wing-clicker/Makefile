COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

SCAD_FILE ?= src/charging-wing-clicker.scad
OUT_DIR   ?= models/v1

TARGETS   := $(OUT_DIR)/charging-wing-clicker-cap-white.stl \
             $(OUT_DIR)/charging-wing-clicker-cap-orange.stl \
             $(OUT_DIR)/charging-wing-clicker-cap-green.stl \
             $(OUT_DIR)/charging-wing-clicker-base.stl \
             $(OUT_DIR)/charging-wing-clicker-base-keychain.stl

.PHONY: all clean cap cap_white cap_orange cap_green base base_keychain

all: $(TARGETS)

cap_white:     $(OUT_DIR)/charging-wing-clicker-cap-white.stl
cap_orange:    $(OUT_DIR)/charging-wing-clicker-cap-orange.stl
cap_green:     $(OUT_DIR)/charging-wing-clicker-cap-green.stl
base:          $(OUT_DIR)/charging-wing-clicker-base.stl
base_keychain: $(OUT_DIR)/charging-wing-clicker-base-keychain.stl
cap:           cap_white cap_orange cap_green

$(OUT_DIR)/charging-wing-clicker-cap-white.stl: $(SCAD_FILE)
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [cap_white] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="cap_white"' $(SCAD_FILE)

$(OUT_DIR)/charging-wing-clicker-cap-orange.stl: $(SCAD_FILE)
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [cap_orange] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="cap_orange"' $(SCAD_FILE)

$(OUT_DIR)/charging-wing-clicker-cap-green.stl: $(SCAD_FILE)
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [cap_green] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="cap_green"' $(SCAD_FILE)

$(OUT_DIR)/charging-wing-clicker-base.stl: $(SCAD_FILE)
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [base] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="base"' -D 'enable_keychain=false' $(SCAD_FILE)

$(OUT_DIR)/charging-wing-clicker-base-keychain.stl: $(SCAD_FILE)
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [base_keychain] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="base_keychain"' $(SCAD_FILE)

clean:
	@$(call RM_RF,models)

-include $(wildcard $(OUT_DIR)/*.deps)
