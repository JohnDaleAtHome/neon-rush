extends RefCounted
## C2400: the player's reduced-motion option, for visual scripts that animate
## themselves. main.gd freezes the character's AnimationPlayer when reduced
## motion is on, but chapter decoration that runs its own _process kept
## flickering and swinging. This walks up to the node that owns `options` (the
## game root) and reports whether reduced motion is on, so those scripts can
## hold a steady pose instead. Cached: the owner is stable for a whole scene.
static var _owner_cache: Object = null

static func owner_of(from: Node) -> Node:
	if _owner_cache != null and is_instance_valid(_owner_cache):
		return _owner_cache as Node
	var n: Node = from
	while n != null:
		if n.get("options") != null:
			_owner_cache = n
			return n
		n = n.get_parent()
	return null

static func quiet(from: Node) -> bool:
	var main := owner_of(from)
	if main == null: return false
	var opts = main.get("options")
	if opts == null: return false
	# C2311: Fewer visual effects already turns off camera shake and the score
	# count-up, and a player choosing it is asking for less motion, so the
	# scenery holds still for it too. The runner's own animation stays with
	# Motion: reduced, which is the setting that stops the character.
	return bool(opts.get("motion")) or bool(opts.get("light"))
