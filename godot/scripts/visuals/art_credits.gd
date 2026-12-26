extends RefCounted
# The source notice must remain in every export that contains the adapted house.
const NOTICE_PATH="res://HAN-HOUSE-LICENSE.txt"
const CONTRIBUTORS="Other reused art (CC0)\nQuaternius: bunny rig/animations, Stylized Nature MegaKit, Meadow Bee and Snake.\nhttps://poly.pizza/m/irZjWFARyl\nhttps://poly.pizza/m/HvfIku26CK\nhttps://poly.pizza/m/x9x0viZs8V\nhttps://quaternius.com/packs/stylizednaturemegakit.html\n\nPoly Haven: Moon 01 and Aerial Beach 01 textures.\nhttps://polyhaven.com/a/moon_01\nhttps://polyhaven.com/a/aerial_beach_01\n\nVVayToyek: Chinese four-corner pavilion.\nhttps://vvaytoyek.itch.io/chinese-four-corner-pavilion-free\n\nInnerscene: Buddhist Temple Pagoda.\nhttps://www.innerscene.com/tools/library/3d-parts/buddhist-temple-pagoda-c5ebacdc\n\nPixor: Turtle.\nhttps://pixor.art/library/creatures/turtle/\n\nMish7913: Hay Bale.\nhttps://opengameart.org/content/hay-bale-0\n\nCC0 terms: https://creativecommons.org/publicdomain/zero/1.0/\nModels/textures are adapted as recorded in the source repository. Original story illustrations, interface art and synthesized audio were made for this game. No endorsement is implied.\n\n"
const SOURCE_HEADING := "Full Han house source and license notice:"
const HUD_THEME = preload("res://scripts/visuals/hud_theme.gd")
static func summary() -> String:
 return "Han house / 0 A.D.\nOriginal author: Wildfire Games\nhttps://www.wildfiregames.com/\nCC BY-SA 3.0\nhttps://creativecommons.org/licenses/by-sa/3.0/\n\nAdapted for this game: static DAE converted to GLB, coordinate transform applied, texture reduced and alpha removed. The adapted model remains CC BY-SA 3.0. This notice does not relicense independent game code or imply endorsement.\n\n"+CONTRIBUTORS
static func text() -> String:
 return summary() + SOURCE_HEADING + "\n\n" + FileAccess.get_file_as_string(NOTICE_PATH)
static func notice_label(node_name: String, words: String) -> Label:
 var body := Label.new()
 body.name = node_name
 body.text = words
 body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 body.add_theme_font_size_override("font_size", 15)
 return body
static func open(game):
 # C1929: the licence URL wrapped mid-address in the 370px column; the wide
 # frame (C1926) keeps it on one line.
 var list=game.popup_frame("ART CREDITS", true)
 var panel=list.get_parent().get_parent() as PanelContainer
 var top_close: Button = list.get_child(1)
 top_close.text="BACK TO SETTINGS"
 var credits_scroll := list.get_parent() as ScrollContainer
 panel.set_meta("controller_visible_page_focus", true)
 panel.set_meta("keyboard_visible_page_focus", true)
 panel.set_meta("controller_menu_back", true)
 game.enable_popup_reading_focus(credits_scroll)
 var jump := Button.new()
 jump.name = "SourceNoticeJump"
 jump.text = "JUMP TO HAN HOUSE LICENSE"
 jump.custom_minimum_size.y = 44
 list.add_child(jump)
 list.add_child(notice_label("ArtCreditsNotice", summary()))
 var heading := notice_label("SourceNoticeHeading", SOURCE_HEADING)
 heading.add_theme_font_size_override("font_size", 18)
 heading.focus_mode = Control.FOCUS_CLICK
 var heading_focus := StyleBoxFlat.new()
 heading_focus.draw_center = false
 heading_focus.border_color = HUD_THEME.ACCENT
 heading_focus.border_width_bottom = 2
 heading.add_theme_stylebox_override("focus", heading_focus)
 list.add_child(heading)
 list.add_child(notice_label("SourceLicenseNotice", FileAccess.get_file_as_string(NOTICE_PATH)))
 jump.pressed.connect(func():
  var followed := credits_scroll.follow_focus
  credits_scroll.follow_focus = false
  credits_scroll.scroll_vertical = int(heading.position.y)
  heading.grab_focus()
  credits_scroll.follow_focus = followed
 )
 # C1944: the notice runs several screens; offer the same way back that How To
 # Play has (C1942). Kept before the close button so the last child is unchanged.
 var to_top=Button.new()
 to_top.text="BACK TO TOP"
 to_top.custom_minimum_size.y=44
 to_top.pressed.connect(func():
  credits_scroll.scroll_vertical = 0
  top_close.grab_focus()
 )
 list.add_child(to_top)
 var close=Button.new()
 close.text="BACK TO SETTINGS"
 close.custom_minimum_size.y=44
 close.pressed.connect(func(): panel.queue_free())
 list.add_child(close)
 HUD_THEME.style_popup(list)
 heading.add_theme_color_override("font_color", HUD_THEME.GOLD)
 top_close.grab_focus()
 return list
