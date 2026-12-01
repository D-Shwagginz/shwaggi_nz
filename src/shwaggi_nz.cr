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
  DOOCR_LOGO = embed_image("./rsrc/doo-cr.png")
  ME         = embed_image("./rsrc/Shwagginz.jpg")

  state about_popup : Bool = false

  def build : Widget
    window("Hello World", 1280, 720) do
      menubar do
        menu("Shwaggi.nz") do
          menu_item("About") { self.about_popup = !self.about_popup }
        end
      end

      if about_popup
        popup(x: 150.0, y: 120.0, padding: 10.0) do
          vstack do
            text("\nshwaggi.nz powered by Crymbleui, Crystal,\nand served through Github Pages")
            button("Close") { self.about_popup = false }
          end
        end
      end

      hstack do
        expanded(fill_area: true) do
          tabs do
            tab("About Me") do
              expanded do
                vstack do
                  image(ME, width: 1080, height: 1057)
                  expanded do
                    scroll_view do
                      vstack do
                        text("Hello! I'm Devin Shwagginz.", font_scale: 0)
                        flow(hspacing: 4.0, vspacing: 2.0) do
                          "I'm a programmer, game dev, computer tech, and enthusiast of retro technology".split(" ").each do |word|
                            text(word)
                          end
                        end

                        flow(hspacing: 4.0, vspacing: 2.0) do
                          "Languages - Crystal, C".split(" ").each do |word|
                            text(word)
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
        expanded(fill_area: true, flex: 4) do
          tabs do
            tab("Doo-cr") do
              expanded do
                vstack do
                  image(DOOCR_LOGO, width: 520.0, height: 520.0/2.99576271186)
                  expanded do
                    scroll_view do
                      vstack do
                        flow(hspacing: 4.0, vspacing: 2.0) do
                          "Doo-cr is a source port of DOOM written entirely in Crystal.\n
It was written using a ".split(" ").each do |word|
                            text(word)
                          end
                        end
                        button(
  "Visit Documentation",
  background_color: CrymbleUI::Color.new(0, 0, 0, 0),
  text_color: CrymbleUI::Color.new(60, 130, 240, 255),
  padding: 0.0
) do
    Process.run("xdg-open", ["https://github.com/wolfgang371/crymbleui"])
end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

CrymbleUI.run(Shwaggi_nz.new)
