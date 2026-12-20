extends RigidBody3D

@export_category("Components")
@export var inputC:InputComponent
@export var movementC:MovementComponent
@export var sens = 0.05
@export var pivotP:Node3D
@export var pivotY:Node3D

func _ready():
	inputC.start()
	movementC.start()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(delta):
	inputC.update(delta)
	movementC.update(delta)

	if inputC.quit:
		get_tree().quit()

func _physics_process(delta):
	movementC.physics_update(delta, inputC.moveDir, inputC.jump, self)

func _input(event):
	if event is InputEventMouseMotion:
		pivotY.rotate_y(deg_to_rad(-event.relative.x * sens))
		pivotP.rotate_x(deg_to_rad(-event.relative.y * sens))
		pivotP.rotation.x = clamp(pivotP.rotation.x, deg_to_rad(-45), deg_to_rad(45))
	inputC.input_update(event)
