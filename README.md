---
layout: default
title: Home
permalink: /
---

# DCS Extensions (DCSExt)

DCS Extensions (DCSExt) is a Lua library that expands the mission-scripting
environment of Digital Combat Simulator (DCS), a combat flight simulator where
mission authors write Lua scripts that run inside a heavily sandboxed engine.
Because DCS strips out os, io, lfs, package, and require after loading,
ordinary Lua libraries cannot be used; DCSExt is built specifically to survive
that sandbox and be loaded through the game's plugin system with a single line
added to MissionScripting.lua.

It provides a broad, modular toolkit: vector math and geometry, containers and
data structures, JSON and string utilities, class/object system, timers, TACAN
helpers, AI and world helpers, UI, terrain/environment queries, debugging, and
type checking. Everything is organized as submodules under one dcsext global,
so mission authors can pull in only what they need while keeping memory
overhead low—no background processes or auto-indexing run unless a function is
actually called.

You should use it if you build DCS missions and want richer, more maintainable
scripting without reinventing utilities for math, data handling, or game-world
interaction. It is LGPLv3-licensed, actively developed, ships as a release zip
that drops into the saved-games folder, and includes unit tests and generated
API docs.

## Using the Mission Bundle

The generated [dcsext-mission.lua](https://github.com/jtoppins/lua-libs/releases/latest)
is a single-file, self-contained bundle of the entire DCSExt library, produced
by make bundle (and shipped as a separate release asset, not inside the
installable zip). It is designed for the DCS mission runtime, where require,
package, and most stdlib modules have been removed: it inlines all submodules,
strips require calls, and falls back to stubs only when ambient os/io/lfs are
unavailable, so it loads cleanly in a sanitized environment.

To use it in the Mission Editor, build or download dcsext-mission.lua, then add
a trigger that runs early (for example, condition "Time More" than 0 seconds,
or mission start) with the action "DO SCRIPT FILE" pointing at
dcsext-mission.lua. That executes the bundle once and registers the global
dcsext table, after which other mission scripts and trigger actions can call
dcsext.vector, dcsext.table, etc. Because the bundle is self-contained, no
installation into `<SAVED_GAMES>/DCS/Scripts` is required for that mission,
making it convenient for sharing missions or running on servers where DCSExt is
not installed.

## Contribution Guide

Contributions can be made with a github pull request but features and/or
changes need to be discussed first. Code is licensed under LGPLv3 and
contributions must be licensed under the same. For any issues or feature
requests please use the issue tracker and file a new issue. Make sure to
provide as much detail about the problem or feature as possible. New
development is done in feature branches which are eventually merged into
`master`, base your features and fixes off `master`.

Tests are documented on the
[Tests](https://jtoppins.github.io/lua-libs/tests/) page.

### Setup the Development Environment

The easiest way to setup the development environment is to use Windows
Subsystem for Linux. Do this by starting a powershell console by
hitting keys Win+r and type `powershell`. Once in the shell, run the
following command:

```bash
wsl --install -d "Debian"
```

If you are having trouble see
[Microsoft's help](https://learn.microsoft.com/en-us/windows/wsl/install).
See also [WSL devel env setup](https://learn.microsoft.com/en-us/windows/wsl/setup/environment#set-up-your-linux-username-and-password).

After you have setup your Linux user you can run the following commands
in a bash prompt to finalize the setup. It is assumed you are using
Debian.

```bash
cd ~
apt install -y git
git clone https://github.com/jtoppins/lua-libs.git
cd lua-libs
./scripts/devel-setup
```

The `devel-setup` script will attempt to install additional packages that
lua-libs uses to run unit-tests and install code directly from the source tree.

## Installation

This script library can be installed into `<SAVED_GAMES>/DCS/Scripts`. The
[release zip](https://github.com/jtoppins/lua-libs/releases/latest) should
be able to be unzipped right into the DCS saved games folder.

### Modifying `MissionScripting.lua`

You can find the `MissionScripting.lua` file in the game install directory
under `Scripts`. This file must be modified to load all script libraries
of DCSExt. DCSExt attempts to make this rather easy by only needing to add
a single line to the `MissionScripting.lua` file.

```diff
  --Initialization script for the Mission lua Environment (SSE)

  dofile('Scripts/ScriptingSystem.lua')
+ dofile(lfs.writedir()..'Scripts/loadplugins.lua')

  --Sanitize Mission Scripting environment
  --This makes unavailable some unsecure functions.
  --Mission downloaded from server to client may contain potentialy harmful lua code that may use these functions.
  --You can remove the code below and make availble these functions at your own risk.

  local function sanitizeModule(name)
    _G[name] = nil
    package.loaded[name] = nil
  end

  do
    sanitizeModule('os')
    sanitizeModule('io')
    sanitizeModule('lfs')
    _G['require'] = nil
    _G['package'] = nil
  end
```

This preserves the environment sanitization so any scripts existing in
mission files are still limited.

### Exporting other Libraries

Additional libraries can be exported to the mission environment by
modifying the `<SAVED_GAMES>/DCS/Config/missionplugins.cfg` file
to include the list of addition libraries that you want loaded.

## Library Overhead

Other than a small amount of additional memory used to load DCSExt and
store its byte-code in memory. No additional processes or auto-indexing
are started behind the scenes unlike other frameworks/libraries. DCSExt
will just sit in memory until something calls one of its functions.

## Contact Us

* [discord](https://discord.gg/kG38MDqDrN)
