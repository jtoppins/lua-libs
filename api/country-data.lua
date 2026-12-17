-- SPDX-License-Identifier: LGPL-3.0

--- Country data - game-generated country reference tables from the DCS
--- mission environment. These tables are rebuilt by the game whenever it
--- is updated, so they are a database snapshot rather than a stable API:
--- the structure is preserved here for reference while the bulk unit
--- lists are truncated to a single representative entry per list.
---
--- Loaded through `require("country-data")`; `api/dcs-world-api.lua`
--- attaches the tables to the `country` namespace.
local M = {}

--- Country id to country name lookup, keyed by numeric country id.
M.names = {
	[0] = "RUSSIA",
	[1] = "UKRAINE",
	[2] = "USA",
	[3] = "TURKEY",
	[4] = "UK",
	[5] = "FRANCE",
	[6] = "GERMANY",
	[7] = "AGGRESSORS",
	[8] = "CANADA",
	[9] = "SPAIN",
	[10] = "THE_NETHERLANDS",
	[11] = "BELGIUM",
	[12] = "NORWAY",
	[13] = "DENMARK",
	[15] = "ISRAEL",
	[16] = "GEORGIA",
	[17] = "INSURGENTS",
	[18] = "ABKHAZIA",
	[19] = "SOUTH_OSETIA",
	[20] = "ITALY",
	[21] = "AUSTRALIA",
	[22] = "SWITZERLAND",
	[23] = "AUSTRIA",
	[24] = "BELARUS",
	[25] = "BULGARIA",
	[26] = "CHEZH_REPUBLIC",
	[27] = "CHINA",
	[28] = "CROATIA",
	[29] = "EGYPT",
	[30] = "FINLAND",
	[31] = "GREECE",
	[32] = "HUNGARY",
	[33] = "INDIA",
	[34] = "IRAN",
	[35] = "IRAQ",
	[36] = "JAPAN",
	[37] = "KAZAKHSTAN",
	[38] = "NORTH_KOREA",
	[39] = "PAKISTAN",
	[40] = "POLAND",
	[41] = "ROMANIA",
	[42] = "SAUDI_ARABIA",
	[43] = "SERBIA",
	[44] = "SLOVAKIA",
	[45] = "SOUTH_KOREA",
	[46] = "SWEDEN",
	[47] = "SYRIA",
	[48] = "YEMEN",
	[49] = "VIETNAM",
	[50] = "VENEZUELA",
	[51] = "TUNISIA",
	[52] = "THAILAND",
	[53] = "SUDAN",
	[54] = "PHILIPPINES",
	[55] = "MOROCCO",
	[56] = "MEXICO",
	[57] = "MALAYSIA",
	[58] = "LIBYA",
	[59] = "JORDAN",
	[60] = "INDONESIA",
	[61] = "HONDURAS",
	[62] = "ETHIOPIA",
	[63] = "CHILE",
	[64] = "BRAZIL",
	[65] = "BAHRAIN",
	[66] = "THIRDREICH",
	[67] = "YUGOSLAVIA",
	[68] = "USSR",
	[69] = "ITALIAN_SOCIAL_REPUBLIC",
	[70] = "ALGERIA",
	[71] = "KUWAIT",
	[72] = "QATAR",
	[73] = "OMAN",
	[74] = "UNITED_ARAB_EMIRATES",
	[75] = "SOUTH_AFRICA",
	[76] = "CUBA",
	[77] = "PORTUGAL",
	[78] = "GDR",
	[79] = "LEBANON",
	[80] = "CJTF_BLUE",
	[81] = "CJTF_RED",
	[82] = "UN_PEACEKEEPERS",
	[83] = "ARGENTINA",
	[84] = "CYPRUS",
	[85] = "SLOVENIA",
	[86] = "BOLIVIA",
	[87] = "GHANA",
	[88] = "NIGERIA",
	[89] = "PERU",
	[90] = "ECUADOR",
	[91] = "AFGHANISTAN",
	[92] = "NEW ZEALAND",
}

