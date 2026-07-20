# Arugment/Config Handling
import std/[parseopt, strutils, os]

type
  Config* = object
    gamePath*: string
    biosPath*: string
    exeFlag*: bool 
    debugFlag*: bool
    scaleMul*: int

const defaultScale = 2
const versionString = "psrune v0.0.1"


proc printHelp() =
  echo """
psrune v0.0.1 - lightweight ps1 emulator

usage: psrune [options] </path/to/exe/or/iso>

options:
  --bios=<path>   use real bios instead of the default HLE
  --exe           clarify that the game path is an exe
  --scale=<n>     scales window by entered multiplier
  --debug         enables the debug TUI interface
  --version       prints the version for this program
  -h, --help      prints this screen
"""

proc parseArgs*(): Config =
  result.scaleMul = defaultScale
  var p = initOptParser()
  for kind, key, val in p.getopt():
    case kind
    of cmdArgument:
      if result.gamePath.len > 0:
        stderr.writeLine("error: multiple image paths given")
        quit(1)
      result.gamePath = key
    of cmdLongOption, cmdShortOption:
      case key
      of "bios":
        result.biosPath = val
      of "exe":
        result.exeFlag = true 
      of "scale":
        result.scaleMul = parseInt(val)
      of "debug":
        result.debugFlag = true
      of "v", "version":
        echo versionString
        quit(0)
      of "h", "help":
        printHelp()
        quit(0)
      else:
        stderr.writeLine("error: unknown option and key")
        quit(1)
    of cmdEnd: discard

  if result.gamePath.len == 0:
    stderr.writeLine("error: no image/executable given\n")
    printHelp()
    quit(1)
  if not fileExists(result.gamePath):
    stderr.writeLine("error: there isn't an image or executable in the specified path: " & result.gamePath)
    quit(1)
  if not result.exeFlag and not result.gamePath.endsWith(".iso"):
    stderr.writeLine("error: image expected but given something unfamilar.")
    quit(1)
  if result.exeFlag and not result.gamePath.endsWith(".exe"):
    stderr.writeLine("error: executable expected but given some random ass file.")
    quit(1)
  if result.biosPath.len > 0 and not fileExists(result.biosPath):
    stderr.writeLine("error: there isn't a bios binary at given path: " & result.biosPath)
    quit(1)
