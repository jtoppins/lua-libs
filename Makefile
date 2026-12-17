MAKEFLAGS := --no-print-directory

PHONY := __all
__all:

unexport LC_ALL
unexport GREP_OPTIONS

this-makefile := $(lastword $(MAKEFILE_LIST))
srctree := $(realpath $(dir $(this-makefile)))

# Beautify output
# ----------------------------------------------------------------
# Build commands start with "cmd_". You can optionally define
# "quiet_cmd_*". If defined, the short log is printed. Otherwise,
# no log from that command is printed by default.
#
# e.g.)
#    quiet_cmd_install = INSTALL  $(SOURCE)
#          cmd_install = $(INSTALL) $(SOURCE) $(DEST)
#
# A simple variant is to prefix commands with $(Q) - that's useful
# for commands that shall be hidden in non-verbose mode.
#
#    $(Q)$(INSTALL) foo
#
# If BUILD_VERBOSE contains 1, the whole command is echoed.
# Use 'make V=1' to see the full commands

ifeq ("$(origin V)", "command line")
	BUILD_VERBOSE = $(V)
endif

quiet = quiet_
Q = @

ifneq ($(findstring 1, $(BUILD_VERBOSE)),)
	quiet =
	Q =
endif

# If the user is running make -s (silent mode), suppress echoing of
# commands
ifneq ($(findstring s,$(firstword -$(MAKEFLAGS))),)
quiet=silent_
override BUILD_VERBOSE :=
endif

export quiet Q BUILD_VERBOSE

cmd = $(if $(Q),@set -e; echo "$(quiet_cmd_$(1))"; $(cmd_$(1)),$(cmd_$(1)))
chkprefix = $(if $(INSTALLPREFIX),$(call cmd,$(1)),$(error PREFIX not defined.))

# prefix is used to change the install target
INSTALLPREFIX = $(if $(PREFIX), "$(PREFIX)"/,)
MODNAME       := dcsext
PROJ_VERSION  ?= $(shell git describe)

LUA_PATH := $(CURDIR)/src/?.lua;$(CURDIR)/scripts/?.lua;;
export LUA_PATH

# Make variables
INSTALL               = install
INSTALLFLAGS          = --compare
ZIP                   = zip
ZIP_OPTS              = $(if $(Q),-q)
TAR                   = tar
SED                   = sed
LUA                   = lua5.1
LUACC                 = luac
LUACHECK              = luacheck
LUACHECK_OPTS         = $(if $(Q),-q)
LUATESTS              = busted
LUADOC                = ldoc
LUADOC_OPTS           = $(if $(Q),-q) -i
GREP                  = grep
GREP_OPTS             = $(if $(Q),-q)
GENBUNDLE             = $(srctree)/scripts/genbundle
APIDIFF               = $(srctree)/scripts/apidiff
TZ                    = "UTC 0"
DISTPREFIX            := .build
SCRIPTS_INSTALL_PATH  = $(INSTALLPREFIX)Scripts
CONFIGS_INSTALL_PATH  = $(INSTALLPREFIX)Config
READ_GLOBALS := net|atmosphere|country|env|Unit|StaticObject|Group|coalition|world|timer|trigger|missionCommands|coord|land|SceneryObject|AI|Controller|radio|Airbase|VoiceChat|Disposition|Spot|Warehouse|log

export PREFIX PROJ_VERSION
export INSTALL INSTALLFLAGS ZIP TAR SED LUA LUACC LUACHECK LUATESTS TZ
export LUACHECK_OPTS LUADOC LUADOC_OPTS

generated_docs := docs/_reference
generated_template := src/$(MODNAME).lua.in
generated_sources := src/$(MODNAME).lua
source_files := $(generated_sources)
source_files += $(filter %.lua, $(wildcard src/$(MODNAME)/* src/$(MODNAME)/*/*))
bundle_file := $(MODNAME)-mission.lua
bundle_sources := $(filter-out $(generated_sources),$(source_files))
rm-files := $(generated_docs) $(generated_sources) $(bundle_file)
install-targets := mod_install

PHONY += all
__all: all

PHONY += all
all: generated

PHONY += generated generated-docs
generated: $(generated_sources)
generated-docs: $(generated_docs)

PHONY += install mod_install
mod_install: generated
	$(call chkprefix,mod_install)

PHONY += itests
itests: bundle install
	$(call chkprefix,itests_install)

install: $(install-targets)

PHONY += uninstall
uninstall:
	$(call chkprefix,mod_remove)

PHONY += dist bundle
dist: bundle $(MODNAME)-$(PROJ_VERSION).zip

bundle: $(bundle_file)

$(MODNAME)-$(PROJ_VERSION).zip: PREFIX=$(DISTPREFIX)
$(MODNAME)-$(PROJ_VERSION).zip: install
	$(call cmd,distzip)

PHONY += check syntax tests shadowed
check: syntax tests generated-docs shadowed

shadowed:
	$(call cmd,shadowed)

syntax: generated
	$(Q)$(LUACHECK) $(LUACHECK_OPTS) src tests scripts/gendocs \
		$(GENBUNDLE) $(APIDIFF)
	$(Q)git diff --check

.PHONY += apidiff
apidiff:
	$(Q)$(APIDIFF)

