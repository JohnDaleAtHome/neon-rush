extends SceneTree
# W22 browser matrix: the Safari/Firefox-class analysis in
# docs/W22-BROWSER-MATRIX.md holds only while the Web export stays
# single-threaded WASM (no cross-origin isolation needed), GDExtension-free
# and present. Pin those preset properties so a drift trips the matrix.
func _init(): call_deferred("run")

func run():
 var path = "res://export_presets.cfg"
 assert(FileAccess.file_exists(path), "export_presets.cfg exists")
 var text = FileAccess.open(path, FileAccess.READ).get_as_text()
 assert(text.contains('platform="Web"'), "Web export preset present")
 assert(text.contains("variant/thread_support=false"), "Web export stays single-threaded WASM (Safari cross-origin isolation not required)")
 assert(text.contains("variant/extensions_support=false"), "Web export stays GDExtension-free")
 assert(text.contains("tools/*"), "Web export leaves dev tools out of the download")
 # the Compatibility (WebGL2) renderer is the project-wide choice
 var project = FileAccess.open("res://project.godot", FileAccess.READ).get_as_text()
 assert(project.contains("gl_compatibility"), "project renderer stays gl_compatibility (WebGL2)")
 print("PASS test_web_export_compat")
 quit()