--- Country reference records keyed by country name. Each record keeps
--- its full key set; leaf lists hold one sample entry only.
M.by_country = {
	ABKHAZIA = {
		Awards = {
			{
				countryID = 18,
				name = "Medal for Bravery",
				nativeName = "Medal for Bravery",
				picture = "Abkhazia/awards/ABH-01-Bravery.png",
				threshold = 400,
			},
		},
		InternationalName = "Abkhazia",
		Name = "Abkhazia",
		OldID = "Abkhazia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ABH",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Mi-24V",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "Su-25",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 18,
		award_by_name = {
			["Hero of Abkhazia"] = {
				countryID = 18,
				name = "Hero of Abkhazia",
				nativeName = "Hero of Abkhazia",
				picture = "Abkhazia/awards/ABH-04-Hero.png",
				threshold = 3000,
			},
			["Medal for Bravery"] = {
				countryID = 18,
				name = "Medal for Bravery",
				nativeName = "Medal for Bravery",
				picture = "Abkhazia/awards/ABH-01-Bravery.png",
				threshold = 400,
			},
			["Orden Glory III"] = {
				countryID = 18,
				name = "Orden Glory III",
				nativeName = "Orden \"Akhdz Apsha\"",
				picture = "Abkhazia/awards/ABH-03-Glory-III.png",
				threshold = 2600,
			},
			["Orden Leon"] = {
				countryID = 18,
				name = "Orden Leon",
				nativeName = "Orden \"Leon\"",
				picture = "Abkhazia/awards/ABH-02-Leon.png",
				threshold = 1800,
			},
		},
		flag = "FUI/Common/Flags/Abkhazia.png",
		flag_small = "MissionEditor/data/images/flags/Abkhazia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Abkhazia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	AFGHANISTAN = {
		Awards = {},
		InternationalName = "Afghanistan",
		Name = "Afghanistan",
		OldID = "Afghanistan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "AFG",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 91,
		award_by_name = {},
		flag = "FUI/Common/Flags/Afghanistan.png",
		flag_small = "MissionEditor/data/images/flags/Afghanistan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Afghanistan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	AGGRESSORS = {
		Awards = {
			{
				countryID = 7,
				name = "Air Medal",
				nativeName = "Air Medal",
				picture = "USAF Aggressors/awards/US-01-AirMedal.png",
				threshold = 200,
			},
		},
		InternationalName = "USAF Aggressors",
		Name = "USAF Aggressors",
		OldID = "USAF Aggressors",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "AUSAF",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 7,
		award_by_name = {
			["Air Force Cross"] = {
				countryID = 7,
				name = "Air Force Cross",
				nativeName = "Air Force Cross",
				picture = "USAF Aggressors/awards/US-07-AirForceCross.png",
				threshold = 2600,
			},
			["Air Medal"] = {
				countryID = 7,
				name = "Air Medal",
				nativeName = "Air Medal",
				picture = "USAF Aggressors/awards/US-01-AirMedal.png",
				threshold = 200,
			},
			["Airmans Medal"] = {
				countryID = 7,
				name = "Airmans Medal",
				nativeName = "Airmans Medal",
				picture = "USAF Aggressors/awards/US-04-AirmansMedal.png",
				threshold = 1400,
			},
			["Bronze Star"] = {
				countryID = 7,
				name = "Bronze Star",
				nativeName = "Bronze Star",
				picture = "USAF Aggressors/awards/US-03-BronzeStar.png",
				threshold = 1000,
			},
			["Distinguished Flying Cross"] = {
				countryID = 7,
				name = "Distinguished Flying Cross",
				nativeName = "Distinguished Flying Cross",
				picture = "USAF Aggressors/awards/US-05-DistinguishedFlyingCross.png",
				threshold = 1800,
			},
			["Medal of Honor"] = {
				countryID = 7,
				name = "Medal of Honor",
				nativeName = "Medal of Honor",
				picture = "USAF Aggressors/awards/US-08-AirForceMedalOfHonour.png",
				threshold = 3000,
			},
			["Purple Heart"] = {
				countryID = 7,
				name = "Purple Heart",
				nativeName = "Purple Heart",
				picture = "USAF Aggressors/awards/US-02-PurpleHeart.png",
				threshold = 600,
			},
			["Silver Star"] = {
				countryID = 7,
				name = "Silver Star",
				nativeName = "Silver Star",
				picture = "USAF Aggressors/awards/US-06-SilverStar.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/USAF Aggressors.png",
		flag_small = "MissionEditor/data/images/flags/USAF Aggressors.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USAF Aggressors/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ALGERIA = {
		Awards = {
			{
				countryID = 70,
				name = "Medal of Military Merit",
				nativeName = "Medal of Military Merit",
				picture = "Algeria/awards/Medal of Military Merit.png",
				threshold = 200,
			},
		},
		InternationalName = "Algeria",
		Name = "Algeria",
		OldID = "Algeria",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "DZA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 70,
		award_by_name = {
			["Combat Wounded Medal"] = {
				countryID = 70,
				name = "Combat Wounded Medal",
				nativeName = "Combat Wounded Medal",
				picture = "Algeria/awards/Combat Wounded Medal.png",
				threshold = 1800,
			},
			["Medal of Military Merit"] = {
				countryID = 70,
				name = "Medal of Military Merit",
				nativeName = "Medal of Military Merit",
				picture = "Algeria/awards/Medal of Military Merit.png",
				threshold = 200,
			},
			["Medal of Veterans of the Revolution"] = {
				countryID = 70,
				name = "Medal of Veterans of the Revolution",
				nativeName = "Medal of Veterans of the Revolution",
				picture = "Algeria/awards/Medal of Veterans of the Revolution.png",
				threshold = 2600,
			},
			["Medal of the National Liberation Army"] = {
				countryID = 70,
				name = "Medal of the National Liberation Army",
				nativeName = "Medal of the National Liberation Army",
				picture = "Algeria/awards/Medal of the National Liberation Army.png",
				threshold = 2200,
			},
			["Medal of the National Peoples Army"] = {
				countryID = 70,
				name = "Medal of the National Peoples Army",
				nativeName = "Medal of the National Peoples Army",
				picture = "Algeria/awards/Medal of the National Peoples Army.png",
				threshold = 600,
			},
			["Medal of the National Peoples Army  II"] = {
				countryID = 70,
				name = "Medal of the National Peoples Army  II",
				nativeName = "Medal of the National Peoples Army II",
				picture = "Algeria/awards/Medal of the National Peoples Army II.png",
				threshold = 1000,
			},
			["Medal of the Resistance"] = {
				countryID = 70,
				name = "Medal of the Resistance",
				nativeName = "Medal of the Resistance",
				picture = "Algeria/awards/Medal of the Resistance.png",
				threshold = 1400,
			},
		},
		flag = "FUI/Common/Flags/Algeria.png",
		flag_small = "MissionEditor/data/images/flags/Algeria.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 240,
			},
			Commandant = {
				name = "Commandant",
				nativeName = "Commandant",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 60,
			},
			Lieutenant = {
				name = "Lieutenant",
				nativeName = "Lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 120,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Algeria/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ARGENTINA = {
		Awards = {
			{
				countryID = 83,
				name = "Combatientes",
				nativeName = "Combatientes",
				picture = "Argentina/awards/Combatientes.png",
				threshold = 200,
			},
		},
		InternationalName = "Argentina",
		Name = "Argentina",
		OldID = "Argentina",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Teniente",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ARG",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 83,
		award_by_name = {
			["Al Valor en Combate"] = {
				countryID = 83,
				name = "Al Valor en Combate",
				nativeName = "Al Valor en Combate",
				picture = "Argentina/awards/Al Valor en Combate.png",
				threshold = 800,
			},
			["Armada Heroismo en combate"] = {
				countryID = 83,
				name = "Armada Heroismo en combate",
				nativeName = "Armada Heroismo en combate",
				picture = "Argentina/awards/Armada Heroismo en combate.png",
				threshold = 2200,
			},
			["Armada Operaciones en Combate"] = {
				countryID = 83,
				name = "Armada Operaciones en Combate",
				nativeName = "Armada Operaciones en Combate",
				picture = "Argentina/awards/Armada Operaciones en Combate.png",
				threshold = 600,
			},
			["Armada al Esfuerzo"] = {
				countryID = 83,
				name = "Armada al Esfuerzo",
				nativeName = "Armada al Esfuerzo",
				picture = "Argentina/awards/Armada al Esfuerzo.png",
				threshold = 1400,
			},
			["Armada al Valor"] = {
				countryID = 83,
				name = "Armada al Valor",
				nativeName = "Armada al Valor",
				picture = "Argentina/awards/Armada al Valor.png",
				threshold = 1800,
			},
			Combatientes = {
				countryID = 83,
				name = "Combatientes",
				nativeName = "Combatientes",
				picture = "Argentina/awards/Combatientes.png",
				threshold = 200,
			},
			["Gran Cruz Libertador San Martin"] = {
				countryID = 83,
				name = "Gran Cruz Libertador San Martin",
				nativeName = "Gran Cruz Libertador San Martin",
				picture = "Argentina/awards/Gran Cruz Libertador San Martin.png",
				threshold = 3000,
			},
			["Heroismo en Combate"] = {
				countryID = 83,
				name = "Heroismo en Combate",
				nativeName = "Heroismo en Combate",
				picture = "Argentina/awards/Heroismo en Combate.png",
				threshold = 1000,
			},
			["Orden de Mayo"] = {
				countryID = 83,
				name = "Orden de Mayo",
				nativeName = "Orden de Mayo",
				picture = "Argentina/awards/Orden de Mayo.png",
				threshold = 2600,
			},
		},
		flag = "FUI/Common/Flags/Argentina.png",
		flag_small = "MissionEditor/data/images/flags/Argentina.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Comondoro",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Teniente Primero",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Vicecomodoro",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Teniente",
				pictureRect = {
					0,
				},
				stripes = "Argentina/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	AUSTRALIA = {
		Awards = {
			{
				countryID = 21,
				name = "Distinguished Service Cross",
				nativeName = "Distinguished Service Cross",
				picture = "Australia/awards/AUS05_Distinguished_Service_Cross.png",
				threshold = 800,
			},
		},
		InternationalName = "Australia",
		Name = "Australia",
		OldID = "Australia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "AUS",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 21,
		award_by_name = {
			["Cross of Valour"] = {
				countryID = 21,
				name = "Cross of Valour",
				nativeName = "Cross of Valour",
				picture = "Australia/awards/AUS02_Cross_of_Valour.png",
				threshold = 2600,
			},
			["Distinguished Service Cross"] = {
				countryID = 21,
				name = "Distinguished Service Cross",
				nativeName = "Distinguished Service Cross",
				picture = "Australia/awards/AUS05_Distinguished_Service_Cross.png",
				threshold = 800,
			},
			["Star of Courage"] = {
				countryID = 21,
				name = "Star of Courage",
				nativeName = "Star of Courage",
				picture = "Australia/awards/AUS04_Star_of_Courage.png",
				threshold = 1600,
			},
			["Star of Gallantry"] = {
				countryID = 21,
				name = "Star of Gallantry",
				nativeName = "Star of Gallantry",
				picture = "Australia/awards/AUS03_The_Star_of_Gallantry.png",
				threshold = 2200,
			},
			["Victoria Cross"] = {
				countryID = 21,
				name = "Victoria Cross",
				nativeName = "Victoria Cross",
				picture = "Australia/awards/AUS01_Victoria_Cross.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/Australia.png",
		flag_small = "MissionEditor/data/images/flags/Australia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Flight Lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Group Captain",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Flying Officer",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Wing Commander",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Squadron Leader",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Australia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	AUSTRIA = {
		Awards = {},
		InternationalName = "Austria",
		Name = "Austria",
		OldID = "Austria",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "AUT",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 23,
		award_by_name = {},
		flag = "FUI/Common/Flags/Austria.png",
		flag_small = "MissionEditor/data/images/flags/Austria.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Austria/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BAHRAIN = {
		Awards = {},
		InternationalName = "Bahrain",
		Name = "Bahrain",
		OldID = "Bahrain",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BHR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 65,
		award_by_name = {},
		flag = "FUI/Common/Flags/Bahrain.png",
		flag_small = "MissionEditor/data/images/flags/Bahrain.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bahrain/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BELARUS = {
		Awards = {},
		InternationalName = "Belarus",
		Name = "Belarus",
		OldID = "Belarus",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BLR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 24,
		award_by_name = {},
		flag = "FUI/Common/Flags/Belarus.png",
		flag_small = "MissionEditor/data/images/flags/Belarus.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belarus/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BELGIUM = {
		Awards = {
			{
				countryID = 11,
				name = "Medaille van militaire verdienste ",
				nativeName = "Medaille van militaire verdienste ",
				picture = "Belgium/awards/BEL-01-Officer_of_the_Order_of_Leopold-1.png",
				threshold = 200,
			},
		},
		InternationalName = "Belgium",
		Name = "Belgium",
		OldID = "Belgium",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BEL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 11,
		award_by_name = {
			["Erekruis voor militaire dienst in het buitenland "] = {
				countryID = 11,
				name = "Erekruis voor militaire dienst in het buitenland ",
				nativeName = "Erekruis voor militaire dienst in het buitenland ",
				picture = "Belgium/awards/BEL-02-Officer_of_the_Order_of_the_Crown.png",
				threshold = 600,
			},
			["Medaille van militaire verdienste "] = {
				countryID = 11,
				name = "Medaille van militaire verdienste ",
				nativeName = "Medaille van militaire verdienste ",
				picture = "Belgium/awards/BEL-01-Officer_of_the_Order_of_Leopold-1.png",
				threshold = 200,
			},
			["Militair Kruis 1ste Klas"] = {
				countryID = 11,
				name = "Militair Kruis 1ste Klas",
				nativeName = "Militair Kruis 1ste Klas",
				picture = "Belgium/awards/BEL-04-Knight_of_the_Order_of_Leopold.png",
				threshold = 1400,
			},
			["Militair Kruis 2de Klas"] = {
				countryID = 11,
				name = "Militair Kruis 2de Klas",
				nativeName = "Militair Kruis 2de Klas",
				picture = "Belgium/awards/BEL-03-Officer_of_the_Order_of_Leopold-2.png",
				threshold = 1000,
			},
			["Officier in de Kroonorde"] = {
				countryID = 11,
				name = "Officier in de Kroonorde",
				nativeName = "Officier in de Kroonorde",
				picture = "Belgium/awards/BEL-07-Military_Cross_for_Foreign_Service.png",
				threshold = 2600,
			},
			["Officier in de Leopoldsorde"] = {
				countryID = 11,
				name = "Officier in de Leopoldsorde",
				nativeName = "Officier in de Leopoldsorde",
				picture = "Belgium/awards/BEL-08-Medal_for_Military_Merit.png",
				threshold = 3000,
			},
			["Officier in de Orde van Leopold II"] = {
				countryID = 11,
				name = "Officier in de Orde van Leopold II",
				nativeName = "Officier in de Orde van Leopold II",
				picture = "Belgium/awards/BEL-06-Military_Cross_2nd_Class.png",
				threshold = 2200,
			},
			["Ridder in de Leopoldsorde"] = {
				countryID = 11,
				name = "Ridder in de Leopoldsorde",
				nativeName = "Ridder in de Leopoldsorde",
				picture = "Belgium/awards/BEL-05-Military_Cross_1st_Class.png",
				threshold = 1800,
			},
		},
		flag = "FUI/Common/Flags/Belgium.png",
		flag_small = "MissionEditor/data/images/flags/Belgium.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Belgium/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BOLIVIA = {
		Awards = {
			{
				countryID = 86,
				name = "Navegante",
				nativeName = "Navegante",
				picture = "Bolivia/awards/BOL-00-Navegante.png",
				threshold = 400,
			},
		},
		InternationalName = "Bolivia",
		Name = "Bolivia",
		OldID = "Bolivia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Sub-Teniente",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BOL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 86,
		award_by_name = {
			["Aviador Militar"] = {
				countryID = 86,
				name = "Aviador Militar",
				nativeName = "Aviador Militar",
				picture = "Bolivia/awards/BOL-01-Aviador.png",
				threshold = 800,
			},
			["Caballero de la Orden"] = {
				countryID = 86,
				name = "Caballero de la Orden",
				nativeName = "Caballero de la Orden",
				picture = "Bolivia/awards/BOL-08-Caballero.png",
				threshold = 4500,
			},
			["Comandante Aviador"] = {
				countryID = 86,
				name = "Comandante Aviador",
				nativeName = "Comandante Aviador",
				picture = "Bolivia/awards/BOL-03-Comandante_Aviador.png",
				threshold = 2500,
			},
			["Comandante Aviador Honoris Causa"] = {
				countryID = 86,
				name = "Comandante Aviador Honoris Causa",
				nativeName = "Comandante Aviador Honoris Causa",
				picture = "Bolivia/awards/BOL-13-Aviador_Honoris_Causa.png",
				threshold = 7000,
			},
			["Comendador de la Orden"] = {
				countryID = 86,
				name = "Comendador de la Orden",
				nativeName = "Comendador de la Orden",
				picture = "Bolivia/awards/BOL-10-Comendador.png",
				threshold = 5600,
			},
			["Constancia Militar I"] = {
				countryID = 86,
				name = "Constancia Militar I",
				nativeName = "Constancia Militar I",
				picture = "Bolivia/awards/BOL-05-Constancia_Militar_I.png",
				threshold = 3000,
			},
			["Constancia Militar II"] = {
				countryID = 86,
				name = "Constancia Militar II",
				nativeName = "Constancia Militar II",
				picture = "Bolivia/awards/BOL-06-Constancia_Militar_II.png",
				threshold = 3600,
			},
			["Constancia Militar III"] = {
				countryID = 86,
				name = "Constancia Militar III",
				nativeName = "Constancia Militar III",
				picture = "Bolivia/awards/BOL-07-Constancia_Militar_III.png",
				threshold = 4000,
			},
			["Gran Cruz de la Orden"] = {
				countryID = 86,
				name = "Gran Cruz de la Orden",
				nativeName = "Gran Cruz de la Orden",
				picture = "Bolivia/awards/BOL-12-Gran_Cruz.png",
				threshold = 6500,
			},
			["Gran Oficial de la Orden"] = {
				countryID = 86,
				name = "Gran Oficial de la Orden",
				nativeName = "Gran Oficial de la Orden",
				picture = "Bolivia/awards/BOL-11-Gran_Oficial.png",
				threshold = 6000,
			},
			Navegante = {
				countryID = 86,
				name = "Navegante",
				nativeName = "Navegante",
				picture = "Bolivia/awards/BOL-00-Navegante.png",
				threshold = 400,
			},
			["Oficial de la Orden"] = {
				countryID = 86,
				name = "Oficial de la Orden",
				nativeName = "Oficial de la Orden",
				picture = "Bolivia/awards/BOL-09-Oficial.png",
				threshold = 5000,
			},
			["Señor Aviador"] = {
				countryID = 86,
				name = "Señor Aviador",
				nativeName = "Señor Aviador",
				picture = "Bolivia/awards/BOL-02-Señor_Aviador.png",
				threshold = 1600,
			},
		},
		flag = "FUI/Common/Flags/Bolivia.png",
		flag_small = "MissionEditor/data/images/flags/Bolivia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Capitán",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Coronel",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Teniente",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Teniente Coronel",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Mayor",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Sub-Teniente",
				pictureRect = {
					0,
				},
				stripes = "Bolivia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BRAZIL = {
		Awards = {},
		InternationalName = "Brazil",
		Name = "Brazil",
		OldID = "Brazil",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BRA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 64,
		award_by_name = {},
		flag = "FUI/Common/Flags/Brazil.png",
		flag_small = "MissionEditor/data/images/flags/Brazil.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Brazil/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	BULGARIA = {
		Awards = {},
		InternationalName = "Bulgaria",
		Name = "Bulgaria",
		OldID = "Bulgaria",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BGR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 25,
		award_by_name = {},
		flag = "FUI/Common/Flags/Bulgaria.png",
		flag_small = "MissionEditor/data/images/flags/Bulgaria.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Bulgaria/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CANADA = {
		Awards = {
			{
				countryID = 8,
				name = "Medal of Bravery",
				nativeName = "Medal of Bravery",
				picture = "Canada/awards/CA_01_Medal_of_Bravery.png",
				threshold = 200,
			},
		},
		InternationalName = "Canada",
		Name = "Canada",
		OldID = "Canada",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CAN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 8,
		award_by_name = {
			["Cross of Valour"] = {
				countryID = 8,
				name = "Cross of Valour",
				nativeName = "Cross of Valour",
				picture = "Canada/awards/CA_08_Cross_of_Valour.png",
				threshold = 3000,
			},
			["Medal of Bravery"] = {
				countryID = 8,
				name = "Medal of Bravery",
				nativeName = "Medal of Bravery",
				picture = "Canada/awards/CA_01_Medal_of_Bravery.png",
				threshold = 200,
			},
			["Medal of Military Valour"] = {
				countryID = 8,
				name = "Medal of Military Valour",
				nativeName = "Medal of Military Valour",
				picture = "Canada/awards/CA_02_Medal_of_Military_Valour.png",
				threshold = 600,
			},
			["Meritorious Service Cross"] = {
				countryID = 8,
				name = "Meritorious Service Cross",
				nativeName = "Meritorious Service Cross",
				picture = "Canada/awards/CA_03_Meritorious_Service_Cross.png",
				threshold = 1000,
			},
			["Star of Courage"] = {
				countryID = 8,
				name = "Star of Courage",
				nativeName = "Star of Courage",
				picture = "Canada/awards/CA_04_Star_of_Courage.png",
				threshold = 1400,
			},
			["Star of Military Valour"] = {
				countryID = 8,
				name = "Star of Military Valour",
				nativeName = "Star of Military Valour",
				picture = "Canada/awards/CA_05_Star_of_Military_Valour.png",
				threshold = 1800,
			},
			["The Order of Canada"] = {
				countryID = 8,
				name = "The Order of Canada",
				nativeName = "The Order of Canada",
				picture = "Canada/awards/CA_07_The_Order_of_Canada.png",
				threshold = 2600,
			},
			["The Order of Military Merit"] = {
				countryID = 8,
				name = "The Order of Military Merit",
				nativeName = "The Order of Military Merit",
				picture = "Canada/awards/CA_06_The_Order_of_Military_Merit.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Canada.png",
		flag_small = "MissionEditor/data/images/flags/Canada.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Canada/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CHEZH_REPUBLIC = {
		Awards = {},
		InternationalName = "Czech Republic",
		Name = "Czech Republic",
		OldID = "Czech Republic",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CZE",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 26,
		award_by_name = {},
		flag = "FUI/Common/Flags/Czech Republic.png",
		flag_small = "MissionEditor/data/images/flags/Czech Republic.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Czech Republic/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CHILE = {
		Awards = {
			{
				countryID = 63,
				name = "Piloto Militar",
				nativeName = "Piloto Militar",
				picture = "Chile/awards/Piloto_Militar.png",
				threshold = 200,
			},
		},
		InternationalName = "Chile",
		Name = "Chile",
		OldID = "Chile",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Sub-Teniente",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CHL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 63,
		award_by_name = {
			["Cruz al Merito"] = {
				countryID = 63,
				name = "Cruz al Merito",
				nativeName = "Cruz al Merito",
				picture = "Chile/awards/Cruz_al_Merito.png",
				threshold = 1800,
			},
			["Medalla Gran Merito"] = {
				countryID = 63,
				name = "Medalla Gran Merito",
				nativeName = "Medalla Gran Merito",
				picture = "Chile/awards/Medalla_Gran_Merito.png",
				threshold = 1400,
			},
			["Medalla Institucional"] = {
				countryID = 63,
				name = "Medalla Institucional",
				nativeName = "Medalla Institucional",
				picture = "Chile/awards/Medalla_Institucional.png",
				threshold = 1000,
			},
			["Piloto Militar"] = {
				countryID = 63,
				name = "Piloto Militar",
				nativeName = "Piloto Militar",
				picture = "Chile/awards/Piloto_Militar.png",
				threshold = 200,
			},
			["Piloto de Guerra"] = {
				countryID = 63,
				name = "Piloto de Guerra",
				nativeName = "Piloto de Guerra",
				picture = "Chile/awards/Piloto_de_Guerra.png",
				threshold = 600,
			},
			["Servicios Distinguidos"] = {
				countryID = 63,
				name = "Servicios Distinguidos",
				nativeName = "Servicios Distinguidos",
				picture = "Chile/awards/SD.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Chile.png",
		flag_small = "MissionEditor/data/images/flags/Chile.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Capitan",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Coronel",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Teniente",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Cmdte. de Grupo",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Cmdte. de Escuadrilla",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Sub-Teniente",
				pictureRect = {
					0,
				},
				stripes = "Chile/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CHINA = {
		Awards = {
			{
				countryID = 27,
				name = "3rd-Class Merit",
				nativeName = "3rd-Class Merit",
				picture = "China/awards/3rd-Class-Merit.png",
				threshold = 200,
			},
		},
		InternationalName = "China",
		Name = "China",
		OldID = "China",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CHN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 27,
		award_by_name = {
			["1st-Class Merit"] = {
				countryID = 27,
				name = "1st-Class Merit",
				nativeName = "1st-Class Merit",
				picture = "China/awards/1st-Class-Merit.png",
				threshold = 3000,
			},
			["2nd-Class Merit"] = {
				countryID = 27,
				name = "2nd-Class Merit",
				nativeName = "2nd-Class Merit",
				picture = "China/awards/2nd-Class-Merit.png",
				threshold = 1400,
			},
			["3rd-Class Merit"] = {
				countryID = 27,
				name = "3rd-Class Merit",
				nativeName = "3rd-Class Merit",
				picture = "China/awards/3rd-Class-Merit.png",
				threshold = 200,
			},
		},
		flag = "FUI/Common/Flags/China.png",
		flag_small = "MissionEditor/data/images/flags/China.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "China/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CJTF_BLUE = {
		Awards = {},
		InternationalName = "CJTF Blue",
		Name = "Combined Joint Task Forces Blue",
		OldID = "CJTF Blue",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "BLUE",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 80,
		award_by_name = {},
		flag = "FUI/Common/Flags/CJTF Blue.png",
		flag_small = "MissionEditor/data/images/flags/CJTF Blue.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Blue/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CJTF_RED = {
		Awards = {},
		InternationalName = "CJTF Red",
		Name = "Combined Joint Task Forces Red",
		OldID = "CJTF Red",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "RED",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 81,
		award_by_name = {},
		flag = "FUI/Common/Flags/CJTF Red.png",
		flag_small = "MissionEditor/data/images/flags/CJTF Red.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "CJTF Red/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CROATIA = {
		Awards = {},
		InternationalName = "Croatia",
		Name = "Croatia",
		OldID = "Croatia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "HRV",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 28,
		award_by_name = {},
		flag = "FUI/Common/Flags/Croatia.png",
		flag_small = "MissionEditor/data/images/flags/Croatia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Croatia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CUBA = {
		Awards = {},
		InternationalName = "Cuba",
		Name = "Cuba",
		OldID = "Cuba",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CUB",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 76,
		award_by_name = {},
		flag = "FUI/Common/Flags/Cuba.png",
		flag_small = "MissionEditor/data/images/flags/Cuba.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cuba/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	CYPRUS = {
		Awards = {},
		InternationalName = "Cyprus",
		Name = "Cyprus",
		OldID = "Cyprus",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "CYP",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 84,
		award_by_name = {},
		flag = "FUI/Common/Flags/Cyprus.png",
		flag_small = "MissionEditor/data/images/flags/Cyprus.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Cyprus/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	DENMARK = {
		Awards = {
			{
				countryID = 13,
				name = "Medaljen for udmarket lufttjeneste",
				nativeName = "Medaljen for udmarket lufttjeneste",
				picture = "Denmark/awards/DEN-01-Distinguished_Flying_Medal.png",
				threshold = 200,
			},
		},
		InternationalName = "Denmark",
		Name = "Denmark",
		OldID = "Denmark",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "DEN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 13,
		award_by_name = {
			["Dannebrogordenen Kommandorkors af 1. grad"] = {
				countryID = 13,
				name = "Dannebrogordenen Kommandorkors af 1. grad",
				nativeName = "Dannebrogordenen Kommandorkors af 1. grad",
				picture = "Denmark/awards/DEN-07-Order_of_Danneburg_Commander_1st_Degree_Cross.png",
				threshold = 2600,
			},
			["Dannebrogordenen Ridderkors"] = {
				countryID = 13,
				name = "Dannebrogordenen Ridderkors",
				nativeName = "Dannebrogordenen Ridderkors",
				picture = "Denmark/awards/DEN-03-Order_of_Denneborg_Knight.png",
				threshold = 1000,
			},
			["Dannebrogordenen Ridderkors af 1. grad"] = {
				countryID = 13,
				name = "Dannebrogordenen Ridderkors af 1. grad",
				nativeName = "Dannebrogordenen Ridderkors af 1. grad",
				picture = "Denmark/awards/DEN-04-Order_of_Danneburg_Knight_1st_Degree.png",
				threshold = 1400,
			},
			["Dannebrogordenen Storkors"] = {
				countryID = 13,
				name = "Dannebrogordenen Storkors",
				nativeName = "Dannebrogordenen Storkors",
				picture = "Denmark/awards/DEN-02-Silver_Cross_of_the_Order_of_Dannebrog.png",
				threshold = 600,
			},
			["Forsvarets Medalje"] = {
				countryID = 13,
				name = "Forsvarets Medalje",
				nativeName = "Forsvarets Medalje",
				picture = "Denmark/awards/DEN-06-Medal_of_the_Defence.png",
				threshold = 2200,
			},
			["Forsvarets Medalje for Tapperhed"] = {
				countryID = 13,
				name = "Forsvarets Medalje for Tapperhed",
				nativeName = "Forsvarets Medalje for Tapperhed",
				picture = "Denmark/awards/DEN-08-Medal_for_Heroic_Deeds.png",
				threshold = 3000,
			},
			["Hadertegnet for god tjeneste ved flyvevabnet"] = {
				countryID = 13,
				name = "Hadertegnet for god tjeneste ved flyvevabnet",
				nativeName = "Hadertegnet for god tjeneste ved flyvevabnet",
				picture = "Denmark/awards/DEN-05-Air_Force_Long_Service_Medal-25_years.png",
				threshold = 1800,
			},
			["Medaljen for udmarket lufttjeneste"] = {
				countryID = 13,
				name = "Medaljen for udmarket lufttjeneste",
				nativeName = "Medaljen for udmarket lufttjeneste",
				picture = "Denmark/awards/DEN-01-Distinguished_Flying_Medal.png",
				threshold = 200,
			},
		},
		flag = "FUI/Common/Flags/Denmark.png",
		flag_small = "MissionEditor/data/images/flags/Denmark.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Denmark/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ECUADOR = {
		Awards = {},
		InternationalName = "Ecuador",
		Name = "Ecuador",
		OldID = "Ecuador",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ECU",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 90,
		award_by_name = {},
		flag = "FUI/Common/Flags/Ecuador.png",
		flag_small = "MissionEditor/data/images/flags/Ecuador.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ecuador/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	EGYPT = {
		Awards = {},
		InternationalName = "Egypt",
		Name = "Egypt",
		OldID = "Egypt",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "EGY",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 29,
		award_by_name = {},
		flag = "FUI/Common/Flags/Egypt.png",
		flag_small = "MissionEditor/data/images/flags/Egypt.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Egypt/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ETHIOPIA = {
		Awards = {},
		InternationalName = "Ethiopia",
		Name = "Ethiopia",
		OldID = "Ethiopia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ETH",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 62,
		award_by_name = {},
		flag = "FUI/Common/Flags/Ethiopia.png",
		flag_small = "MissionEditor/data/images/flags/Ethiopia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ethiopia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	FINLAND = {
		Awards = {},
		InternationalName = "Finland",
		Name = "Finland",
		OldID = "Finland",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "FIN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 30,
		award_by_name = {},
		flag = "FUI/Common/Flags/Finland.png",
		flag_small = "MissionEditor/data/images/flags/Finland.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Finland/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	FRANCE = {
		Awards = {
			{
				countryID = 5,
				name = "Croix de la bravoure",
				nativeName = "Croix de la bravoure",
				picture = "France/awards/FR-01-Cross_of_Valour.png",
				threshold = 200,
			},
		},
		InternationalName = "France",
		Name = "France",
		OldID = "France",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "FRA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 5,
		award_by_name = {
			["Croix de la bravoure"] = {
				countryID = 5,
				name = "Croix de la bravoure",
				nativeName = "Croix de la bravoure",
				picture = "France/awards/FR-01-Cross_of_Valour.png",
				threshold = 200,
			},
			["Croix de la liberte"] = {
				countryID = 5,
				name = "Croix de la liberte",
				nativeName = "Croix de la liberte",
				picture = "France/awards/FR-07-Liberty_Cross.png",
				threshold = 2600,
			},
			["Croix du combattant"] = {
				countryID = 5,
				name = "Croix du combattant",
				nativeName = "Croix du combattant",
				picture = "France/awards/FR-04-Combatant_Cross.png",
				threshold = 1400,
			},
			["Legion d'honneur"] = {
				countryID = 5,
				name = "Legion d'honneur",
				nativeName = "Legion d'honneur",
				picture = "France/awards/FR-08-Legion_of_Honor.png",
				threshold = 3000,
			},
			["Medaille de la defense de l'armee nationale"] = {
				countryID = 5,
				name = "Medaille de la defense de l'armee nationale",
				nativeName = "Medaille de la defense de l'armee nationale",
				picture = "France/awards/FR-05-Army_National_Defence_Medal.png",
				threshold = 1800,
			},
			["Medaille du merite"] = {
				countryID = 5,
				name = "Medaille du merite",
				nativeName = "Medaille du merite",
				picture = "France/awards/FR-03-Merit_Medal.png",
				threshold = 1000,
			},
			["Medaille militaire"] = {
				countryID = 5,
				name = "Medaille militaire",
				nativeName = "Medaille militaire",
				picture = "France/awards/FR-02-Medal_Militaire.png",
				threshold = 600,
			},
			["Ordre du merite"] = {
				countryID = 5,
				name = "Ordre du merite",
				nativeName = "Ordre du merite",
				picture = "France/awards/FR-06-Merit_Order.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/France.png",
		flag_small = "MissionEditor/data/images/flags/France.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "France/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	GDR = {
		Awards = {
			{
				countryID = 78,
				name = "Medal Brotherhood in Arms",
				nativeName = "Medal Brotherhood in Arms",
				picture = "GDR/awards/GDR-01-Medal_Brotherhood_in_Arms.png",
				threshold = 200,
			},
		},
		InternationalName = "GDR",
		Name = "GDR",
		OldID = "GDR",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "GDR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 78,
		award_by_name = {
			["Blucher Order"] = {
				countryID = 78,
				name = "Blucher Order",
				nativeName = "Blucher Order",
				picture = "GDR/awards/GDR-04-Blucher_Order.png",
				threshold = 1400,
			},
			["Combat Order of Merit"] = {
				countryID = 78,
				name = "Combat Order of Merit",
				nativeName = "Combat Order of Merit",
				picture = "GDR/awards/GDR-05-Combat_Order_of_Merit.png",
				threshold = 1800,
			},
			["Hero of the GDR"] = {
				countryID = 78,
				name = "Hero of the GDR",
				nativeName = "Hero of the GDR",
				picture = "GDR/awards/GDR-08-Hero_of_the_GDR.png",
				threshold = 3000,
			},
			["Medal Brotherhood in Arms"] = {
				countryID = 78,
				name = "Medal Brotherhood in Arms",
				nativeName = "Medal Brotherhood in Arms",
				picture = "GDR/awards/GDR-01-Medal_Brotherhood_in_Arms.png",
				threshold = 200,
			},
			["Medal For Faithful Service in the National Peoples Army"] = {
				countryID = 78,
				name = "Medal For Faithful Service in the National Peoples Army",
				nativeName = "Medal For Faithful Service in the National Peoples Army",
				picture = "GDR/awards/GDR-02-Medal_For_Faithful_Service_in_the_National_Peoples_Army.png",
				threshold = 600,
			},
			["Meritorious Military Pilot of the GDR"] = {
				countryID = 78,
				name = "Meritorious Military Pilot of the GDR",
				nativeName = "Meritorious Military Pilot of the GDR",
				picture = "GDR/awards/GDR-03-Meritorious_Military_Pilot_of_the_GDR.png",
				threshold = 1000,
			},
			["Scharnhorst Order"] = {
				countryID = 78,
				name = "Scharnhorst Order",
				nativeName = "Scharnhorst Order",
				picture = "GDR/awards/GDR-07-Scharnhorst_Order.png",
				threshold = 2600,
			},
			["Star of Peoples Friendship"] = {
				countryID = 78,
				name = "Star of Peoples Friendship",
				nativeName = "Star of Peoples Friendship",
				picture = "GDR/awards/GDR-06-Star_of_Peoples_Friendship.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/GDR.png",
		flag_small = "MissionEditor/data/images/flags/GDR.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "GDR/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	GEORGIA = {
		Awards = {
			{
				countryID = 16,
				name = "Medali \"Sabrdzolo Damsakhurebisatvis\"",
				nativeName = "Medali \"Sabrdzolo Damsakhurebisatvis\"",
				picture = "Georgia/awards/GR-01-Medal_for_the_Service_in_Battle.png",
				threshold = 200,
			},
		},
		InternationalName = "Georgia",
		Name = "Georgia",
		OldID = "Georgia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "GRG",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 16,
		award_by_name = {
			["Girsebis Medali"] = {
				countryID = 16,
				name = "Girsebis Medali",
				nativeName = "Girsebis Medali",
				picture = "Georgia/awards/GR-07-Medal_of_Valour.png",
				threshold = 2600,
			},
			["Girsebis Ordeni"] = {
				countryID = 16,
				name = "Girsebis Ordeni",
				nativeName = "Girsebis Ordeni",
				picture = "Georgia/awards/GR-06-Order_of_Honour.png",
				threshold = 2200,
			},
			["Medali \"Mkhedruli Mamatsobisatvis\""] = {
				countryID = 16,
				name = "Medali \"Mkhedruli Mamatsobisatvis\"",
				nativeName = "Medali \"Mkhedruli Mamatsobisatvis\"",
				picture = "Georgia/awards/GR-02-Medal_for_Military_Courage.png",
				threshold = 600,
			},
			["Medali \"Sabrdzolo Damsakhurebisatvis\""] = {
				countryID = 16,
				name = "Medali \"Sabrdzolo Damsakhurebisatvis\"",
				nativeName = "Medali \"Sabrdzolo Damsakhurebisatvis\"",
				picture = "Georgia/awards/GR-01-Medal_for_the_Service_in_Battle.png",
				threshold = 200,
			},
			["Okros Satsmisis Ordeni"] = {
				countryID = 16,
				name = "Okros Satsmisis Ordeni",
				nativeName = "Okros Satsmisis Ordeni",
				picture = "Georgia/awards/GR-08-Order_of_the_Gold_Fleece.png",
				threshold = 3000,
			},
			["Vakhtang Gorgasalis Ordeni I"] = {
				countryID = 16,
				name = "Vakhtang Gorgasalis Ordeni I",
				nativeName = "Vakhtang Gorgasalis Ordeni I",
				picture = "Georgia/awards/GR-05-Order_of_Vakhtang_Gorgasali_I.png",
				threshold = 1800,
			},
			["Vakhtang Gorgasalis Ordeni II"] = {
				countryID = 16,
				name = "Vakhtang Gorgasalis Ordeni II",
				nativeName = "Vakhtang Gorgasalis Ordeni II",
				picture = "Georgia/awards/GR-04-Order_of_Vakhtang_Gorgasali_II.png",
				threshold = 1400,
			},
			["Vakhtang Gorgasalis Ordeni III"] = {
				countryID = 16,
				name = "Vakhtang Gorgasalis Ordeni III",
				nativeName = "Vakhtang Gorgasalis Ordeni III",
				picture = "Georgia/awards/GR-03-Order_of_Vakhtang_Gorgasali_III.png",
				threshold = 1000,
			},
		},
		flag = "FUI/Common/Flags/Georgia.png",
		flag_small = "MissionEditor/data/images/flags/Georgia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Georgia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	GERMANY = {
		Awards = {
			{
				countryID = 6,
				name = "Ehrenmedaille",
				nativeName = "Ehrenmedaille",
				picture = "Germany/awards/DE-01-Ehrenmedaille-Honor.png",
				threshold = 200,
			},
		},
		InternationalName = "Germany",
		Name = "Germany",
		OldID = "Germany",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "GER",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 6,
		award_by_name = {
			Bundesverdienstkreuz = {
				countryID = 6,
				name = "Bundesverdienstkreuz",
				nativeName = "Bundesverdienstkreuz",
				picture = "Germany/awards/DE-06-Bundesverdienstkreuz.png",
				threshold = 3000,
			},
			Bundesverdienstmedaille = {
				countryID = 6,
				name = "Bundesverdienstmedaille",
				nativeName = "Bundesverdienstmedaille",
				picture = "Germany/awards/DE-05-Bundesverdienstmedaille.png",
				threshold = 2400,
			},
			Ehrenkreuz = {
				countryID = 6,
				name = "Ehrenkreuz",
				nativeName = "Ehrenkreuz",
				picture = "Germany/awards/DE-02-Ehrenkreuze.png",
				threshold = 700,
			},
			["Ehrenkreuz in Gold"] = {
				countryID = 6,
				name = "Ehrenkreuz in Gold",
				nativeName = "Ehrenkreuz in Gold",
				picture = "Germany/awards/DE-04-Goldenekreuze.png",
				threshold = 1800,
			},
			["Ehrenkreuz in Silber"] = {
				countryID = 6,
				name = "Ehrenkreuz in Silber",
				nativeName = "Ehrenkreuz in Silber",
				picture = "Germany/awards/DE-03-Silbernekreuze.png",
				threshold = 1200,
			},
			Ehrenmedaille = {
				countryID = 6,
				name = "Ehrenmedaille",
				nativeName = "Ehrenmedaille",
				picture = "Germany/awards/DE-01-Ehrenmedaille-Honor.png",
				threshold = 200,
			},
		},
		flag = "FUI/Common/Flags/Germany.png",
		flag_small = "MissionEditor/data/images/flags/Germany.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Germany/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	GHANA = {
		Awards = {
			{
				countryID = 87,
				name = "Medal for Gallantry",
				nativeName = "Medal for Gallantry",
				picture = "Ghana/awards/GH-01-Medal_for_Gallantry.png",
				threshold = 800,
			},
		},
		InternationalName = "Ghana",
		Name = "Ghana",
		OldID = "Ghana",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "GHA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 87,
		award_by_name = {
			["Grand Medal"] = {
				countryID = 87,
				name = "Grand Medal",
				nativeName = "Grand Medal",
				picture = "Ghana/awards/GH-02-Grand_Medal.png",
				threshold = 1500,
			},
			["Medal for Gallantry"] = {
				countryID = 87,
				name = "Medal for Gallantry",
				nativeName = "Medal for Gallantry",
				picture = "Ghana/awards/GH-01-Medal_for_Gallantry.png",
				threshold = 800,
			},
			["Order of the Star of Ghana"] = {
				countryID = 87,
				name = "Order of the Star of Ghana",
				nativeName = "Order of the Star of Ghana",
				picture = "Ghana/awards/GH-04-Order_of_the_Star_of_Ghana.png",
				threshold = 3000,
			},
			["Order of the Volta"] = {
				countryID = 87,
				name = "Order of the Volta",
				nativeName = "Order of the Volta",
				picture = "Ghana/awards/GH-03-Order_of_the_Volta.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Ghana.png",
		flag_small = "MissionEditor/data/images/flags/Ghana.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Flight Lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Group Captain",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Flying Officer",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Wing Commander",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Squadron Leader",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Ghana/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	GREECE = {
		Awards = {
			{
				countryID = 31,
				name = "Medal for Outstanding Acts",
				nativeName = "Medal for Outstanding Acts",
				picture = "Greece/awards/GR-01-Medal_for_Outstanding_Acts.png",
				threshold = 800,
			},
		},
		InternationalName = "Greece",
		Name = "Greece",
		OldID = "Greece",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "GRC",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 31,
		award_by_name = {
			["Golden Medal for Valour"] = {
				countryID = 31,
				name = "Golden Medal for Valour",
				nativeName = "Golden Medal for Valour",
				picture = "Greece/awards/GR-05-Golden_Medal_for_Valour.png",
				threshold = 2600,
			},
			["Medal for Gallandry"] = {
				countryID = 31,
				name = "Medal for Gallandry",
				nativeName = "Medal for Gallandry",
				picture = "Greece/awards/GR-06-Medal_for_Gallandry.png",
				threshold = 3000,
			},
			["Medal for Outstanding Acts"] = {
				countryID = 31,
				name = "Medal for Outstanding Acts",
				nativeName = "Medal for Outstanding Acts",
				picture = "Greece/awards/GR-01-Medal_for_Outstanding_Acts.png",
				threshold = 800,
			},
			["Silver Medal for Valour"] = {
				countryID = 31,
				name = "Silver Medal for Valour",
				nativeName = "Silver Medal for Valour",
				picture = "Greece/awards/GR-04-Silver_Medal_for_Valour.png",
				threshold = 2200,
			},
			["War Cross 2nd Class"] = {
				countryID = 31,
				name = "War Cross 2nd Class",
				nativeName = "War Cross 2nd Class",
				picture = "Greece/awards/GR-03-War_Cross_B_Class.png",
				threshold = 1600,
			},
			["War Cross 3rd Class"] = {
				countryID = 31,
				name = "War Cross 3rd Class",
				nativeName = "War Cross 3rd Class",
				picture = "Greece/awards/GR-02-War_Cross_C_Class.png",
				threshold = 1200,
			},
		},
		flag = "FUI/Common/Flags/Greece.png",
		flag_small = "MissionEditor/data/images/flags/Greece.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Greece/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	HONDURAS = {
		Awards = {},
		InternationalName = "Honduras",
		Name = "Honduras",
		OldID = "Honduras",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "HND",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 61,
		award_by_name = {},
		flag = "FUI/Common/Flags/Honduras.png",
		flag_small = "MissionEditor/data/images/flags/Honduras.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Honduras/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	HUNGARY = {
		Awards = {},
		InternationalName = "Hungary",
		Name = "Hungary",
		OldID = "Hungary",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "HUN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 32,
		award_by_name = {},
		flag = "FUI/Common/Flags/Hungary.png",
		flag_small = "MissionEditor/data/images/flags/Hungary.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Hungary/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	INDIA = {
		Awards = {},
		InternationalName = "India",
		Name = "India",
		OldID = "India",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "IND",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 33,
		award_by_name = {},
		flag = "FUI/Common/Flags/India.png",
		flag_small = "MissionEditor/data/images/flags/India.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "India/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	INDONESIA = {
		Awards = {},
		InternationalName = "Indonesia",
		Name = "Indonesia",
		OldID = "Indonesia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "IDN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 60,
		award_by_name = {},
		flag = "FUI/Common/Flags/Indonesia.png",
		flag_small = "MissionEditor/data/images/flags/Indonesia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Indonesia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	INSURGENTS = {
		Awards = {},
		InternationalName = "Insurgents",
		Name = "Insurgents",
		OldID = "Insurgents",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "INS",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Mi-8MT",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "P-51D",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 17,
		award_by_name = {},
		flag = "FUI/Common/Flags/Insurgents.png",
		flag_small = "MissionEditor/data/images/flags/Insurgents.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Insurgents/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	IRAN = {
		Awards = {},
		InternationalName = "Iran",
		Name = "Iran",
		OldID = "Iran",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "IRN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 34,
		award_by_name = {},
		flag = "FUI/Common/Flags/Iran.png",
		flag_small = "MissionEditor/data/images/flags/Iran.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iran/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	IRAQ = {
		Awards = {},
		InternationalName = "Iraq",
		Name = "Iraq",
		OldID = "Iraq",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "IRQ",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 35,
		award_by_name = {},
		flag = "FUI/Common/Flags/Iraq.png",
		flag_small = "MissionEditor/data/images/flags/Iraq.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Iraq/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ISRAEL = {
		Awards = {
			{
				countryID = 15,
				name = "ITUR HA-GVURA",
				nativeName = "ITUR HA-GVURA",
				picture = "Israel/awards/Distinguished_Service_Medal.png",
				threshold = 1000,
			},
		},
		InternationalName = "Israel",
		Name = "Israel",
		OldID = "Israel",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ISR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 15,
		award_by_name = {
			["ITUR HA-GVURA"] = {
				countryID = 15,
				name = "ITUR HA-GVURA",
				nativeName = "ITUR HA-GVURA",
				picture = "Israel/awards/Distinguished_Service_Medal.png",
				threshold = 1000,
			},
			["ITUR HA-MOFET"] = {
				countryID = 15,
				name = "ITUR HA-MOFET",
				nativeName = "ITUR HA-MOFET",
				picture = "Israel/awards/Valor_Medal.png",
				threshold = 3000,
			},
			["ITUR HA-OZ"] = {
				countryID = 15,
				name = "ITUR HA-OZ",
				nativeName = "ITUR HA-OZ",
				picture = "Israel/awards/Gallantry_Medal.png",
				threshold = 2000,
			},
		},
		flag = "FUI/Common/Flags/Israel.png",
		flag_small = "MissionEditor/data/images/flags/Israel.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Israel/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ITALIAN_SOCIAL_REPUBLIC = {
		Awards = {},
		InternationalName = "Italian Social Republic",
		Name = "Italian Social Republic",
		OldID = "Italian Social Republic",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "RSI",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 69,
		award_by_name = {},
		flag = "FUI/Common/Flags/Italian Social Republic.png",
		flag_small = "MissionEditor/data/images/flags/Italian Social Republic.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italian Social Republic/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ITALY = {
		Awards = {
			{
				countryID = 20,
				name = "Commemorative Medal of Peace Operations",
				nativeName = "Commemorative Medal of Peace Operations",
				picture = "Italy/awards/IT-01-Commemorative_Medal_of_Peace_Operations.png",
				threshold = 200,
			},
		},
		InternationalName = "Italy",
		Name = "Italy",
		OldID = "Italy",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ITA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 20,
		award_by_name = {
			["Bronze Medal of Military Valour"] = {
				countryID = 20,
				name = "Bronze Medal of Military Valour",
				nativeName = "Bronze Medal of Military Valour",
				picture = "Italy/awards/IT-06-Bronze_Medal_of_Military_Valour.png",
				threshold = 2600,
			},
			["Commemorative Medal of Peace Operations"] = {
				countryID = 20,
				name = "Commemorative Medal of Peace Operations",
				nativeName = "Commemorative Medal of Peace Operations",
				picture = "Italy/awards/IT-01-Commemorative_Medal_of_Peace_Operations.png",
				threshold = 200,
			},
			["Gold Medal of Military Valour"] = {
				countryID = 20,
				name = "Gold Medal of Military Valour",
				nativeName = "Gold Medal of Military Valour",
				picture = "Italy/awards/IT-08-Gold_Medal_of_Military_Valour.png",
				threshold = 4000,
			},
			["Honor Decoration Interforce"] = {
				countryID = 20,
				name = "Honor Decoration Interforce",
				nativeName = "Honor Decoration Interforce",
				picture = "Italy/awards/IT-02-Honor_Decoration_Interforce.png",
				threshold = 600,
			},
			["Medal of Long Air Navigation"] = {
				countryID = 20,
				name = "Medal of Long Air Navigation",
				nativeName = "Medal of Long Air Navigation",
				picture = "Italy/awards/IT-04-Medal_of_Long_Air_Navigation.png",
				threshold = 1800,
			},
			["NATO Medal for Merits"] = {
				countryID = 20,
				name = "NATO Medal for Merits",
				nativeName = "NATO Medal for Merits",
				picture = "Italy/awards/IT-03-NATO_Medal_for_Merits.png",
				threshold = 1000,
			},
			["Silver Medal of Military Valour"] = {
				countryID = 20,
				name = "Silver Medal of Military Valour",
				nativeName = "Silver Medal of Military Valour",
				picture = "Italy/awards/IT-07-Silver_Medal_of_Military_Valour.png",
				threshold = 3000,
			},
			["War Cross"] = {
				countryID = 20,
				name = "War Cross",
				nativeName = "War Cross",
				picture = "Italy/awards/IT-05-War_Cross.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Italy.png",
		flag_small = "MissionEditor/data/images/flags/Italy.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Italy/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	JAPAN = {
		Awards = {
			{
				countryID = 36,
				name = "5th Class Prize",
				nativeName = "5th Class Prize",
				picture = "Japan/awards/JPN-01-5th.png",
				threshold = 200,
			},
		},
		InternationalName = "Japan",
		Name = "Japan",
		OldID = "Japan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "JPN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 36,
		award_by_name = {
			["1st Class Prize"] = {
				countryID = 36,
				name = "1st Class Prize",
				nativeName = "1st Class Prize",
				picture = "Japan/awards/JPN-05-1st.png",
				threshold = 2400,
			},
			["2nd Class Prize"] = {
				countryID = 36,
				name = "2nd Class Prize",
				nativeName = "2nd Class Prize",
				picture = "Japan/awards/JPN-04-2nd.png",
				threshold = 1800,
			},
			["3rd Class Prize"] = {
				countryID = 36,
				name = "3rd Class Prize",
				nativeName = "3rd Class Prize",
				picture = "Japan/awards/JPN-03-3rd.png",
				threshold = 1200,
			},
			["4th Class Prize"] = {
				countryID = 36,
				name = "4th Class Prize",
				nativeName = "4th Class Prize",
				picture = "Japan/awards/JPN-02-4th.png",
				threshold = 600,
			},
			["5th Class Prize"] = {
				countryID = 36,
				name = "5th Class Prize",
				nativeName = "5th Class Prize",
				picture = "Japan/awards/JPN-01-5th.png",
				threshold = 200,
			},
			["Special Prize"] = {
				countryID = 36,
				name = "Special Prize",
				nativeName = "Special Prize",
				picture = "Japan/awards/JPN-06-Sp.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/Japan.png",
		flag_small = "MissionEditor/data/images/flags/Japan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Japan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	JORDAN = {
		Awards = {},
		InternationalName = "Jordan",
		Name = "Jordan",
		OldID = "Jordan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "JOR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 59,
		award_by_name = {},
		flag = "FUI/Common/Flags/Jordan.png",
		flag_small = "MissionEditor/data/images/flags/Jordan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Jordan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	KAZAKHSTAN = {
		Awards = {},
		InternationalName = "Kazakhstan",
		Name = "Kazakhstan",
		OldID = "Kazakhstan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "KAZ",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 37,
		award_by_name = {},
		flag = "FUI/Common/Flags/Kazakhstan.png",
		flag_small = "MissionEditor/data/images/flags/Kazakhstan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kazakhstan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	KUWAIT = {
		Awards = {},
		InternationalName = "Kuwait",
		Name = "Kuwait",
		OldID = "Kuwait",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "KWT",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 71,
		award_by_name = {},
		flag = "FUI/Common/Flags/Kuwait.png",
		flag_small = "MissionEditor/data/images/flags/Kuwait.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Kuwait/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	LEBANON = {
		Awards = {},
		InternationalName = "Lebanon",
		Name = "Lebanon",
		OldID = "Lebanon",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "LBN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 79,
		award_by_name = {},
		flag = "FUI/Common/Flags/Lebanon.png",
		flag_small = "MissionEditor/data/images/flags/Lebanon.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Lebanon/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	LIBYA = {
		Awards = {},
		InternationalName = "Libya",
		Name = "Libya",
		OldID = "Libya",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "LBY",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 58,
		award_by_name = {},
		flag = "FUI/Common/Flags/Libya.png",
		flag_small = "MissionEditor/data/images/flags/Libya.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Libya/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	MALAYSIA = {
		Awards = {},
		InternationalName = "Malaysia",
		Name = "Malaysia",
		OldID = "Malaysia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "MYS",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 57,
		award_by_name = {},
		flag = "FUI/Common/Flags/Malaysia.png",
		flag_small = "MissionEditor/data/images/flags/Malaysia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Malaysia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	MEXICO = {
		Awards = {},
		InternationalName = "Mexico",
		Name = "Mexico",
		OldID = "Mexico",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "MEX",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 56,
		award_by_name = {},
		flag = "FUI/Common/Flags/Mexico.png",
		flag_small = "MissionEditor/data/images/flags/Mexico.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Mexico/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	MOROCCO = {
		Awards = {},
		InternationalName = "Morocco",
		Name = "Morocco",
		OldID = "Morocco",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "MAR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 55,
		award_by_name = {},
		flag = "FUI/Common/Flags/Morocco.png",
		flag_small = "MissionEditor/data/images/flags/Morocco.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Morocco/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	["NEW ZEALAND"] = {
		Awards = {
			{
				countryID = 92,
				name = "New Zealand Distinguished Service Decoration",
				nativeName = "New Zealand Distinguished Service Decoration",
				picture = "New Zealand/awards/NZL05_Distinguished_Service_Decoration.png",
				threshold = 800,
			},
		},
		InternationalName = "New Zealand",
		Name = "New Zealand",
		OldID = "New Zealand",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "NZL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 92,
		award_by_name = {
			["New Zealand Bravery Medal"] = {
				countryID = 92,
				name = "New Zealand Bravery Medal",
				nativeName = "New Zealand Bravery Medal",
				picture = "New Zealand/awards/NZL02_Bravery_Medal.png",
				threshold = 1600,
			},
			["New Zealand Cross"] = {
				countryID = 92,
				name = "New Zealand Cross",
				nativeName = "New Zealand Cross",
				picture = "New Zealand/awards/NZL04_New_Zealand_Cross.png",
				threshold = 2600,
			},
			["New Zealand Distinguished Service Decoration"] = {
				countryID = 92,
				name = "New Zealand Distinguished Service Decoration",
				nativeName = "New Zealand Distinguished Service Decoration",
				picture = "New Zealand/awards/NZL05_Distinguished_Service_Decoration.png",
				threshold = 800,
			},
			["New Zealand Gallantry Medal"] = {
				countryID = 92,
				name = "New Zealand Gallantry Medal",
				nativeName = "New Zealand Gallantry Medal",
				picture = "New Zealand/awards/NZL03_Gallantry_Medal.png",
				threshold = 2200,
			},
			["Victoria Cross for New Zealand"] = {
				countryID = 92,
				name = "Victoria Cross for New Zealand",
				nativeName = "Victoria Cross for New Zealand",
				picture = "New Zealand/awards/NZL01_Victoria_Cross.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/New Zealand.png",
		flag_small = "MissionEditor/data/images/flags/New Zealand.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Flight Lieutenant",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Group Captain",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Flying Officer",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Wing Commander",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Squadron Leader",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "New Zealand/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	NIGERIA = {
		Awards = {
			{
				countryID = 88,
				name = "Forces Service Star",
				nativeName = "Forces Service Star",
				picture = "Nigeria/awards/NG-01-Forces_Service_Star.png",
				threshold = 1500,
			},
		},
		InternationalName = "Nigeria",
		Name = "Nigeria",
		OldID = "Nigeria",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "NGA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 88,
		award_by_name = {
			["Forces Service Star"] = {
				countryID = 88,
				name = "Forces Service Star",
				nativeName = "Forces Service Star",
				picture = "Nigeria/awards/NG-01-Forces_Service_Star.png",
				threshold = 1500,
			},
			["Officer of the Order of the Federal Republic"] = {
				countryID = 88,
				name = "Officer of the Order of the Federal Republic",
				nativeName = "Officer of the Order of the Federal Republic",
				picture = "Nigeria/awards/NG-03-Officer_of_the_Order_of_the_Federal_Republic.png",
				threshold = 3000,
			},
			["Officer of the Order of the Niger"] = {
				countryID = 88,
				name = "Officer of the Order of the Niger",
				nativeName = "Officer of the Order of the_Niger",
				picture = "Nigeria/awards/NG-02-Officer_of_the_Order_of_the_Niger.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Nigeria.png",
		flag_small = "MissionEditor/data/images/flags/Nigeria.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Flight Lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Group Captain",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Flying Officer",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Wing Commander",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Squadron Leader",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Pilot Officer",
				pictureRect = {
					0,
				},
				stripes = "Nigeria/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	NORTH_KOREA = {
		Awards = {},
		InternationalName = "North Korea",
		Name = "North Korea",
		OldID = "North Korea",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "PRK",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 38,
		award_by_name = {},
		flag = "FUI/Common/Flags/North Korea.png",
		flag_small = "MissionEditor/data/images/flags/North Korea.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "North Korea/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	NORWAY = {
		Awards = {
			{
				countryID = 12,
				name = "Vernedyktighetsmedaljen",
				nativeName = "Vernedyktighetsmedaljen",
				picture = "Norway/awards/NOR-01-AirForceServiceMedal.png",
				threshold = 200,
			},
		},
		InternationalName = "Norway",
		Name = "Norway",
		OldID = "Norway",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "NOR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 12,
		award_by_name = {
			["Den kongelige Norske St Olavs orden"] = {
				countryID = 12,
				name = "Den kongelige Norske St Olavs orden",
				nativeName = "Den kongelige Norske St Olavs orden",
				picture = "Norway/awards/NOR-08-StOlaf_Knight.png",
				threshold = 3000,
			},
			["Forsvarets Medalje for Internasjonale Operasjoner"] = {
				countryID = 12,
				name = "Forsvarets Medalje for Internasjonale Operasjoner",
				nativeName = "Forsvarets Medalje for Internasjonale Operasjoner",
				picture = "Norway/awards/NOR-02-Armed_Forces_medal_for_international_operations.png",
				threshold = 600,
			},
			Forsvarsmedaljen = {
				countryID = 12,
				name = "Forsvarsmedaljen",
				nativeName = "Forsvarsmedaljen",
				picture = "Norway/awards/NOR-03-Armed_Forces_medal.png",
				threshold = 1000,
			},
			["Forsvarsmedaljen m Laurbargren"] = {
				countryID = 12,
				name = "Forsvarsmedaljen m Laurbargren",
				nativeName = "Forsvarsmedaljen m Laurbargren",
				picture = "Norway/awards/NOR-04-Armed_Forces_medal_with_Laureat.png",
				threshold = 1400,
			},
			Krigskorset = {
				countryID = 12,
				name = "Krigskorset",
				nativeName = "Krigskorset",
				picture = "Norway/awards/NOR-05-War_Cross.png",
				threshold = 1800,
			},
			Krigsmedaljen = {
				countryID = 12,
				name = "Krigsmedaljen",
				nativeName = "Krigsmedaljen",
				picture = "Norway/awards/NOR-07-War_Medal.png",
				threshold = 2600,
			},
			["St Olavsmedaljen"] = {
				countryID = 12,
				name = "St Olavsmedaljen",
				nativeName = "St Olavsmedaljen",
				picture = "Norway/awards/NOR-06-StOlaf_Medal.png",
				threshold = 2200,
			},
			Vernedyktighetsmedaljen = {
				countryID = 12,
				name = "Vernedyktighetsmedaljen",
				nativeName = "Vernedyktighetsmedaljen",
				picture = "Norway/awards/NOR-01-AirForceServiceMedal.png",
				threshold = 200,
			},
		},
		flag = "FUI/Common/Flags/Norway.png",
		flag_small = "MissionEditor/data/images/flags/Norway.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Norway/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	OMAN = {
		Awards = {},
		InternationalName = "Oman",
		Name = "Oman",
		OldID = "Oman",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "OMN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 73,
		award_by_name = {},
		flag = "FUI/Common/Flags/Oman.png",
		flag_small = "MissionEditor/data/images/flags/Oman.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Oman/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	PAKISTAN = {
		Awards = {},
		InternationalName = "Pakistan",
		Name = "Pakistan",
		OldID = "Pakistan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "PAK",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 39,
		award_by_name = {},
		flag = "FUI/Common/Flags/Pakistan.png",
		flag_small = "MissionEditor/data/images/flags/Pakistan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Pakistan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	PERU = {
		Awards = {
			{
				countryID = 89,
				name = "Defensor de la Patria",
				nativeName = "Defensor de la Patria",
				picture = "Peru/awards/PE-01-Defensor_de_la_Patria.png",
				threshold = 1500,
			},
		},
		InternationalName = "Peru",
		Name = "Peru",
		OldID = "Peru",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Alférez",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "PER",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 89,
		award_by_name = {
			["Defensor de la Patria"] = {
				countryID = 89,
				name = "Defensor de la Patria",
				nativeName = "Defensor de la Patria",
				picture = "Peru/awards/PE-01-Defensor_de_la_Patria.png",
				threshold = 1500,
			},
			["Orden Capitan Quinones"] = {
				countryID = 89,
				name = "Orden Capitan Quinones",
				nativeName = "Orden Capitan Quinones",
				picture = "Peru/awards/PE-02-Orden_Capitan_Quinones.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/Peru.png",
		flag_small = "MissionEditor/data/images/flags/Peru.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Capitán",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Coronel",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Teniente",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Comandante",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Mayor",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Alférez",
				pictureRect = {
					0,
				},
				stripes = "Peru/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	PHILIPPINES = {
		Awards = {},
		InternationalName = "Philippines",
		Name = "Philippines",
		OldID = "Philippines",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "PHL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 54,
		award_by_name = {},
		flag = "FUI/Common/Flags/Philippines.png",
		flag_small = "MissionEditor/data/images/flags/Philippines.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Philippines/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	POLAND = {
		Awards = {
			{
				countryID = 40,
				name = "Lotniczy Krzyz Zaslugi z mieczami",
				nativeName = "Lotniczy Krzyz Zaslugi z mieczami",
				picture = "Poland/awards/lkzm.png",
				threshold = 1000,
			},
		},
		InternationalName = "Poland",
		Name = "Poland",
		OldID = "Poland",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Podporucznik",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "POL",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 40,
		award_by_name = {
			["Lotniczy Krzyz Zaslugi"] = {
				countryID = 40,
				name = "Lotniczy Krzyz Zaslugi",
				nativeName = "Lotniczy Krzyz Zaslugi",
				picture = "Poland/awards/lkz.png",
				threshold = 2000,
			},
			["Lotniczy Krzyz Zaslugi z mieczami"] = {
				countryID = 40,
				name = "Lotniczy Krzyz Zaslugi z mieczami",
				nativeName = "Lotniczy Krzyz Zaslugi z mieczami",
				picture = "Poland/awards/lkzm.png",
				threshold = 1000,
			},
			["Medal za dlugoletnia sluzbe Brazowy"] = {
				countryID = 40,
				name = "Medal za dlugoletnia sluzbe Brazowy",
				nativeName = "Medal za dlugoletnia sluzbe Brazowy",
				picture = "Poland/awards/mdsb.png",
				threshold = 3000,
			},
			["Medal za dlugoletnia sluzbe Gwiazda"] = {
				countryID = 40,
				name = "Medal za dlugoletnia sluzbe Gwiazda",
				nativeName = "Medal za dlugoletnia sluzbe Gwiazda",
				picture = "Poland/awards/mdsg.png",
				threshold = 5000,
			},
			["Medal za dlugoletnia sluzbe Srebrny"] = {
				countryID = 40,
				name = "Medal za dlugoletnia sluzbe Srebrny",
				nativeName = "Medal za dlugoletnia sluzbe Srebrny",
				picture = "Poland/awards/mdss.png",
				threshold = 3600,
			},
			["Medal za dlugoletnia sluzbe Zloty"] = {
				countryID = 40,
				name = "Medal za dlugoletnia sluzbe Zloty",
				nativeName = "Medal za dlugoletnia sluzbe Zloty",
				picture = "Poland/awards/mdsz.png",
				threshold = 4400,
			},
		},
		flag = "FUI/Common/Flags/Poland.png",
		flag_small = "MissionEditor/data/images/flags/Poland.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Kaptain",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Pulkownik",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Porucznik",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Podpulkownik",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Podporucznik",
				pictureRect = {
					0,
				},
				stripes = "Poland/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	PORTUGAL = {
		Awards = {
			{
				countryID = 77,
				name = "Gold Degree Exemplary Behavior Medal",
				nativeName = "Gold Degree Exemplary Behavior Medal",
				picture = "Portugal/awards/PT-01-Gold_Degree_Exemplary_Behavior_Medal.png",
				threshold = 200,
			},
		},
		InternationalName = "Portugal",
		Name = "Portugal",
		OldID = "Portugal",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "PRT",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 77,
		award_by_name = {
			["Distinguished Service Medal Silver"] = {
				countryID = 77,
				name = "Distinguished Service Medal Silver",
				nativeName = "Distinguished Service Medal Silver",
				picture = "Portugal/awards/PT-04-Distinguished_Service_Medal_Silver.png",
				threshold = 1400,
			},
			["Gold Degree Exemplary Behavior Medal"] = {
				countryID = 77,
				name = "Gold Degree Exemplary Behavior Medal",
				nativeName = "Gold Degree Exemplary Behavior Medal",
				picture = "Portugal/awards/PT-01-Gold_Degree_Exemplary_Behavior_Medal.png",
				threshold = 200,
			},
			["Grand Cross Military Merit Medal for OF-6 and above"] = {
				countryID = 77,
				name = "Grand Cross Military Merit Medal for OF-6 and above",
				nativeName = "Grand Cross Military Merit Medal for OF-6 and above",
				picture = "Portugal/awards/PT-03-Grand_Cross_Military_Merit_Medal_for_OF-6_and_above.png",
				threshold = 1000,
			},
			["Military Medal of the 4th War Cross Class"] = {
				countryID = 77,
				name = "Military Medal of the 4th War Cross Class",
				nativeName = "Military Medal of the 4th War Cross Class",
				picture = "Portugal/awards/PT-06-Military_Medal_of_the_4th_War_Cross_Class.png",
				threshold = 2200,
			},
			["Military Order of Avis"] = {
				countryID = 77,
				name = "Military Order of Avis",
				nativeName = "Military Order of Avis",
				picture = "Portugal/awards/PT-05-Military_Order_of_Avis.png",
				threshold = 1800,
			},
			["Military Order of the Tower and Sword"] = {
				countryID = 77,
				name = "Military Order of the Tower and Sword",
				nativeName = "Military Order of the Tower and Sword",
				picture = "Portugal/awards/PT-08-Military_Order_of_the_Tower_and_Sword.png",
				threshold = 3000,
			},
			["MВrito Aeronаutico Medal 1st Class for OF-5 and above"] = {
				countryID = 77,
				name = "MВrito Aeronаutico Medal 1st Class for OF-5 and above",
				nativeName = "MВrito Aeronаutico Medal 1st Class for OF-5 and above",
				picture = "Portugal/awards/PT-02-MВrito_Aeronаutico_Medal_1st_Class_for_OF-5_and_above.png",
				threshold = 600,
			},
			["Order of Liberty Officer class"] = {
				countryID = 77,
				name = "Order of Liberty Officer class",
				nativeName = "Order of Liberty Officer class",
				picture = "Portugal/awards/PT-07-Order_of_Liberty_Officer_class.png",
				threshold = 2600,
			},
		},
		flag = "FUI/Common/Flags/Portugal.png",
		flag_small = "MissionEditor/data/images/flags/Portugal.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Portugal/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	QATAR = {
		Awards = {},
		InternationalName = "Qatar",
		Name = "Qatar",
		OldID = "Qatar",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "QAT",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 72,
		award_by_name = {},
		flag = "FUI/Common/Flags/Qatar.png",
		flag_small = "MissionEditor/data/images/flags/Qatar.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Qatar/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	ROMANIA = {
		Awards = {},
		InternationalName = "Romania",
		Name = "Romania",
		OldID = "Romania",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ROU",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 41,
		award_by_name = {},
		flag = "FUI/Common/Flags/Romania.png",
		flag_small = "MissionEditor/data/images/flags/Romania.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Romania/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	RUSSIA = {
		Awards = {
			{
				countryID = 0,
				name = "Courage Order",
				nativeName = "Courage Order",
				picture = "Russia/awards/RUS-01-CourageOrder.png",
				threshold = 200,
			},
		},
		InternationalName = "Russia",
		Name = "Russia",
		OldID = "Russia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "RUS",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 0,
		award_by_name = {
			["Courage Order"] = {
				countryID = 0,
				name = "Courage Order",
				nativeName = "Courage Order",
				picture = "Russia/awards/RUS-01-CourageOrder.png",
				threshold = 200,
			},
			["Georgy Cross-I"] = {
				countryID = 0,
				name = "Georgy Cross-I",
				nativeName = "Georgy Cross-I",
				picture = "Russia/awards/RUS-07-GeorgyCross-1.png",
				threshold = 2600,
			},
			["Georgy Cross-IV"] = {
				countryID = 0,
				name = "Georgy Cross-IV",
				nativeName = "Georgy Cross-IV",
				picture = "Russia/awards/RUS-05-GeorgyCross-4.png",
				threshold = 1800,
			},
			["Hero Gold Star"] = {
				countryID = 0,
				name = "Hero Gold Star",
				nativeName = "Hero Gold Star",
				picture = "Russia/awards/RUS-08-HeroStar.png",
				threshold = 3000,
			},
			["Medal For Merit To Fatherland-II with swords"] = {
				countryID = 0,
				name = "Medal For Merit To Fatherland-II with swords",
				nativeName = "Medal For Merit To Fatherland-II with swords",
				picture = "Russia/awards/RUS-06-ForMeritToFatherland-2.png",
				threshold = 2200,
			},
			["Medal of Courage"] = {
				countryID = 0,
				name = "Medal of Courage",
				nativeName = "Medal of Courage",
				picture = "Russia/awards/RUS-02-MeritMedal.png",
				threshold = 600,
			},
			["Military Serve Order"] = {
				countryID = 0,
				name = "Military Serve Order",
				nativeName = "Military Serve Order",
				picture = "Russia/awards/RUS-04-MilitaryServe.png",
				threshold = 1400,
			},
			["Nesterov Medal"] = {
				countryID = 0,
				name = "Nesterov Medal",
				nativeName = "Nesterov Medal",
				picture = "Russia/awards/RUS-03-NesterovMedal.png",
				threshold = 1000,
			},
		},
		flag = "FUI/Common/Flags/Russia.png",
		flag_small = "MissionEditor/data/images/flags/Russia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Russia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SAUDI_ARABIA = {
		Awards = {},
		InternationalName = "Saudi Arabia",
		Name = "Saudi Arabia",
		OldID = "Saudi Arabia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SAU",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 42,
		award_by_name = {},
		flag = "FUI/Common/Flags/Saudi Arabia.png",
		flag_small = "MissionEditor/data/images/flags/Saudi Arabia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Saudi Arabia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SERBIA = {
		Awards = {},
		InternationalName = "Serbia",
		Name = "Serbia",
		OldID = "Serbia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SRB",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 43,
		award_by_name = {},
		flag = "FUI/Common/Flags/Serbia.png",
		flag_small = "MissionEditor/data/images/flags/Serbia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Serbia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SLOVAKIA = {
		Awards = {},
		InternationalName = "Slovakia",
		Name = "Slovakia",
		OldID = "Slovakia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SVK",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 44,
		award_by_name = {},
		flag = "FUI/Common/Flags/Slovakia.png",
		flag_small = "MissionEditor/data/images/flags/Slovakia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Slovakia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SLOVENIA = {
		Awards = {
			{
				countryID = 85,
				name = "Castni vojni znak",
				nativeName = "Castni vojni znak",
				picture = "Slovenia/awards/SLO-01.png",
				threshold = 200,
			},
		},
		InternationalName = "Slovenia",
		Name = "Slovenia",
		OldID = "Slovenia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Porocnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SVN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 85,
		award_by_name = {
			["Castni vojni znak"] = {
				countryID = 85,
				name = "Castni vojni znak",
				nativeName = "Castni vojni znak",
				picture = "Slovenia/awards/SLO-01.png",
				threshold = 200,
			},
			["Medalja za hrabrost"] = {
				countryID = 85,
				name = "Medalja za hrabrost",
				nativeName = "Medalja za hrabrost",
				picture = "Slovenia/awards/SLO-12.png",
				threshold = 7000,
			},
			["Medalja za ranjence"] = {
				countryID = 85,
				name = "Medalja za ranjence",
				nativeName = "Medalja za ranjence",
				picture = "Slovenia/awards/SLO-02.png",
				threshold = 600,
			},
			["Medalja za zasluge"] = {
				countryID = 85,
				name = "Medalja za zasluge",
				nativeName = "Medalja za zasluge",
				picture = "Slovenia/awards/SLO-07.png",
				threshold = 2600,
			},
			["Red Slovenske vojske"] = {
				countryID = 85,
				name = "Red Slovenske vojske",
				nativeName = "Red Slovenske vojske",
				picture = "Slovenia/awards/SLO-04.png",
				threshold = 1400,
			},
			["Red generala Maistra I.stopnje"] = {
				countryID = 85,
				name = "Red generala Maistra I.stopnje",
				nativeName = "Red generala Maistra I.stopnje",
				picture = "Slovenia/awards/SLO-03.png",
				threshold = 1000,
			},
			["Srebrna medalja Slovenske vojske"] = {
				countryID = 85,
				name = "Srebrna medalja Slovenske vojske",
				nativeName = "Srebrna medalja Slovenske vojske",
				picture = "Slovenia/awards/SLO-10.png",
				threshold = 5000,
			},
			["Srebrna medalja generala Maistra"] = {
				countryID = 85,
				name = "Srebrna medalja generala Maistra",
				nativeName = "Srebrna medalja generala Maistra",
				picture = "Slovenia/awards/SLO-08.png",
				threshold = 3000,
			},
			["Zlata medalja Slovenske vojske"] = {
				countryID = 85,
				name = "Zlata medalja Slovenske vojske",
				nativeName = "Zlata medalja Slovenske vojske",
				picture = "Slovenia/awards/SLO-11.png",
				threshold = 6000,
			},
			["Zlata medalja generala Maistra"] = {
				countryID = 85,
				name = "Zlata medalja generala Maistra",
				nativeName = "Zlata medalja generala Maistra",
				picture = "Slovenia/awards/SLO-09.png",
				threshold = 4000,
			},
			["Zlata medalja nacelnika generalstaba"] = {
				countryID = 85,
				name = "Zlata medalja nacelnika generalstaba",
				nativeName = "Zlata medalja nacelnika generalstaba",
				picture = "Slovenia/awards/SLO-06.png",
				threshold = 2200,
			},
			["Zlata medalja vojaku Slovenske vojske"] = {
				countryID = 85,
				name = "Zlata medalja vojaku Slovenske vojske",
				nativeName = "Zlata medalja vojaku Slovenske vojske",
				picture = "Slovenia/awards/SLO-05.png",
				threshold = 1800,
			},
		},
		flag = "FUI/Common/Flags/Slovenia.png",
		flag_small = "MissionEditor/data/images/flags/Slovenia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Stotnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Polkovnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "Nadporocnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Podpolkovnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Porocnik",
				pictureRect = {
					0,
				},
				stripes = "Slovenia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SOUTH_AFRICA = {
		Awards = {
			{
				countryID = 75,
				name = "Unitas Medal",
				nativeName = "Unitas Medal",
				picture = "South Africa/awards/Unitas_Medal.png",
				threshold = 400,
			},
		},
		InternationalName = "South Africa",
		Name = "South Africa",
		OldID = "South Africa",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "RSA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 75,
		award_by_name = {
			["Ad Astra Decoration"] = {
				countryID = 75,
				name = "Ad Astra Decoration",
				nativeName = "Ad Astra Decoration",
				picture = "South Africa/awards/Ad_Astra_Decoration.png",
				threshold = 1600,
			},
			["Air Force Cross"] = {
				countryID = 75,
				name = "Air Force Cross",
				nativeName = "Air Force Cross",
				picture = "South Africa/awards/Air_Force_Cross.png",
				threshold = 2400,
			},
			["Bronze Leopard Medal"] = {
				countryID = 75,
				name = "Bronze Leopard Medal",
				nativeName = "Bronze Leopard Medal",
				picture = "South Africa/awards/Bronze_Leopard_Medal.png",
				threshold = 3200,
			},
			["Bronze Protea Medal"] = {
				countryID = 75,
				name = "Bronze Protea Medal",
				nativeName = "Bronze Protea Medal",
				picture = "South Africa/awards/Bronze_Protea_Medal.png",
				threshold = 2000,
			},
			["General Service Medal"] = {
				countryID = 75,
				name = "General Service Medal",
				nativeName = "General Service Medal",
				picture = "South Africa/awards/General_Service_Medal.png",
				threshold = 800,
			},
			["Golden Leopard Medal"] = {
				countryID = 75,
				name = "Golden Leopard Medal",
				nativeName = "Golden Leopard Medal",
				picture = "South Africa/awards/Golden_Leopard_Medal.png",
				threshold = 7000,
			},
			["Golden Protea Medal"] = {
				countryID = 75,
				name = "Golden Protea Medal",
				nativeName = "Golden Protea Medal",
				picture = "South Africa/awards/Golden_Protea_Medal.png",
				threshold = 6500,
			},
			["Medal for Loyal Service"] = {
				countryID = 75,
				name = "Medal for Loyal Service",
				nativeName = "Medal for Loyal Service",
				picture = "South Africa/awards/Medal_for_Loyal_Service.png",
				threshold = 4000,
			},
			["Pro Merito Decoration"] = {
				countryID = 75,
				name = "Pro Merito Decoration",
				nativeName = "Pro Merito Decoration",
				picture = "South Africa/awards/Pro_Merito_Decoration.png",
				threshold = 6000,
			},
			["Pro Merito Medal"] = {
				countryID = 75,
				name = "Pro Merito Medal",
				nativeName = "Pro Merito Medal",
				picture = "South Africa/awards/Pro_Merito_Medal.png",
				threshold = 3600,
			},
			["Pro Patria Medal"] = {
				countryID = 75,
				name = "Pro Patria Medal",
				nativeName = "Pro Patria Medal",
				picture = "South Africa/awards/Pro_Patria_Medal.png",
				threshold = 4800,
			},
			["Pro Virtute Decoration"] = {
				countryID = 75,
				name = "Pro Virtute Decoration",
				nativeName = "Pro Virtute Decoration",
				picture = "South Africa/awards/Pro_Virtute_Decoration.png",
				threshold = 5600,
			},
			["Pro Virtute Medal"] = {
				countryID = 75,
				name = "Pro Virtute Medal",
				nativeName = "Pro Virtute Medal",
				picture = "South Africa/awards/Pro_Virtute_Medal.png",
				threshold = 1200,
			},
			["Silver Leopard Medal"] = {
				countryID = 75,
				name = "Silver Leopard Medal",
				nativeName = "Silver Leopard Medal",
				picture = "South Africa/awards/Silver_Leopard_Medal.png",
				threshold = 5200,
			},
			["Silver Protea Medal"] = {
				countryID = 75,
				name = "Silver Protea Medal",
				nativeName = "Silver Protea Medal",
				picture = "South Africa/awards/Silver_Protea_Medal.png",
				threshold = 4400,
			},
			["Southern Africa Medal"] = {
				countryID = 75,
				name = "Southern Africa Medal",
				nativeName = "Southern Africa Medal",
				picture = "South Africa/awards/Southern_Africa_Medal.png",
				threshold = 2800,
			},
			["Unitas Medal"] = {
				countryID = 75,
				name = "Unitas Medal",
				nativeName = "Unitas Medal",
				picture = "South Africa/awards/Unitas_Medal.png",
				threshold = 400,
			},
		},
		flag = "FUI/Common/Flags/South Africa.png",
		flag_small = "MissionEditor/data/images/flags/South Africa.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Africa/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SOUTH_KOREA = {
		Awards = {},
		InternationalName = "South Korea",
		Name = "South Korea",
		OldID = "South Korea",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "KOR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 45,
		award_by_name = {},
		flag = "FUI/Common/Flags/South Korea.png",
		flag_small = "MissionEditor/data/images/flags/South Korea.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Korea/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SOUTH_OSETIA = {
		Awards = {
			{
				countryID = 19,
				name = "Defender of the Fatherland",
				nativeName = "Defender of the Fatherland",
				picture = "South Ossetia/awards/SOS-01-Defenders_of_the_Fatherland.png",
				threshold = 1800,
			},
		},
		InternationalName = "South Ossetia",
		Name = "South Ossetia",
		OldID = "South Ossetia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "RSO",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Mi-24V",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {},
			},
			Ships = {
				Ship = {},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 19,
		award_by_name = {
			["Defender of the Fatherland"] = {
				countryID = 19,
				name = "Defender of the Fatherland",
				nativeName = "Defender of the Fatherland",
				picture = "South Ossetia/awards/SOS-01-Defenders_of_the_Fatherland.png",
				threshold = 1800,
			},
			Uatsamonga = {
				countryID = 19,
				name = "Uatsamonga",
				nativeName = "Hero of Osetia",
				picture = "South Ossetia/awards/SOS-02-Uatsamonga.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/South Ossetia.png",
		flag_small = "MissionEditor/data/images/flags/South Ossetia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "South Ossetia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SPAIN = {
		Awards = {
			{
				countryID = 9,
				name = "Cruz del Merito Aeronautico con distintivo azul",
				nativeName = "Cruz del Merito Aeronautico con distintivo azul",
				picture = "Spain/awards/SP-01-Aeronautical_Merit_Cross_with_Blue_Ribbon.png",
				threshold = 200,
			},
		},
		InternationalName = "Spain",
		Name = "Spain",
		OldID = "Spain",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SPN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 9,
		award_by_name = {
			["Cruz Laureada de San Fernando"] = {
				countryID = 9,
				name = "Cruz Laureada de San Fernando",
				nativeName = "Cruz Laureada de San Fernando",
				picture = "Spain/awards/SP-05-Laureate_Cross_of_Saint_Ferdinand.png",
				threshold = 3000,
			},
			["Cruz de Guerra"] = {
				countryID = 9,
				name = "Cruz de Guerra",
				nativeName = "Cruz de Guerra",
				picture = "Spain/awards/SP-03-War_Cross.png",
				threshold = 1500,
			},
			["Cruz del Merito Aeronautico con distintivo azul"] = {
				countryID = 9,
				name = "Cruz del Merito Aeronautico con distintivo azul",
				nativeName = "Cruz del Merito Aeronautico con distintivo azul",
				picture = "Spain/awards/SP-01-Aeronautical_Merit_Cross_with_Blue_Ribbon.png",
				threshold = 200,
			},
			["Cruz del Merito Aeronautico con distintivo rojo"] = {
				countryID = 9,
				name = "Cruz del Merito Aeronautico con distintivo rojo",
				nativeName = "Cruz del Merito Aeronautico con distintivo rojo",
				picture = "Spain/awards/SP-02-Aeronautical_Merit_Cross_with_Red_Ribbon.png",
				threshold = 800,
			},
			["Medalla Militar Individual"] = {
				countryID = 9,
				name = "Medalla Militar Individual",
				nativeName = "Medalla Militar Individual",
				picture = "Spain/awards/SP-04-Individual_Military_Medal.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/Spain.png",
		flag_small = "MissionEditor/data/images/flags/Spain.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Spain/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SUDAN = {
		Awards = {},
		InternationalName = "Sudan",
		Name = "Sudan",
		OldID = "Sudan",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SDN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 53,
		award_by_name = {},
		flag = "FUI/Common/Flags/Sudan.png",
		flag_small = "MissionEditor/data/images/flags/Sudan.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sudan/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SWEDEN = {
		Awards = {},
		InternationalName = "Sweden",
		Name = "Sweden",
		OldID = "Sweden",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SWE",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 46,
		award_by_name = {},
		flag = "FUI/Common/Flags/Sweden.png",
		flag_small = "MissionEditor/data/images/flags/Sweden.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Sweden/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SWITZERLAND = {
		Awards = {
			{
				countryID = 22,
				name = "90 Diensttage",
				nativeName = "90 Diensttage",
				picture = "Switzerland/awards/CH-01-90Diensttage.png",
				threshold = 200,
			},
		},
		InternationalName = "Switzerland",
		Name = "Switzerland",
		OldID = "Switzerland",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SUI",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 22,
		award_by_name = {
			["170 Diensttage"] = {
				countryID = 22,
				name = "170 Diensttage",
				nativeName = "170 Diensttage",
				picture = "Switzerland/awards/CH-02-170Diensttage.png",
				threshold = 400,
			},
			["250 Diensttage"] = {
				countryID = 22,
				name = "250 Diensttage",
				nativeName = "250 Diensttage",
				picture = "Switzerland/awards/CH-03-250Diensttage.png",
				threshold = 700,
			},
			["350 Diensttage"] = {
				countryID = 22,
				name = "350 Diensttage",
				nativeName = "350 Diensttage",
				picture = "Switzerland/awards/CH-04-350Diensttage.png",
				threshold = 1000,
			},
			["450 Diensttage"] = {
				countryID = 22,
				name = "450 Diensttage",
				nativeName = "450 Diensttage",
				picture = "Switzerland/awards/CH-05-450Diensttage.png",
				threshold = 1300,
			},
			["550 Diensttage"] = {
				countryID = 22,
				name = "550 Diensttage",
				nativeName = "550 Diensttage",
				picture = "Switzerland/awards/CH-06-550Diensttage.png",
				threshold = 1600,
			},
			["650 Diensttage"] = {
				countryID = 22,
				name = "650 Diensttage",
				nativeName = "650 Diensttage",
				picture = "Switzerland/awards/CH-07-650Diensttage.png",
				threshold = 1900,
			},
			["750 Diensttage"] = {
				countryID = 22,
				name = "750 Diensttage",
				nativeName = "750 Diensttage",
				picture = "Switzerland/awards/CH-08-750Diensttage.png",
				threshold = 2200,
			},
			["850 Diensttage"] = {
				countryID = 22,
				name = "850 Diensttage",
				nativeName = "850 Diensttage",
				picture = "Switzerland/awards/CH-09-850Diensttage.png",
				threshold = 2500,
			},
			["90 Diensttage"] = {
				countryID = 22,
				name = "90 Diensttage",
				nativeName = "90 Diensttage",
				picture = "Switzerland/awards/CH-01-90Diensttage.png",
				threshold = 200,
			},
			["950 Diensttage"] = {
				countryID = 22,
				name = "950 Diensttage",
				nativeName = "950 Diensttage",
				picture = "Switzerland/awards/CH-10-950Diensttage.png",
				threshold = 2700,
			},
			["Lange Ausland-Abkommandierung"] = {
				countryID = 22,
				name = "Lange Ausland-Abkommandierung",
				nativeName = "Lange Ausland-Abkommandierung",
				picture = "Switzerland/awards/CH-11-LangeAuslandAbkommandierung.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/Switzerland.png",
		flag_small = "MissionEditor/data/images/flags/Switzerland.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Switzerland/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	SYRIA = {
		Awards = {},
		InternationalName = "Syria",
		Name = "Syria",
		OldID = "Syria",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SYR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 47,
		award_by_name = {},
		flag = "FUI/Common/Flags/Syria.png",
		flag_small = "MissionEditor/data/images/flags/Syria.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Syria/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	THAILAND = {
		Awards = {},
		InternationalName = "Thailand",
		Name = "Thailand",
		OldID = "Thailand",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "THA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 52,
		award_by_name = {},
		flag = "FUI/Common/Flags/Thailand.png",
		flag_small = "MissionEditor/data/images/flags/Thailand.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Thailand/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	THE_NETHERLANDS = {
		Awards = {
			{
				countryID = 10,
				name = "Aviators Cross",
				nativeName = "Aviators Cross",
				picture = "The Netherlands/awards/NED-01-Aviators_Cross.png",
				threshold = 200,
			},
		},
		InternationalName = "The Netherlands",
		Name = "The Netherlands",
		OldID = "The Netherlands",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "NETH",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 10,
		award_by_name = {
			["Aviators Cross"] = {
				countryID = 10,
				name = "Aviators Cross",
				nativeName = "Aviators Cross",
				picture = "The Netherlands/awards/NED-01-Aviators_Cross.png",
				threshold = 200,
			},
			["Hasselt Cross"] = {
				countryID = 10,
				name = "Hasselt Cross",
				nativeName = "Hasselt Cross",
				picture = "The Netherlands/awards/NED-02-Hasselt_Cross.png",
				threshold = 600,
			},
			["Lion III Class"] = {
				countryID = 10,
				name = "Lion III Class",
				nativeName = "Lion III Class",
				picture = "The Netherlands/awards/NED-03-Lion_III_Class.png",
				threshold = 1000,
			},
			["Long Service Decoration Bronze"] = {
				countryID = 10,
				name = "Long Service Decoration Bronze",
				nativeName = "Long Service Decoration Bronze",
				picture = "The Netherlands/awards/NED-04-Long_Service_Decoration_Bronze.png",
				threshold = 1400,
			},
			["Long Service Decoration Silver"] = {
				countryID = 10,
				name = "Long Service Decoration Silver",
				nativeName = "Long Service Decoration Silver",
				picture = "The Netherlands/awards/NED-05-Long_Service_Decoration_Silver.png",
				threshold = 1800,
			},
			["Military Order of William Knight"] = {
				countryID = 10,
				name = "Military Order of William Knight",
				nativeName = "Military Order of William Knight",
				picture = "The Netherlands/awards/NED-06-Military_Order_of_William_Knight.png",
				threshold = 2200,
			},
			["Order of the House of Nassau"] = {
				countryID = 10,
				name = "Order of the House of Nassau",
				nativeName = "Order of the House of Nassau",
				picture = "The Netherlands/awards/NED-07-Order_of_the_House_of_Nassau.png",
				threshold = 2600,
			},
			["Order of the House of Nassau-2"] = {
				countryID = 10,
				name = "Order of the House of Nassau-2",
				nativeName = "Order of the House of Nassau-2",
				picture = "The Netherlands/awards/NED-08-Order_of_the_House_of_Nassau-2.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/The Netherlands.png",
		flag_small = "MissionEditor/data/images/flags/The Netherlands.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "The Netherlands/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	THIRDREICH = {
		Awards = {},
		InternationalName = "Third Reich",
		Name = "Third Reich",
		OldID = "Third Reich",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "NZG",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 66,
		award_by_name = {},
		flag = "FUI/Common/Flags/Third Reich.png",
		flag_small = "MissionEditor/data/images/flags/Third Reich.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Third Reich/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	TUNISIA = {
		Awards = {},
		InternationalName = "Tunisia",
		Name = "Tunisia",
		OldID = "Tunisia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "TUN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 51,
		award_by_name = {},
		flag = "FUI/Common/Flags/Tunisia.png",
		flag_small = "MissionEditor/data/images/flags/Tunisia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Tunisia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	TURKEY = {
		Awards = {
			{
				countryID = 3,
				name = "Liakat Medal",
				nativeName = "Liakat Medal",
				picture = "Turkey/awards/TUR-01-Liakat_Medal.png",
				threshold = 200,
			},
		},
		InternationalName = "Turkey",
		Name = "Turkey",
		OldID = "Turkey",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "TUR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 3,
		award_by_name = {
			["Liakat Medal"] = {
				countryID = 3,
				name = "Liakat Medal",
				nativeName = "Liakat Medal",
				picture = "Turkey/awards/TUR-01-Liakat_Medal.png",
				threshold = 200,
			},
			["Medal of Honour"] = {
				countryID = 3,
				name = "Medal of Honour",
				nativeName = "Medal of Honour",
				picture = "Turkey/awards/TUR-06-Honour_Medal.png",
				threshold = 3000,
			},
			["Service and Praise Medal"] = {
				countryID = 3,
				name = "Service and Praise Medal",
				nativeName = "Service and Praise Medal",
				picture = "Turkey/awards/TUR-05-Service_and_Praise_Medal.png",
				threshold = 2400,
			},
			["Success Medal"] = {
				countryID = 3,
				name = "Success Medal",
				nativeName = "Success Medal",
				picture = "Turkey/awards/TUR-02-Succes_Medal.png",
				threshold = 600,
			},
			["Superior Braveness Medal"] = {
				countryID = 3,
				name = "Superior Braveness Medal",
				nativeName = "Superior Braveness Medal",
				picture = "Turkey/awards/TUR-04-Superior_Braveness_Medal.png",
				threshold = 1800,
			},
			["Superior Service Medal"] = {
				countryID = 3,
				name = "Superior Service Medal",
				nativeName = "Superior Service Medal",
				picture = "Turkey/awards/TUR-03-Superior_Service.png",
				threshold = 1200,
			},
		},
		flag = "FUI/Common/Flags/Turkey.png",
		flag_small = "MissionEditor/data/images/flags/Turkey.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Turkey/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	UK = {
		Awards = {
			{
				countryID = 4,
				name = "British Empire Medal",
				nativeName = "British Empire Medal",
				picture = "UK/awards/UK-01-British_Empire_Medal.png",
				threshold = 200,
			},
		},
		InternationalName = "UK",
		Name = "UK",
		OldID = "UK",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "UK",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 4,
		award_by_name = {
			["Air Force Cross"] = {
				countryID = 4,
				name = "Air Force Cross",
				nativeName = "Air Force Cross",
				picture = "UK/awards/UK-06-Air_Force_Cross.png",
				threshold = 2200,
			},
			["Air Force Medal"] = {
				countryID = 4,
				name = "Air Force Medal",
				nativeName = "Air Force Medal",
				picture = "UK/awards/UK-02-Air_Force_Medal.png",
				threshold = 600,
			},
			["British Empire Medal"] = {
				countryID = 4,
				name = "British Empire Medal",
				nativeName = "British Empire Medal",
				picture = "UK/awards/UK-01-British_Empire_Medal.png",
				threshold = 200,
			},
			["Distinguished Conduct Medal"] = {
				countryID = 4,
				name = "Distinguished Conduct Medal",
				nativeName = "Distinguished Conduct Medal",
				picture = "UK/awards/UK-05-Distiguished_Conduct_Medal.png",
				threshold = 1800,
			},
			["Distinguished Flying Cross"] = {
				countryID = 4,
				name = "Distinguished Flying Cross",
				nativeName = "Distinguished Flying Cross",
				picture = "UK/awards/UK-07-Distinguished_Flying_Cross.png",
				threshold = 2600,
			},
			["Distinguished Flying Medal"] = {
				countryID = 4,
				name = "Distinguished Flying Medal",
				nativeName = "Distinguished Flying Medal",
				picture = "UK/awards/UK-03-Distinguished_Flying_Medal.png",
				threshold = 1000,
			},
			["Military Cross"] = {
				countryID = 4,
				name = "Military Cross",
				nativeName = "Military Cross",
				picture = "UK/awards/UK-08-Military_Cross.png",
				threshold = 3000,
			},
			["Military Medal"] = {
				countryID = 4,
				name = "Military Medal",
				nativeName = "Military Medal",
				picture = "UK/awards/UK-04-Military_Medal.png",
				threshold = 1400,
			},
		},
		flag = "FUI/Common/Flags/UK.png",
		flag_small = "MissionEditor/data/images/flags/UK.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UK/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	UKRAINE = {
		Awards = {
			{
				countryID = 1,
				name = "Medal \"Zakhystnyku Vitchyzny\"",
				nativeName = "Medal \"Zakhystnyku Vitchyzny\"",
				picture = "Ukraine/awards/UKR-01-ForDefenderOfFatherland.png",
				threshold = 200,
			},
		},
		InternationalName = "Ukraine",
		Name = "Ukraine",
		OldID = "Ukraine",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "UKR",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 1,
		award_by_name = {
			["Medal \"Za Viyskovu Sluzhbu\""] = {
				countryID = 1,
				name = "Medal \"Za Viyskovu Sluzhbu\"",
				nativeName = "Medal \"Za Viyskovu Sluzhbu\"",
				picture = "Ukraine/awards/UKR-06-ForMilitaryService.png",
				threshold = 2200,
			},
			["Medal \"Zakhystnyku Vitchyzny\""] = {
				countryID = 1,
				name = "Medal \"Zakhystnyku Vitchyzny\"",
				nativeName = "Medal \"Zakhystnyku Vitchyzny\"",
				picture = "Ukraine/awards/UKR-01-ForDefenderOfFatherland.png",
				threshold = 200,
			},
			["Orden \"Za Muzhnist\""] = {
				countryID = 1,
				name = "Orden \"Za Muzhnist\"",
				nativeName = "Orden \"Za Muzhnist\"",
				picture = "Ukraine/awards/UKR-07-OrderForCourage.png",
				threshold = 2600,
			},
			["Orden \"Za Zaslugy I\""] = {
				countryID = 1,
				name = "Orden \"Za Zaslugy I\"",
				nativeName = "Orden \"Za Zaslugy I\"",
				picture = "Ukraine/awards/UKR-04-ForMerit-I.png",
				threshold = 1400,
			},
			["Orden \"Za Zaslugy II\""] = {
				countryID = 1,
				name = "Orden \"Za Zaslugy II\"",
				nativeName = "Orden \"Za Zaslugy II\"",
				picture = "Ukraine/awards/UKR-03-ForMerit-II.png",
				threshold = 1000,
			},
			["Orden \"Za Zaslugy III\""] = {
				countryID = 1,
				name = "Orden \"Za Zaslugy III\"",
				nativeName = "Orden \"Za Zaslugy III\"",
				picture = "Ukraine/awards/UKR-02-ForMerit-III.png",
				threshold = 600,
			},
			["Zirka \"Za Zaslugy\""] = {
				countryID = 1,
				name = "Zirka \"Za Zaslugy\"",
				nativeName = "Zirka \"Za Zaslugy\"",
				picture = "Ukraine/awards/UKR-05-ForMerit-Star.png",
				threshold = 1800,
			},
			["Zolota Zirka"] = {
				countryID = 1,
				name = "Zolota Zirka",
				nativeName = "Zolota Zirka",
				picture = "Ukraine/awards/UKR-08-GoldStar.png",
				threshold = 3000,
			},
		},
		flag = "FUI/Common/Flags/Ukraine.png",
		flag_small = "MissionEditor/data/images/flags/Ukraine.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Ukraine/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	UNITED_ARAB_EMIRATES = {
		Awards = {},
		InternationalName = "United Arab Emirates",
		Name = "United Arab Emirates",
		OldID = "United Arab Emirates",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "ARE",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 74,
		award_by_name = {},
		flag = "FUI/Common/Flags/United Arab Emirates.png",
		flag_small = "MissionEditor/data/images/flags/United Arab Emirates.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "United Arab Emirates/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	UN_PEACEKEEPERS = {
		Awards = {},
		InternationalName = "UN",
		Name = "United Nations Peacekeepers",
		OldID = "UN",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "UN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 82,
		award_by_name = {},
		flag = "FUI/Common/Flags/UN.png",
		flag_small = "MissionEditor/data/images/flags/UN.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "UN/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	USA = {
		Awards = {
			{
				countryID = 2,
				name = "Air Medal",
				nativeName = "Air Medal",
				picture = "USA/awards/US-01-AirMedal.png",
				threshold = 200,
			},
		},
		InternationalName = "USA",
		Name = "USA",
		OldID = "USA",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "USA",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 2,
		award_by_name = {
			["Air Force Cross"] = {
				countryID = 2,
				name = "Air Force Cross",
				nativeName = "Air Force Cross",
				picture = "USA/awards/US-07-AirForceCross.png",
				threshold = 2600,
			},
			["Air Medal"] = {
				countryID = 2,
				name = "Air Medal",
				nativeName = "Air Medal",
				picture = "USA/awards/US-01-AirMedal.png",
				threshold = 200,
			},
			["Airmans Medal"] = {
				countryID = 2,
				name = "Airmans Medal",
				nativeName = "Airmans Medal",
				picture = "USA/awards/US-04-AirmansMedal.png",
				threshold = 1400,
			},
			["Bronze Star"] = {
				countryID = 2,
				name = "Bronze Star",
				nativeName = "Bronze Star",
				picture = "USA/awards/US-03-BronzeStar.png",
				threshold = 1000,
			},
			["Distinguished Flying Cross"] = {
				countryID = 2,
				name = "Distinguished Flying Cross",
				nativeName = "Distinguished Flying Cross",
				picture = "USA/awards/US-05-DistinguishedFlyingCross.png",
				threshold = 1800,
			},
			["Medal of Honor"] = {
				countryID = 2,
				name = "Medal of Honor",
				nativeName = "Medal of Honor",
				picture = "USA/awards/US-08-AirForceMedalOfHonour.png",
				threshold = 3000,
			},
			["Purple Heart"] = {
				countryID = 2,
				name = "Purple Heart",
				nativeName = "Purple Heart",
				picture = "USA/awards/US-02-PurpleHeart.png",
				threshold = 600,
			},
			["Silver Star"] = {
				countryID = 2,
				name = "Silver Star",
				nativeName = "Silver Star",
				picture = "USA/awards/US-06-SilverStar.png",
				threshold = 2200,
			},
		},
		flag = "FUI/Common/Flags/USA.png",
		flag_small = "MissionEditor/data/images/flags/USA.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USA/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	USSR = {
		Awards = {},
		InternationalName = "USSR",
		Name = "USSR",
		OldID = "USSR",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "SUN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 68,
		award_by_name = {},
		flag = "FUI/Common/Flags/USSR.png",
		flag_small = "MissionEditor/data/images/flags/USSR.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "USSR/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	VENEZUELA = {
		Awards = {},
		InternationalName = "Venezuela",
		Name = "Venezuela",
		OldID = "Venezuela",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "VEN",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 50,
		award_by_name = {},
		flag = "FUI/Common/Flags/Venezuela.png",
		flag_small = "MissionEditor/data/images/flags/Venezuela.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Venezuela/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	VIETNAM = {
		Awards = {},
		InternationalName = "Vietnam",
		Name = "Vietnam",
		OldID = "Vietnam",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "VNM",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 49,
		award_by_name = {},
		flag = "FUI/Common/Flags/Vietnam.png",
		flag_small = "MissionEditor/data/images/flags/Vietnam.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Vietnam/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	YEMEN = {
		Awards = {},
		InternationalName = "Yemen",
		Name = "Yemen",
		OldID = "Yemen",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "YEM",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 48,
		award_by_name = {},
		flag = "FUI/Common/Flags/Yemen.png",
		flag_small = "MissionEditor/data/images/flags/Yemen.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yemen/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
	YUGOSLAVIA = {
		Awards = {},
		InternationalName = "Yugoslavia",
		Name = "Yugoslavia",
		OldID = "Yugoslavia",
		Ranks = {
			{
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 0,
			},
		},
		ShortName = "YUG",
		Troops = {},
		Units = {
			ADEquipments = {
				ADEquipment = {},
			},
			Animals = {
				Animal = {},
			},
			Cargos = {
				Cargo = {
					{
						Name = "uh1h_cargo",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Cars = {
				Car = {
					{
						Name = "Bunker",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Effects = {
				Effect = {
					{
						Name = "big_smoke",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Fortifications = {
				Fortification = {
					{
						Name = ".Command Center",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			GrassAirfields = {
				GrassAirfield = {
					{
						Name = "GrassAirfield",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Helicopters = {
				Helicopter = {
					{
						Name = "Ka-50",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Heliports = {
				Heliport = {
					{
						Name = "FARP",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			LTAvehicles = {
				LTAvehicle = {},
			},
			Personnel = {
				Personnel = {},
			},
			Planes = {
				Plane = {
					{
						Name = "A-10C",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			Ships = {
				Ship = {
					{
						Name = "speedboat",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
			WWIIstructures = {
				WWIIstructure = {},
			},
			Warehouses = {
				Warehouse = {
					{
						Name = "Warehouse",
						in_service = 0,
						out_of_service = 40000,
					},
				},
			},
		},
		WorldID = 67,
		award_by_name = {},
		flag = "FUI/Common/Flags/Yugoslavia.png",
		flag_small = "MissionEditor/data/images/flags/Yugoslavia.png",
		rank_by_name = {
			Captain = {
				name = "Captain",
				nativeName = "Captain",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 30,
			},
			Colonel = {
				name = "Colonel",
				nativeName = "Colonel",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 240,
			},
			["First lieutenant"] = {
				name = "First lieutenant",
				nativeName = "First lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 15,
			},
			["Lieutenant colonel"] = {
				name = "Lieutenant colonel",
				nativeName = "Lieutenant colonel",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 120,
			},
			Major = {
				name = "Major",
				nativeName = "Major",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 60,
			},
			["Second lieutenant"] = {
				name = "Second lieutenant",
				nativeName = "Second lieutenant",
				pictureRect = {
					0,
				},
				stripes = "Yugoslavia/stripes.png",
				threshold = 0,
			},
		},
		troop_by_name = {},
	},
}

--- The same records keyed by numeric country id, sharing the tables
--- held in `M.by_country`.
M.by_idx = {}
for id, name in pairs(M.names) do
	M.by_idx[id] = M.by_country[name]
end

return M
