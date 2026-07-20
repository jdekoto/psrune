# Package

version       = "0.0.1"
author        = "Dylan Turner"
description   = "a lightweight ps1 emulator that just runs the game in a window and has a debug TUI"
license       = "MIT"
srcDir        = "src"
bin           = @["main"]


# Dependencies

requires "nim >= 2.2.10"

requires "sokol >= 0.6.0"
requires "textalot >= 0.1.0"

requires "paddy >= 0.1.0"