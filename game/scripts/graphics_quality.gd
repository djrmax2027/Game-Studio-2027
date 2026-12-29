extends Node
## Platform-aware visual quality profiles for O Ultimo Acampamento.
## Desktop uses Forward+, mobile uses Mobile, and browser builds use Compatibility.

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


func apply_environment(environment: Environment) -> void:
	if environment == null:
		return

	match active_profile:
		Profile.DESKTOP:
			# Cinematic effects reserved for desktop Forward+ builds.
			environment.glow_enabled = true
			environment.glow_intensity = 0.28
			environment.ssao_enabled = true
			environment.ssao_intensity = 1.1
			environment.ssil_enabled = true
			environment.volumetric_fog_enabled = true
			environment.volumetric_fog_density = 0.008
			environment.volumetric_fog_albedo = Color(0.43, 0.49, 0.42, 1.0)
		Profile.MOBILE:
			# Preserve readable lighting while avoiding expensive screen-space effects.
			environment.glow_enabled = false
			environment.ssao_enabled = false
			environment.ssil_enabled = false
			environment.volumetric_fog_enabled = false
		Profile.WEB:
			# Compatibility renderer is used for browser testing.
			environment.glow_enabled = false
			environment.ssao_enabled = false
			environment.ssil_enabled = false
			environment.volumetric_fog_enabled = false
