COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

CORE_SCAD := src/cartridge_core.scad
BASE_SCAD := src/cold-snap-cartridge.scad
PRO_SCAD  := src/cold-snap-cartridge-pro.scad

BASE_TARGETS := models/base/cold-snap-cartridge-bottom.stl \
                models/base/cold-snap-cartridge-top-card-rom.stl \
                models/base/cold-snap-cartridge-top-cold-snap.stl \
                models/base/cold-snap-cartridge-top-blank.stl

PRO_TARGETS  := models/pro/cold-snap-cartridge-pro-bottom.stl \
                models/pro/cold-snap-cartridge-pro-top-slab-rom.stl \
                models/pro/cold-snap-cartridge-pro-top-cold-snap.stl \
                models/pro/cold-snap-cartridge-pro-top-blank.stl

.PHONY: all clean base pro \
        base-bottom base-top-card-rom base-top-cold-snap base-top-blank \
        pro-bottom pro-top-slab-rom pro-top-cold-snap pro-top-blank

all: base pro

base: $(BASE_TARGETS)
pro:  $(PRO_TARGETS)

base-bottom:        models/base/cold-snap-cartridge-bottom.stl
base-top-card-rom:  models/base/cold-snap-cartridge-top-card-rom.stl
base-top-cold-snap: models/base/cold-snap-cartridge-top-cold-snap.stl
base-top-blank:     models/base/cold-snap-cartridge-top-blank.stl

pro-bottom:         models/pro/cold-snap-cartridge-pro-bottom.stl
pro-top-slab-rom:   models/pro/cold-snap-cartridge-pro-top-slab-rom.stl
pro-top-cold-snap:  models/pro/cold-snap-cartridge-pro-top-cold-snap.stl
pro-top-blank:      models/pro/cold-snap-cartridge-pro-top-blank.stl

# Base (35pt Toploader)
models/base/cold-snap-cartridge-bottom.stl: $(BASE_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [base-bottom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="bottom"' $(BASE_SCAD)

models/base/cold-snap-cartridge-top-card-rom.stl: $(BASE_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [base-top-card-rom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="card-rom"' $(BASE_SCAD)

models/base/cold-snap-cartridge-top-cold-snap.stl: $(BASE_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [base-top-cold-snap] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="cold-snap"' $(BASE_SCAD)

models/base/cold-snap-cartridge-top-blank.stl: $(BASE_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [base-top-blank] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="blank"' $(BASE_SCAD)

# Pro (PSA / TAG Graded Slab)
models/pro/cold-snap-cartridge-pro-bottom.stl: $(PRO_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [pro-bottom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="bottom"' $(PRO_SCAD)

models/pro/cold-snap-cartridge-pro-top-slab-rom.stl: $(PRO_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [pro-top-slab-rom] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="slab-rom"' $(PRO_SCAD)

models/pro/cold-snap-cartridge-pro-top-cold-snap.stl: $(PRO_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [pro-top-cold-snap] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="cold-snap"' $(PRO_SCAD)

models/pro/cold-snap-cartridge-pro-top-blank.stl: $(PRO_SCAD) $(CORE_SCAD)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [pro-top-blank] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'part_to_render="top"' -D 'pill_variant="blank"' $(PRO_SCAD)

clean:
	@$(call RM_RF,models)

-include $(wildcard models/*/*.deps)
