extends SceneTree
# C2409: a controller's East button closes every popup, the way Escape does.
# The save warning never marked itself as closable, so B did nothing there while
# Escape closed it, and a controller player had to hunt for the CLOSE button.
func _init(): call_deferred("run")

func press(g, index: int) -> bool:
 var ev := InputEventJoypadButton.new()
 ev.button_index = index
 ev.pressed = true
 return g.handle_card_joypad(ev)

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 await process_frame
 g.set_process(false)
 # The save warning is the popup that had no controller mark.
 g.storage_notice_shown = false
 g.set_storage_warning("stats")
 await process_frame
 await process_frame
 assert(g.popup_stack.size() == 1)
 assert(press(g, JOY_BUTTON_B))
 await process_frame
 assert(g.popup_stack.is_empty())
 # The two menu popups still close with B.
 g.open_settings()
 await process_frame
 await process_frame
 assert(g.popup_stack.size() == 1)
 assert(press(g, JOY_BUTTON_B))
 await process_frame
 assert(g.popup_stack.is_empty())
 g.open_stats()
 await process_frame
 await process_frame
 assert(g.popup_stack.size() == 1)
 assert(press(g, JOY_BUTTON_B))
 await process_frame
 assert(g.popup_stack.is_empty())
 # An open dropdown still owns B, so the popup behind it stays.
 g.open_settings()
 await process_frame
 await process_frame
 var picker = g.popup_stack.back().get_meta("controller_page_picker")
 assert(is_instance_valid(picker))
 picker.get_popup().popup()
 await process_frame
 assert(not press(g, JOY_BUTTON_B))
 assert(g.popup_stack.size() == 1)
 picker.get_popup().hide()
 await process_frame
 # Paging still needs a popup that declares a page, and B works on one that does not.
 assert(press(g, JOY_BUTTON_B))
 await process_frame
 assert(g.popup_stack.is_empty())
 print("PASS popup joypad back closes every popup and leaves open dropdowns alone")
 quit()
