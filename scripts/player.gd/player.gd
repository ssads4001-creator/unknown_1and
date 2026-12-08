extends CharacterBody3D
@export var speed = 7.0
@export var jump_velocity = 5.0
var hp = 100
var wood = 0
var stone = 0
var gold = 0
func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= 12.0 * delta
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		look_at(position + direction, Vector3.UP)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	move_and_slide()
func add_wood(a):
	wood += a
func add_stone(a):
	stone += a
func add_gold(a):
	gold += a
func take_damage(amount):
	hp -= amount
	if hp <= 0:
		hp = 100
		position = Vector3(0, 1, 5)
