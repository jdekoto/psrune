# main program entry, we'll test sokol with the clear framebuffer demo
import args
import sokol/[app as sapp, gfx as sg, glue as sglue, log as slog]

var cfg: args.Config

const
  windowWidth = 320
  windowHeight = 240
    
var passAction = PassAction(
  colors: [ ColorAttachmentAction( loadAction: loadActionClear, clearValue: (1, 0, 0, 0)) ]
)

proc init() {.cdecl.} =
  sg.setup(sg.Desc(
    environment: sglue.environment(),
    logger: sg.Logger(fn: slog.fn),
  ))
  
  # TODO: actually implement the emulation init functions
  
proc frame() {.cdecl.} =
  var g = passAction.colors[0].clearValue.g + 0.01
  passAction.colors[0].clearValue.g = if g > 1.0: 0.0 else: g
  beginPass(Pass(action: passAction, swapchain: sglue.swapchain()))
  endPass()
  commit() 

proc cleanup() {.cdecl.} =
  sg.shutdown()

proc main() =
  cfg = parseArgs()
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
