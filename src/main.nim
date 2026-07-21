# main program entry, we'll test sokol with the clear framebuffer demo
import args
import debug
import sokol/[app as sapp, gfx as sg, glue as sglue, log as slog]

var cfg: args.Config

const
  windowWidth = 320
  windowHeight = 240

proc init() {.cdecl.} =
  sg.setup(sg.Desc(
    environment: sglue.environment(),
    logger: sg.Logger(fn: slog.fn),
  ))
  
  # TODO: actually implement the emulation init functions
  
proc frame() {.cdecl.} =
  discard

proc cleanup() {.cdecl.} =
  sg.shutdown()

proc main() =
  cfg = parseArgs()
  
  var debugThread: Thread[void]
  if cfg.debugFlag:
    createThread(debugThread, debugThreadProc)
    
  sapp.run(sapp.Desc(
    initCb: init,
    frameCb: frame,
    cleanupCb: cleanup,
    width: int32(windowWidth * cfg.scaleMul),
    height: int32(windowHeight * cfg.scaleMul),
    windowTitle: "psrune",
    logger: sapp.Logger(fn: slog.fn)
  ))
  
main()
