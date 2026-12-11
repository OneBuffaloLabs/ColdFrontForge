COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

SCAD_FILE ?= mx_clicker_jig.scad
OUT_DIR   ?= models

TARGETS   := $(OUT_DIR)/mx-clicker-jig-plate.stl

.PHONY: all clean plate base cap

all: $(TARGETS)

plate: $(OUT_DIR)/mx-clicker-jig-plate.stl
base:  $(OUT_DIR)/mx-clicker-jig-base.stl
cap:   $(OUT_DIR)/mx-clicker-jig-cap.stl

$(OUT_DIR)/mx-clicker-jig-plate.stl: $(SCAD_FILE) mx_clicker.scad
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [plate] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="plate"' $(SCAD_FILE)

$(OUT_DIR)/mx-clicker-jig-base.stl: $(SCAD_FILE) mx_clicker.scad
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [base] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="base"' $(SCAD_FILE)

$(OUT_DIR)/mx-clicker-jig-cap.stl: $(SCAD_FILE) mx_clicker.scad
	@$(call MKDIR,$(OUT_DIR))
	@echo "--> Rendering [cap] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'render_mode="cap"' $(SCAD_FILE)

clean:
	@$(call RM_F,$(OUT_DIR)/*.stl $(wildcard $(OUT_DIR)/*.deps))

-include $(wildcard $(OUT_DIR)/*.deps)
