require "crymble-ui"

module CrymbleUI
  def self.run(app : CrymbleUI::App)
    {% if flag?(:darwin) %}
      # Cocoa/AppKit (windows, menus) must be created on the process's main thread
      run_gui(app)
    {% elsif Fiber.has_constant?("ExecutionContext") %}
      Fiber::ExecutionContext::Isolated.new("crymbleui-gui") { run_gui(app) }.wait
    {% else %}
      run_gui(app)
    {% end %}
  end
end

include CrymbleUI

class Shwaggi_nz < App
  class ::CrymbleUI::Image
    @clicked : Proc(Nil)?

    def on_click
      @clicked.try &.call
    end

    def on_click(&func : Proc(Nil))
      @clicked = func
    end
  end

  DOOCR_LOGO = embed_image("./rsrc/doo-cr.png")
  @doocr : WindowPanel?

  def build : Widget
    window("Hello World", 1280, 720) do
      vstack do
        text "Projects"
        image(DOOCR_LOGO, width: 64.0, height: 64.0).on_click do
          @doocr.try &.open
        end
      end
      @doocr = window_panel(title: "Panel A",
        x: 20.0, y: 20.0,
        width: 200.0, height: 150.0,
        closeable: true, id: "tools") do
        vstack(padding: 10.0) do
          text("I'm Panel A")
          text("Drag my title bar!")
        end
      end

      @doocr.try &.on_closed do
        @doocr.try &.closed = true
        Widget.app?.try(&.request_rebuild)
      end
      @doocr.try &.closed = true
    end
  end
end

CrymbleUI.run(Shwaggi_nz.new)