tests: generated bundle
	$(Q)(cd tests; $(LUATESTS))

PHONY += bench bench-full
bench: generated
	$(Q)(cd tests; $(LUATESTS) --run=bench)

bench-full: generated
	$(Q)(cd tests; $(LUATESTS) --run=bench-full)

PHONY += docs
docs: generated generated-docs

PHONY += clean distclean
distclean: clean
	$(Q)rm -rf $(DISTPREFIX)
	$(Q)rm -f *.zip

clean:
	$(call cmd,rmfiles)

PHONY += help
help:
	@echo 'Targets:'
	@echo '  clean        - Remove all built artifacts'
	@echo '  distclean    - Remove packaged artifacts'
	@echo '  check        - Run all unit tests and syntax checks'
	@echo '  shadowed     - Grep code base for locals shadowing DCS globals'
	@echo '  syntax       - Run luacheck lint checker'
	@echo '  tests        - Run unit tests'
	@echo '  apidiff      - Compare api/ stubs against the DCS env dump'
	@echo '  docs         - Build documentation'
	@echo '  bundle       - Generate the single-file mission bundle'
	@echo '  install      - Install mod into the directory specified by'
	@echo '                 PREFIX'
	@echo '  itests       - Install integration tests'
	@echo '  uninstall    - Uninstall mod that was installed to PREFIX'
	@echo '  dist         - Build a releasable package, including docs'
	@echo ''
	@echo 'Variables:'
	@echo '  PREFIX       - the location where you want the mod installed'
	@echo ''
	@echo 'Example:'
	@echo '  make install PREFIX=/mnt/c/Users/userfoo/Saved\ Games/DCS'
	@echo ''
	@echo 'This will install mod into "userfoo" saved games folder'

quiet_cmd_shadowed = CHECK   shadowed read_globals
      cmd_shadowed = \
	if $(GREP) $(GREP_OPTS) -rnE  --include='*.lua' \
		'\<local[[:space:]]+([[:alnum:]_]+[[:space:]]*,[[:space:]]*)*($(READ_GLOBALS))\>' $(srctree)/src; then exit 1; fi

quiet_cmd_distzip     = ZIP     $@
      cmd_distzip     = \
		(cd $(PREFIX); $(ZIP) $(ZIP_OPTS) -r .; mv zip.zip ../$@)

quiet_cmd_mod_remove  = RM      $@
      cmd_mod_remove  = \
		rm -rf $(SCRIPTS_INSTALL_PATH)/$(MODNAME)* \
			$(SCRIPTS_INSTALL_PATH)/loadplugins.lua

quiet_cmd_mod_install = INSTALL $(MODNAME)
      cmd_mod_install = \
		mkdir -p $(SCRIPTS_INSTALL_PATH); \
		mkdir -p $(CONFIGS_INSTALL_PATH); \
		cp -aL "$(srctree)"/src/* $(SCRIPTS_INSTALL_PATH); \
		$(INSTALL) $(INSTALLFLAGS) -m 644 -t $(SCRIPTS_INSTALL_PATH) \
			"$(srctree)"/scripts/loadplugins.lua; \
		$(INSTALL) $(INSTALLFLAGS) --backup=numbered -m 644 \
			-t $(CONFIGS_INSTALL_PATH) \
			"$(srctree)"/config/missionplugins.cfg; \
		find $(SCRIPTS_INSTALL_PATH) \( -name '*.lua.in' \) -type f \
			-exec rm -rf {} +

quiet_cmd_itests_install = INSTALL itests
      cmd_itests_install = \
	mkdir -p $(SCRIPTS_INSTALL_PATH)/integrations; \
	cp -aL "$(srctree)"/tests/integrations/. \
		$(SCRIPTS_INSTALL_PATH)/integrations/; \
	$(INSTALL) $(INSTALLFLAGS) -m 644 \
		"$(srctree)/$(bundle_file)" \
		$(SCRIPTS_INSTALL_PATH)/$(bundle_file)

quiet_cmd_rmfiles = CLEAN   $(rm-files)
      cmd_rmfiles = rm -rf $(rm-files)

quiet_cmd_genfile = GEN     $@
      cmd_genfile = \
		$(SED) -e "s:%VERSION%:$(PROJ_VERSION):" $< > $@

$(generated_sources): %.lua: %.lua.in
	$(call cmd,genfile)

quiet_cmd_genbundle = GEN     $@
      cmd_genbundle = \
		$(GENBUNDLE) $(generated_template) \
			$(PROJ_VERSION) $(bundle_sources) > $@

$(bundle_file): $(generated_template) $(bundle_sources) $(GENBUNDLE)
	$(call cmd,genbundle)

quiet_cmd_gendocs = LDOC    $@
      cmd_gendocs = \
		mkdir -p $@; \
		$(LUADOC) $(LUADOC_OPTS) --filter pl.pretty.dump \
			src >$@/.refdump 2>$@/.refwarn; \
		test ! -s $@/.refwarn || \
			{ cat $@/.refwarn >&2; rm -rf $@; exit 1; }; \
		scripts/gendocs --output $@ - <$@/.refdump; \
		rm -f $@/.refdump $@/.refwarn

$(generated_docs): $(source_files) scripts/gendocs
	$(call cmd,gendocs)

.PHONY: $(PHONY)
