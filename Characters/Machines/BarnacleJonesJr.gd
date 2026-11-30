extends CharacterBody2D

class_name BarnacleJonesJr

@export var startTheOtherWay = 0;
@export var MaxHP = 10;
var HP;

#Set health to maximum when created.
func _init():
	HP = MaxHP;
	if (startTheOtherWay):
		$AnimatedSprite2D.flip_h = true;

func _physics_process(delta: float) -> void:
	patrol();
	move_and_slide();
	
func patrol():
	if (abs(velocity.x) > 250):
		velocity.x *= 0.95;
	if (abs(velocity.x) < 200):
		if (startTheOtherWay):
			velocity.x -= 10;
		else:
			velocity.x += 10;
	if is_on_wall():
		velocity.x *= -1;

#When no target is detected, the enemy will "patrol" by moving back and forth.
#When the enemy hits a wall, it will turn around.
