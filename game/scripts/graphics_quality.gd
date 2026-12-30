extends Node
## Platform-aware quality profiles for O Ultimo Acampamento.

enum Profile {
	WEB,
	MOBILE,
	DESKTOP
}

var active_profile: Profile = Profile.WEB

func _ready() -> void:
	active_profile = _detect_profile()
	print("Graphics profile: ", get_profile_name())


func _detect_profile() -> Profile:
	if OS.has_feature("web"):
		return Profile.WEB
	if OS.has_feature("mobile") or OS.get_name() in ["iOS", "Android"]:
		return Profile.MOBILE
	return Profile.DESKTOP


func get_profile_name() -> String:
	match active_profile:
		Profile.DESKTOP:
			return "PC / HIGH FIDELITY"
		Profile.MOBILE:
			return "MOBILE / OPTIMIZED"
		_:
			return "WEB / COMPATIBILITY"


func is_lightweight_profile() -> bool:
	return active_profile != Profile.DESKTOP


func allow_realtime_shadows() -> bool:
	# Dynamic shadows from the moon and flashlight are expensive in WebGL/mobile.
	return active_profile == Profile.DESKTOP


func forest_instance_count(desktop_count: int, web_count: int, mobile_count: int) -> int:
	match active_profile:
		Profile.DESKTOP:
			return desktop_count
		Profile.MOBILE:
			return mobile_count
		_:
			return web_count


func apply_environment(environment: Environment) -> void:
	if environment == null:
		return

	match active_profile:
		Profile.DESKTOP:
			environment.glow_enabled = true
			environment.glow_intensity = 0.28
			environment.ssao_enabled = true
			environment.ssao_intensity = 1.1
			environment.ssil_enabled = true
			environment.volumetric_fog_enabled = true
			environment.volumetric_fog_density = 0.008
			environment.volumetric_fog_albedo = Color(0.43, 0.49, 0.42, 1.0)
		Profile.MOBILE:
			environment.glow_enabled = false
			environment.ssao_enabled = false
			environment.ssil_enabled = false
			environment.volumetric_fog_enabled = false
			environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		Profile.WEB:
			environment.glow_enabled = false
			environment.ssao_enabled = false
			environment.ssil_enabled = false
			environment.volumetric_fog_enabled = false
			environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
