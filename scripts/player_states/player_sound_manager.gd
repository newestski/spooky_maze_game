class_name PlayerSoundManager
extends Node3D

@onready var jump_sound: AudioStreamPlayer3D = $JumpSound
@onready var step_sound: AudioStreamPlayer3D = $StepSound
@onready var wind_sound: AudioStreamPlayer3D = $WindSound
@onready var wall_run_sound: AudioStreamPlayer3D = $WallRunSound
@onready var shoot_sound: AudioStreamPlayer3D = $ShootSound


const STEPS_FREQ: float = 2.0
var step_t: float = 0


@rpc("call_local")
func shoot_sfx():
	shoot_sound.play()


@rpc("call_local")
func jump_sfx():
	jump_sound.play(0)


@rpc("call_local")
func animate_foot_step_sfx(t):
	step_t += t
	if step_t >= STEPS_FREQ:
		step_sound.pitch_scale = randf_range(0.9, 1.1)
		step_sound.play()
		step_t = 0
