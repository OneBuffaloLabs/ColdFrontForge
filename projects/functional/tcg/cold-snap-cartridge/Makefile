COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

SCAD_FILE ?= src/cold-snap-cartridge.scad

TARGETS   := models/cold-snap-cartridge-bottom.stl \
             models/cold-snap-cartridge-top.stl

.PHONY: all clean bottom top

all: $(TARGETS)

bottom: models/cold-snap-cartridge-bottom.stl
top:    models/cold-snap-cartridge-top.stl

models/cold-snap-cartridge-bottom.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [bottom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="bottom"' $(SCAD_FILE)

models/cold-snap-cartridge-top.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [top] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' $(SCAD_FILE)

clean:
	@$(call RM_RF,models)

-include $(wildcard models/*.deps)
