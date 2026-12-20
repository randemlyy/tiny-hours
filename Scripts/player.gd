extends RigidBody3D

@export_category("Components")
@export var inputC:InputComponent
@export var movementC:MovementComponent

func _ready():
	inputC.start()
	movementC.start()

func _process(delta):
	inputC.update(delta)
	movementC.update(delta)

func _physics_process(delta):
	movementC.physics_update(delta, inputC.moveDir, inputC.jump, self)