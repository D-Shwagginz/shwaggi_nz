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
  WACR_LOGO  = embed_image("./rsrc/wa-cr.png")
  SHTBOY1    = embed_image("./rsrc/sh!tboy1.png")
  SHTBOY2    = embed_image("./rsrc/sh!tboy2.png")
  SHTBOX1    = embed_image("./rsrc/sh!tbox1.png")
  SHTBOX2    = embed_image("./rsrc/sh!tbox2.png")
  ME         = embed_image("./rsrc/Shwagginz.jpg")

  def wrapped_text(text : String)
    text.split("\n").each do |chunk|
      flow(hspacing: 6.0, vspacing: 2.0) do
        chunk.split(" ").each { |word| text(word) }
      end
    end
  end

  state about_popup : Bool = false

  def build : Widget
    window("Shwaggi.nz", 1280, 720) do
      Theme.set(:dark)
      menubar do
        menu("Shwaggi.nz") do
          menu_item("About") { self.about_popup = !self.about_popup }
        end
      end

      if about_popup
        popup(x: 150.0, y: 120.0, padding: 10.0, width: 300.0, height: 120.0) do
          vstack do
            wrapped_text("shwaggi.nz is powered by Crymbleui, Crystal, and served through Github Pages")
            hstack do
              button("Close") { self.about_popup = false }
              text("(C) 2026 Devin Shwagginz")
            end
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
                        wrapped_text("Hello! I'm Devin Shwagginz.\n" +
                                     "I'm a programmer, game dev, computer tech, and enthusiast of retro technology.\n" +
                                     "Languages - Crystal, C\n" +
                                     "Experience - Unreal Engine, Hardware Level Handling of Electronics, " +
                                     "Electronic Repairs")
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
                        wrapped_text("Doo-cr is a source port of DOOM written entirely in Crystal.\n" +
                                     "It is an full port of the DOOM engine, not just of the renderer which is common in things that claim to be a cross-language \"source port.\"\n" +
                                     "It was written using a system I developed called Two-Way-Bindings. " +
                                     "I would take C function, bind them to crystal, then one by one rewrite the functions " +
                                     "in Crystal, turning the definitions in C into extern declarations and using fun at the " +
                                     "Crystal top level to make it export it's the method so that C can effectively bind to it with extern.\n" +
                                     "Doo-cr is fully compatible with DOOM, DOOM II, Final Doom, as well as mods/patch wads and dehacked files. " +
                                     "It also provides a minor dsl for creating engine-level modifications to the source port itself. " +
                                     "It uses raylib-cr and libADLMIDI for the backend and CrymbleUI for the GUI (same as this site!). " +
                                     "Doo-cr is based on PureDoom but has already had many modifications and limits removed from it.")
                      end
                    end
                  end
                end
              end
            end
            tab("Wa-cr") do
              expanded do
                vstack do
                  image(WACR_LOGO, width: 520.0, height: 520.0/6.56315789)
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("Wa-cr is a Crystal library that allows you to use .wad and .lmp files in the context of " +
                                     "DOOM (managing DOOM's graphic formats, sound formats, etc.). You can use it to manage wad data, convert sounds, " +
                                     "extract lumps, convert graphics to pngs and vice versa, and interact with map data. It has a fully fleshed out " +
                                     "documentation and usage tutorials for ease of use.")
                      end
                    end
                  end
                end
              end
            end
            tab("sh!tbox") do
              expanded do
                vstack do
                  fitted do
                    hstack do
                      image(SHTBOX1, width: 520.0, height: 520.0/1.88513514)
                      image(SHTBOX2, width: 520.0, height: 520.0/1.52021563)
                    end
                  end
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("The sh!tbox is a two player fighting stick made out of cardboard with a built in Raspberry Pi 4 running retropi. " +
                                     "It provides HDMI and composite output for use with modern and retro tvs. It has two built in speakers on each side " +
                                     "of the box as well.")
                      end
                    end
                  end
                end
              end
            end
            tab("sh!tboy") do
              expanded do
                vstack do
                  expanded do
                    hstack do
                      image(SHTBOY1, width: 300.0, height: 300.0/0.719607843)
                      image(SHTBOY2, width: 300.0, height: 300.0/0.676056338)
                    end
                  end
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("The sh!tboy is a handheld made out of cardboard. It features 4 face buttons, start, select, a dpad, and two trigger buttons. " +
                                     "It is powered by a built in Raspberry pi nano and has a built in speaker, headphone output, a usb c rechargable battery, and an easily accessible sd card slot.")
                      end
                    end
                  end
                end
              end
            end
            tab("TSH-cr") do
              expanded do
                vstack do
                  text("\nT(wenty) S(ix) h(undred) - Cr(ystal)", font_scale: 6)
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("TSH-cr is a Crystal library designed to aid in the creation of games that are in the style of games on the Atari 2600. " +
                                     "It provides easy graphics creation using paletted number arrays for pixel data. It leverages libSunVox for " +
                                     "multi-voice midi synthesis for sound effects and music generation. On it's repo you can find many examples " +
                                     "that shows how to interact with audio, physics, graphics, and inputs as well as a recreation of space invaders " +
                                     "which takes up less than 400 lines.")
                      end
                    end
                  end
                end
              end
            end
            tab("cr6502") do
              expanded do
                vstack do
                  text("\ncr6502", font_scale: 6)
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("cr6502 is a Crystal 6502 cpu emulator. It works well alongside cry-bus to emulate the cpu on a system bus. " +
                                     "It has a built-in 6502 asm interpreter as well as ways to set its reset and break vectors. You can also find an example which works " +
                                     "with cry-bus to perform multiplication.")
                      end
                    end
                  end
                end
              end
            end
            tab("cry-bus") do
              expanded do
                vstack do
                  text("\nCrystal Bus", font_scale: 6)
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("cry-bus is a Crystal system bus emulator. It works with Circuits which can be connected to a Bus to input and output " +
                                     "data along the address segments of the Circuit. It comes with examples of bank switching, a general bus, and emulated memory.")
                      end
                    end
                  end
                end
              end
            end
            tab("bindings") do
              expanded do
                vstack do
                  text("\nCrystal Bindings", font_scale: 6)
                  expanded do
                    scroll_view do
                      vstack do
                        wrapped_text("I have created a few Crystal bindings to C libraries such as bindings to wfc (Wave Function Collapse), libserialport, and ode (Open Dynamics Engine).")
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
