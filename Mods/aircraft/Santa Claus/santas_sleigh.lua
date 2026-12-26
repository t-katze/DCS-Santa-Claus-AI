local function either_side(x, y, z)
	return { x, y, -z }, { x, y, z }
end

local function smooth(mach, from, to)
	local t = math.max(0, math.min(1, (mach - from) / (to - from)))
	return t * t * (3 - 2 * t)
end

local lift_and_drag, thrust = {}, {}
for step = 0, 26 do
	local mach = step / 10
	lift_and_drag[step + 1] = {
		mach,
		0.024 + 0.025 * smooth(mach, 0.85, 1.10) - 0.009 * smooth(mach, 1.3, 2.6),
		0.075 + 0.011 * smooth(mach, 0.60, 1.05) - 0.053 * smooth(mach, 1.1, 2.1),
		0.095 + 0.145 * smooth(mach, 0.90, 1.25),
		0.120 + 0.100 * smooth(mach, 1.00, 1.50) + 4.4 * smooth(mach, 1.7, 2.5),
		math.min(3.5, 0.5 + 5 * mach) - 2.8 * smooth(mach, 1.05, 1.90),
		25 - 16 * smooth(mach, 1.00, 2.10),
		1.50 - 0.38 * smooth(mach, 0.65, 0.95) - 0.70 * smooth(mach, 1.1, 2.2),
	}
	thrust[step + 1] = {
		mach,
		82000 + 18000 * (smooth(mach, 0.5, 1.1) - smooth(mach, 1.4, 2.2)),
		140000 + 62000 * mach,
	}
end

local ground_and_transport = { aircraft_task(GroundAttack), aircraft_task(RunwayAttack), aircraft_task(Transport) }

local function flash(connector, argument, color, seconds, phase)
	return { typename = "Omni", connector = connector, argument = argument, color = color, range = 40, movable = true,
		controller = "Strobe", period = 1.2, flash_time = seconds, phase_shift = phase }
end
local function glow(connector, argument, color, range)
	return { typename = "Omni", connector = connector, argument = argument, color = color, range = range, movable = true,
		power_up_t = 0.2, cool_down_t = 0.25 }
end
local function headlight(up, strength, range, outer, inner)
	return { typename = "Spot", connector = "LANDING_LIGHT", argument = 208, dir_correction = { elevation = math.rad(up) },
		color = { 1.0, 0.93, 0.80, strength }, range = range, angle_max = math.rad(outer), angle_min = math.rad(inner),
		power_up_t = 0.6, cool_down_t = 0.4, movable = true }
end
local function lamps(...)
	return { typename = "collection", lights = { ... } }
end
local RED, WHITE = { 1.0, 0.03, 0.02, 0.38 }, { 1.0, 0.97, 0.92, 0.30 }

local sleigh_left, sleigh_right = either_side(-0.300, 0.000, 0.500)
local presents_left, presents_right = either_side(-0.900, 0.400, 0.300)
local rear_left, rear_right = either_side(-1.500, -0.200, 0.300)
local rail_left, rail_right = either_side(-1.500, -0.480, 0.300)

