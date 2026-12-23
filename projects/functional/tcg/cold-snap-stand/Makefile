COMMON_MK ?= $(wildcard ../common.mk ../../common.mk ../../../common.mk ../../../../common.mk ../../../../../common.mk)
include $(firstword $(COMMON_MK))

SCAD_FILE ?= src/cold-snap-stand.scad

TARGETS   := models/cold-snap-stand-toploader.stl \
             models/cold-snap-stand-slab.stl \
             models/cold-snap-stand-cartridge.stl

.PHONY: all clean toploader slab cartridge

all: $(TARGETS)

toploader: models/cold-snap-stand-toploader.stl
slab:      models/cold-snap-stand-slab.stl
cartridge: models/cold-snap-stand-cartridge.stl

models/cold-snap-stand-toploader.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [toploader] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'variant="toploader"' $(SCAD_FILE)

models/cold-snap-stand-slab.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [slab] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'variant="slab"' $(SCAD_FILE)

models/cold-snap-stand-cartridge.stl: $(SCAD_FILE)
	@$(call MKDIR,$(@D))
	@echo "--> Rendering [cartridge] -> $@"
	$(OPENSCAD) $(SCAD_FLAGS) -d $(@:.stl=.deps) -o $@ -D 'variant="cartridge"' $(SCAD_FILE)

clean:
	@$(call RM_RF,models)

-include $(wildcard models/*.deps)
