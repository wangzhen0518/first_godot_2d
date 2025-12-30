extends Area2D

signal dead
signal hit

@export var speed := 400

var screen_size: Vector2
var health := 5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    screen_size = get_viewport_rect().size
    hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    if visible:
        var velocity := Vector2.ZERO
        if Input.is_action_pressed("move_right"):
            velocity.x += 1
        elif Input.is_action_pressed("move_left"):
            velocity.x -= 1
        if Input.is_action_pressed("move_up"):
            velocity.y -= 1
        elif Input.is_action_pressed("move_down"):
            velocity.y += 1

        if velocity.length() > 0:
            velocity = velocity.normalized() * speed
            if velocity.x != 0:
                $AnimatedSprite2D.animation = "walk"
            elif velocity.y != 0:
                $AnimatedSprite2D.animation = "up"
            $AnimatedSprite2D.flip_h = velocity.x < 0
            $AnimatedSprite2D.flip_v = velocity.y > 0
            $AnimatedSprite2D.play()
        else:
            $AnimatedSprite2D.stop()

        position = (position + velocity * delta).clamp(Vector2.ZERO, screen_size)


func start(pos: Vector2):
    reset()
    position = pos
    show()
    $CollisionShape2D.disabled = false


func reset():
    health = 10
    $AnimatedSprite2D.animation = "walk"
    $AnimatedSprite2D.flip_h = false
    $AnimatedSprite2D.flip_v = false


func _on_body_entered(body: Node2D) -> void:
    body.queue_free()
    health -= 1
    hit.emit()
    if health == 0:
        hide()
        dead.emit()
        $CollisionShape2D.set_deferred("disabled", true)


func _on_button_pressed() -> void:
    visible = not visible
