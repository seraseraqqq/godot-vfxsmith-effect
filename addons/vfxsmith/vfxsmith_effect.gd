extends AnimatedSprite2D
## A VfxSmith effect. Instance the scene where the effect happens (its pivot is the node position), set `facing`
## to -1 to mirror it, and connect `beat` to apply damage, hit-stop or camera shake on the impact frames.

signal beat(index: int)

@export var beats: PackedInt32Array = PackedInt32Array()
@export var free_on_finish := true
@export var facing := 1.0:
	set(value):
		facing = value
		scale.x = absf(scale.x) * (1.0 if value >= 0.0 else -1.0)

var _next := 0


func _ready() -> void:
	frame_changed.connect(_on_frame_changed)
	animation_finished.connect(func(): if free_on_finish: queue_free())
	if not is_playing():
		play(&"default")
	# Defer frame-zero beats so callers can connect immediately after add_child().
	_on_frame_changed.call_deferred()


func _on_frame_changed() -> void:
	while _next < beats.size() and frame >= beats[_next]:
		beat.emit(_next)
		_next += 1


## Spawns a pack scene at a position: VfxSmith effects are authored facing right.
static func spawn(scene: PackedScene, parent: Node, at: Vector2, facing_dir := 1.0) -> AnimatedSprite2D:
	var fx := scene.instantiate()
	parent.add_child(fx)
	fx.global_position = at
	fx.facing = facing_dir
	return fx
