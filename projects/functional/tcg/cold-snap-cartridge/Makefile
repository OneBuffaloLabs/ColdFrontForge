COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

SCAD_FILE ?= src/cold-snap-cartridge.scad

TARGETS   := models/cold-snap-cartridge-bottom.stl \
             models/cold-snap-cartridge-top-card-rom.stl \
             models/cold-snap-cartridge-top-cold-snap.stl \
             models/cold-snap-cartridge-top-blank.stl

.PHONY: all clean bottom top top-card-rom top-cold-snap top-blank

all: $(TARGETS)

bottom:        models/cold-snap-cartridge-bottom.stl
top:           top-card-rom top-cold-snap top-blank
top-card-rom:  models/cold-snap-cartridge-top-card-rom.stl
top-cold-snap: models/cold-snap-cartridge-top-cold-snap.stl
top-blank:     models/cold-snap-cartridge-top-blank.stl

models/cold-snap-cartridge-bottom.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [bottom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="bottom"' $(SCAD_FILE)

models/cold-snap-cartridge-top-card-rom.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [top-card-rom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="card-rom"' $(SCAD_FILE)

models/cold-snap-cartridge-top-cold-snap.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [top-cold-snap] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="cold-snap"' $(SCAD_FILE)

models/cold-snap-cartridge-top-blank.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [top-blank] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="blank"' $(SCAD_FILE)

clean:
	@$(call RM_RF,models)

-include $(wildcard models/*.deps)