add_aircraft({
	Name = "santas_sleigh",
	DisplayName = _("Santa Claus"),
	Picture = current_mod_path .. "/ImagesGUI/sleigyh.png",
	Rate = 40,
	mapclasskey = "P0091000027",
	attribute = { wsType_Air, wsType_Airplane, wsType_Intruder, WSTYPE_PLACEHOLDER, "Bombers", "Refuelable" },
	Categories = {},

	Shape = "santas_sleigh",
	shape_table_data = {
		{ file = "santas_sleigh", username = "santas_sleigh", index = WSTYPE_PLACEHOLDER, life = 20, vis = 3,
			desrt = "santas_sleigh-oblomok", fire = { 300, 2 } },
		{ file = "santas_sleigh-oblomok", name = "santas_sleigh-oblomok", fire = { 240, 2 } },
	},
	net_animation = { 11, 12, 15, 16, 17 },
	encyclopediaAnimation = { args = { [0] = 1 } },

	length = 16.17,
	height = 2.21,
	wing_span = 13.05,
	wing_area = 33.1,
	wing_tip_pos = { -1.800, -0.850, 0.735 },
	M_empty = 9300,
	M_nominal = 14400,
	M_max = 22600,
	M_fuel_max = 4530,
	RCS = 2,
	IR_emission_coeff = 0.6,
	IR_emission_coeff_ab = 1,

	CAS_min = 50,
	V_opt = 170,
	V_take_off = 65,
	V_land = 100,
	V_max_sea_level = 400,
	V_max_h = 590,
	Mach_max = 2,
	Vy_max = 60,
	H_max = 18000,
	range = 21000,
	average_fuel_consumption = 0.17,
	AOA_take_off = math.rad(9),
	bank_angle_max = 60,
	Ny_min = -3,
	Ny_max = 9,
	Ny_max_e = 8,
	flaps_maneuver = 0.5,
	has_speedbrake = true,
	brakeshute_name = 0,

	engines_count = 1,
	has_afteburner = false,
	thrust_sum_max = 6800,
	thrust_sum_ab = 9500,
	engines_nozzles = {
		{ pos = { -1.550, -0.280, 0.0 }, elevation = 0, diameter = 0.4, exhaust_length_ab = 3, exhaust_length_ab_K = 0.5, smokiness_level = 0.1 },
	},

	nose_gear_pos = { 4.116, -0.900, 0.000 },
	nose_gear_wheel_diameter = 0.30,
	nose_gear_amortizer_direct_stroke = 0.03,
	nose_gear_amortizer_reversal_stroke = -0.04,
	nose_gear_amortizer_normal_weight_stroke = 0,
	main_gear_pos = { -1.100, -0.873, -0.735 },
	main_gear_wheel_diameter = 0.30,
	main_gear_amortizer_direct_stroke = 0,
	main_gear_amortizer_reversal_stroke = 0,
	main_gear_amortizer_normal_weight_stroke = 0,
	tand_gear_max = math.tan(math.rad(30)),

	LandRWCategories = { { Name = "AircraftCarrier" } },
	TakeOffRWCategories = {
		{ Name = "AircraftCarrier" },
		{ Name = "AircraftCarrier With Catapult" },
		{ Name = "AircraftCarrier With Tramplin" },
	},

	is_tanker = false,
	tanker_type = 1,
	air_refuel_receptacle_pos = { 0.004, 0.552, 0.000 },

	crew_size = 1,
	crew_members = {
		{ pos = { 0.050, 0.500, 0.000 }, ejection_seat_name = 9, drop_canopy_name = 0 },
	},

	fires_pos = {
		{ 0.300, 0.000, 0.000 },
		sleigh_right, sleigh_left,
		presents_right, presents_left,
		{ 3.100, 0.000, -0.540 },
		{ 5.650, 0.000, 0.540 },
		rear_right, rear_left,
		{ 8.200, 0.000, -0.540 },
		{ 13.300, 0.000, 0.000 },
	},

	Damage = {
		[0] = { critical_damage = 3 },
		[1] = { critical_damage = 8 },
		[2] = { critical_damage = 8 },
		[82] = { critical_damage = 10 },
		[3] = { critical_damage = 2 },
		[9] = { critical_damage = 10 },
		[10] = { critical_damage = 10 },
		[55] = { critical_damage = 10 },
		[83] = { critical_damage = 3 },
		[84] = { critical_damage = 3 },
		[85] = { critical_damage = 3 },
	},
	DamageParts = {},
	Failures = {},

	radar_can_see_ground = true,
	detection_range_max = 120,
	CanopyGeometry = { azimuth = { -145, 145 }, elevation = { -50, 90 } },
	Sensors = { RADAR = "AN/APG-63", RWR = "Abstract RWR" },
	Countermeasures = { ECM = "AN/ALQ-135" },

	passivCounterm = {
		CMDS_Edit = true,
		SingleChargeTotal = 1980,
		chaff = { default = 990, increment = 30, chargeSz = 1, maxCharges = 990 },
		flare = { default = 990, increment = 30, chargeSz = 1, maxCharges = 990 },
	},
	chaff_flare_dispenser = {
		{ dir = { 0, -1, 0 }, pos = rail_left },
		{ dir = { 0, -1, 0 }, pos = rail_right },
	},

	Guns = {},
	Pylons = {
		pylon(1, 0, -0.760, 0.720, -0.470, { use_full_connector_position = false, connector = "Pylon1" },
			{ { CLSID = "present_bomb_2", attach_point_position = { 0, 0, 0 }, azimuth_initial = 20 } }),
		pylon(2, 0, -0.760, 0.720, 0.470, { use_full_connector_position = false, connector = "Pylon2" },
			{ { CLSID = "present_bomb_1", attach_point_position = { 0, 0, 0 }, azimuth_initial = -25 } }),
	},
	Tasks = ground_and_transport,
	DefaultTask = ground_and_transport[1],

	SFM_Data = {
		aerodynamics = {
			Cy0 = 0,
			Mzalfa = 4.4, Mzalfadt = 0.8, kjx = 2.8, kjz = 0.00125, Czbe = -0.014,
			cx_gear = 0.08, cx_flap = 0.05, cy_flap = 0.4, cx_brk = 0.07,
			table_data = lift_and_drag,
		},
		engine = {
			typeng = 1,

			Nominal_RPM = 160,
			Nmg = 40,
			MinRUD = 0, MaxRUD = 1, MaksRUD = 0.85, ForsRUD = 0.91,
			hMaxEng = 19.5,
			dcx_eng = 0.012,
			cemax = 1.25, cefor = 2.5,
			dpdh_m = 2000, dpdh_f = 4200,
			table_data = thrust,
		},
	},

	lights_data = {
		typename = "collection",
		lights = {
			[WOLALIGHT_STROBES] = lamps(
				flash("TOP_BEACON", 83, RED, 0.16, 0),
				flash("BOTTOM_BEACON", 84, RED, 0.16, 0.5),
				flash("STROBE_L", 193, WHITE, 0.07, 0.25),
				flash("STROBE_R", nil, WHITE, 0.07, 0.25)),
			[WOLALIGHT_SPOTS] = lamps(headlight(4, 0.27, 2400, 14, 8)),
			[WOLALIGHT_TAXI_LIGHTS] = lamps(headlight(9, 0.12, 700, 24, 14)),
			[WOLALIGHT_NAVLIGHTS] = lamps(
				glow("BANO_1", 190, { 1.0, 0.05, 0.03, 0.12 }, 22),
				glow("BANO_2", 191, { 0.02, 0.90, 0.32, 0.12 }, 22),
				glow("BANO_0", 192, { 1.0, 0.97, 0.90, 0.11 }, 20)),
			[WOLALIGHT_FORMATION_LIGHTS] = lamps(
				glow("NOSE_LIGHT", 200, { 1.0, 0.06, 0.04, 0.05 }, 5)),
		},
	},
})
