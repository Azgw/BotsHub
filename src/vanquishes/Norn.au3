#CS ===========================================================================
; Author: An anonymous fan of Dhuum
; Contributor: Gahais
; Copyright 2025 caustic-kronos
;
; Licensed under the Apache License, Version 2.0 (the 'License');
; you may not use this file except in compliance with the License.
; You may obtain a copy of the License at
; http://www.apache.org/licenses/LICENSE-2.0
;
; Unless required by applicable law or agreed to in writing, software
; distributed under the License is distributed on an 'AS IS' BASIS,
; WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
; See the License for the specific language governing permissions and
; limitations under the License.
#CE ===========================================================================

#include-once
#include '../../lib/GWA2_ID_Maps.au3'
#include '../../lib/GWA2_ID.au3'
#include '../../lib/GWA2.au3'
#include '../../lib/Utils-Agents.au3'
#include '../../lib/Utils-Console.au3'
#include '../../lib/Utils-Storage.au3'
#include '../../lib/Utils.au3'

; ==== Constants ====
Global Const $NORN_FARM_INFORMATIONS = 'Norn title farm, bring solid heroes composition'
; Average duration ~ 45m
Global Const $NORN_FARM_DURATION = 45 * 60 * 1000

Global $norn_farm_setup = False


;~ Main loop for the norn faction farm
Func NornTitleFarm()
	If Not $norn_farm_setup Then NornTitleFarmSetup()

	GoToVarajarFells()
	AdlibRegister('TrackPartyStatus', 10000)
	Local $result = VanquishVarajarFells2()
	AdlibUnRegister('TrackPartyStatus')
	Return $result
EndFunc


Func NornTitleFarmSetup()
	Info('Setting up farm')
	TravelToOutpost($ID_OLAFSTEAD, $district_name)
	SetDisplayedTitle($ID_NORN_TITLE)
	SwitchMode($ID_HARD_MODE)
	$norn_farm_setup = True
	Info('Preparations complete')
	Return $SUCCESS
EndFunc


;~ Move out of outpost into the Varajar Fells
Func GoToVarajarFells()
	TravelToOutpost($ID_OLAFSTEAD, $district_name)
	While GetMapID() <> $ID_VARAJAR_FELLS
		Info('Moving to the Varajar Fells')
		MoveTo(222, 756)
		Move(-1435, 1217)
		RandomSleep(5000)
		WaitMapLoading($ID_VARAJAR_FELLS, 10000, 2000)
	WEnd
EndFunc


;~ Cleaning Varajar Fells function
Func VanquishVarajarFells()
	If GetMapID() <> $ID_VARAJAR_FELLS Then Return $FAIL

	If IsHardmodeEnabled() Then UseConset()
	UseSummoningStone()
	; 43 groups to vanquish + 6 movements
	Local Static $foes[][] = [ _
		_ ; blessing
		[-5278,		-5771,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-5456,		-7921,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-8793,		-5837,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-14092,	-9662,	'Vaettir and Berserker',	$WIDE_PLAYER_AGGRO_RANGE	], _
		[-17260,	-7906,	'Vaettir and Berserker',	$WIDE_PLAYER_AGGRO_RANGE	], _
		[-21964,	-12877,	'Jotun',					$RANGE_SPIRIT				], _
		_ ; blessing
		[-22275,	-12462,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[-21671,	-2163,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-19592,	772,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-13795,	-751,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-17012,	-5376,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[-8351,		-2633,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-4362,		-1610,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[-4316,		4033,	'Lake',						$WIDE_PLAYER_AGGRO_RANGE	], _
		[-8809,		5639,	'Lake',						$WIDE_PLAYER_AGGRO_RANGE	], _
		[-14916,	2475,	'Lake',						$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[-16051,	6492,	'Elemental',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-16934,	11145,	'Elemental',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[-19378,	14555,	'Elemental',				$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[-15932,	9386,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[-13777,	8097,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[-4729,		15385,	'Lake',						$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[-1810,		4679,	'Modniir',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[-6911,		5240,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[-15471,	6384,	'Boss',						$WIDE_PLAYER_AGGRO_RANGE	], _
		[-411,		5874,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[2859,		3982,	'Modniir',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[4909,		-4259,	'Ice Imp',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[7514,		-6587,	'Ice Imp',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[3800,		-6182,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[7755,		-11467,	'Berserker',				$WIDE_PLAYER_AGGRO_RANGE	], _
		[15403,		-4243,	'Elementals and Griffins',	$WIDE_PLAYER_AGGRO_RANGE	], _
		[21597,		-6798,	'Elementals and Griffins',	$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[22883,		-4248,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[18606,		-1894,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[14969,		-4048,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[13599,		-7339,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[10056,		-4967,	'Ice Imp',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[10147,		-1630,	'Ice Imp',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[8963,		4043,	'Ice Imp',					$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[15576,		7156,	'',							$WIDE_PLAYER_AGGRO_RANGE	], _
		[22838,		7914,	'Berserker',				$RANGE_SPIRIT				], _
		_ ; blessing
		[18067,		8766,	'Moving',					$WIDE_PLAYER_AGGRO_RANGE	], _
		[13311,		11917,	'Modniir and Elemental',	$WIDE_PLAYER_AGGRO_RANGE	], _
		_ ; blessing
		[11126,		10443,	'Modniir and Elemental',	$WIDE_PLAYER_AGGRO_RANGE	], _
		[5575,		4696,	'Modniir and Elemental',	$RANGE_SPIRIT				], _
		[-503,		9182,	'Modniir and Elemental',	$WIDE_PLAYER_AGGRO_RANGE	], _
		[1582,		15275,	'Modniir and Elemental',	$RANGE_SPIRIT				], _
		[7857,		10409,	'Modniir and Elemental',	$RANGE_SPIRIT				] _
	]

	MoveTo(-2484, 118)
	MoveTo(-3059, -419)
	MoveTo(-3301, -2008)
	MoveTo(-2034, -4512)

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-2034, -4512))
	Sleep(1000)
	Dialog(0x84)
	Sleep(1000)

	For $i = 0 To 5
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-25274, -11970))
	Sleep(1000)

	For $i = 6 To 10
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-12071, -4274))
	Sleep(1000)

	For $i = 11 To 15
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-11282, 5466))
	Sleep(1000)

	For $i = 16 To 18
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-22751, 14163))
	Sleep(1000)

	For $i = 19 To 21
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-2290, 14879))
	Sleep(1000)

	For $i = 22 To 32
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(24522, -6532))
	Sleep(1000)

	For $i = 33 To 39
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(8963, 4043))
	Sleep(1000)

	For $i = 40 To 41
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(22961, 12757))
	Sleep(1000)

	For $i = 42 To 43
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(13714, 14520))
	Sleep(1000)

	For $i = 44 To 48
		If CheckStuck($foes[$i][2], 1.5 * $NORN_FARM_DURATION) == $FAIL Then Return $FAIL
		If MoveAggroAndKillInRange($foes[$i][0], $foes[$i][1], $foes[$i][2], $foes[$i][3]) == $FAIL Then Return $FAIL
	Next

	If Not GetAreaVanquished() Then
		Error('The map has not been completely vanquished.')
		Return $FAIL
	Else
		Info('Map has been fully vanquished.')
		Return $SUCCESS
	EndIf
EndFunc

;~ Cleaning Varajar Fells function
Func VanquishVarajarFells2()
	If GetMapID() <> $ID_VARAJAR_FELLS Then Return $FAIL

	Local $vqrange = 1450

	Local $aWaypoints[203][4] = [ _
		[-2252, 831, " ", $vqrange], _
		[-3431, -1454, " ", $vqrange], _
		[-2561, -3567, " ", $vqrange], _
		[-3817, -4684, " ", $vqrange], _
		[-1964, -4524, "shrine", $vqrange], _
		[463, -5546, " ", $vqrange], _
		[2643, -6910, " ", $vqrange], _
		[3786, -9135, " ", $vqrange], _
		[6254, -9833, " ", $vqrange], _
		[7788, -11983, " ", $vqrange], _
		[8458, -12917, " ", $vqrange], _
		[10102, -10877, " ", $vqrange], _
		[12086, -12056, " ", $vqrange], _
		[13088, -9706, " ", $vqrange], _
		[15186, -8281, " ", $vqrange], _
		[17648, -7471, " ", $vqrange], _
		[20124, -7889, " ", $vqrange], _
		[19353, -9023, " ", $vqrange], _
		[21074, -7163, " ", $vqrange], _
		[23628, -6624, " ", $vqrange], _
		[24511, -6521, "shrine", $vqrange], _
		[23974, -4002, " ", $vqrange], _
		[23024, -4734, " ", $vqrange], _
		[23333, -6403, " ", $vqrange], _
		[22080, -5842, " ", $vqrange], _
		[22124, -6600, " ", $vqrange], _
		[20024, -6615, " ", $vqrange], _
		[21440, -5185, " ", $vqrange], _
		[19944, -3510, " ", $vqrange], _
		[18136, -5284, " ", $vqrange], _
		[15988, -6584, " ", $vqrange], _
		[14860, -4241, " ", $vqrange], _
		[17455, -4449, " ", $vqrange], _
		[20020, -3931, " ", $vqrange], _
		[22205, -5153, " ", $vqrange], _
		[21412, -3227, " ", $vqrange], _
		[20614, -853, " ", $vqrange], _
		[22952, 45, " ", $vqrange], _
		[25187, 1235, " ", $vqrange], _
		[23383, 1879, " ", $vqrange], _
		[20854, 2143, " ", $vqrange], _
		[22608, 4098, " ", $vqrange], _
		[24221, 5654, " ", $vqrange], _
		[22391, 7502, " ", $vqrange], _
		[22357, 7537, " ", $vqrange], _
		[24726, 8481, " ", $vqrange], _
		[25105, 11093, " ", $vqrange], _
		[24861, 13622, " ", $vqrange], _
		[25431, 16045, " ", $vqrange], _
		[22974, 15408, " ", $vqrange], _
		[22893, 12860, "shrine", $vqrange], _
		[20523, 11757, " ", $vqrange], _
		[21162, 9264, " ", $vqrange], _
		[20393, 6846, " ", $vqrange], _
		[19043, 4675, " ", $vqrange], _
		[17817, 4140, " ", $vqrange], _
		[16780, 6433, " ", $vqrange], _
		[17531, 8842, " ", $vqrange], _
		[14947, 8711, " ", $vqrange], _
		[15118, 11241, " ", $vqrange], _
		[15382, 13823, " ", $vqrange], _
		[14566, 16224, " ", $vqrange], _
		[13705, 14651, "shrine", $vqrange], _
		[11205, 14586, " ", $vqrange], _
		[8769, 13864, " ", $vqrange], _
		[11047, 12752, " ", $vqrange], _
		[11271, 10139, " ", $vqrange], _
		[11812, 7678, " ", $vqrange], _
		[13488, 5657, " ", $vqrange], _
		[13139, 3700, " ", $vqrange], _
		[11723, 5892, " ", $vqrange], _
		[11153, 8407, " ", $vqrange], _
		[9116, 10063, " ", $vqrange], _
		[6934, 11366, " ", $vqrange], _
		[7333, 8887, " ", $vqrange], _
		[8607, 6645, " ", $vqrange], _
		[10544, 4906, " ", $vqrange], _
		[9438, 3833, "shrine", $vqrange], _
		[7164, 5019, " ", $vqrange], _
		[7596, 2504, " ", $vqrange], _
		[9071, 474, " ", $vqrange], _
		[10120, -1920, " ", $vqrange], _
		[11114, -4226, " ", $vqrange], _
		[11756, -6781, " ", $vqrange], _
		[9664, -5403, " ", $vqrange], _
		[10776, -7681, " ", $vqrange], _
		[10990, -10220, " ", $vqrange], _
		[8788, -9006, " ", $vqrange], _
		[7046, -7181, " ", $vqrange], _
		[4863, -5720, " ", $vqrange], _
		[4480, -3197, " ", $vqrange], _
		[4658, -697, " ", $vqrange], _
		[6347, 1326, " ", $vqrange], _
		[4363, 2977, " ", $vqrange], _
		[2403, 4564, " ", $vqrange], _
		[4357, 6233, " ", $vqrange], _
		[5908, 8272, " ", $vqrange], _
		[5019, 10680, " ", $vqrange], _
		[4441, 13189, " ", $vqrange], _
		[3257, 15558, " ", $vqrange], _
		[790, 16125, " ", $vqrange], _
		[-1718, 16275, " ", $vqrange], _
		[-864, 13829, " ", $vqrange], _
		[-2125, 14818, "shrine", $vqrange], _
		[153, 13520, " ", $vqrange], _
		[1513, 11334, " ", $vqrange], _
		[-294, 9549, " ", $vqrange], _
		[490, 7157, " ", $vqrange], _
		[1691, 4930, " ", $vqrange], _
		[-812, 4937, " ", $vqrange], _
		[-2751, 3277, " ", $vqrange], _
		[-4020, 984, " ", $vqrange], _
		[-3915, 3563, " ", $vqrange], _
		[-3681, 6082, " ", $vqrange], _
		[-2916, 8534, " ", $vqrange], _
		[-1995, 10968, " ", $vqrange], _
		[-2167, 13488, " ", $vqrange], _
		[-3886, 15361, " ", $vqrange], _
		[-6173, 14166, " ", $vqrange], _
		[-7966, 12238, " ", $vqrange], _
		[-6246, 10333, " ", $vqrange], _
		[-3964, 11490, " ", $vqrange], _
		[-1573, 10592, " ", $vqrange], _
		[-4065, 9810, " ", $vqrange], _
		[-6564, 9452, " ", $vqrange], _
		[-5701, 11947, " ", $vqrange], _
		[-8258, 11649, " ", $vqrange], _
		[-10495, 10322, " ", $vqrange], _
		[-9806, 7879, " ", $vqrange], _
		[-7300, 7544, " ", $vqrange], _
		[-5911, 5341, " ", $vqrange], _
		[-8468, 4756, " ", $vqrange], _
		[-11011, 4577, " ", $vqrange], _
		[-11229, 5406, "shrine", $vqrange], _
		[-13710, 5827, " ", $vqrange], _
		[-16334, 6078, " ", $vqrange], _
		[-15514, 8449, " ", $vqrange], _
		[-16642, 10784, " ", $vqrange], _
		[-19275, 10747, " ", $vqrange], _
		[-21497, 11989, " ", $vqrange], _
		[-22800, 14160, "shrine", $vqrange], _
		[-24303, 15423, " ", $vqrange], _
		[-21833, 14982, " ", $vqrange], _
		[-19333, 14449, " ", $vqrange], _
		[-17632, 15301, " ", $vqrange], _
		[-18443, 12799, " ", $vqrange], _
		[-16490, 13698, " ", $vqrange], _
		[-16493, 11158, " ", $vqrange], _
		[-15388, 8833, " ", $vqrange], _
		[-12852, 8998, " ", $vqrange], _
		[-12444, 6422, " ", $vqrange], _
		[-12600, 3910, " ", $vqrange], _
		[-14551, 2233, " ", $vqrange], _
		[-17073, 2662, " ", $vqrange], _
		[-19537, 1998, " ", $vqrange], _
		[-21627, 522, " ", $vqrange], _
		[-19887, 2336, " ", $vqrange], _
		[-17571, 1307, " ", $vqrange], _
		[-15244, 150, " ", $vqrange], _
		[-17049, -1653, " ", $vqrange], _
		[-19666, -1812, " ", $vqrange], _
		[-21866, -1652, " ", $vqrange], _
		[-23987, -2072, " ", $vqrange], _
		[-22931, -4419, " ", $vqrange], _
		[-20569, -5344, " ", $vqrange], _
		[-18079, -5625, " ", $vqrange], _
		[-15588, -4777, " ", $vqrange], _
		[-18021, -5758, " ", $vqrange], _
		[-20080, -7389, " ", $vqrange], _
		[-22541, -8185, " ", $vqrange], _
		[-24368, -9212, " ", $vqrange], _
		[-21997, -10180, " ", $vqrange], _
		[-20274, -12071, " ", $vqrange], _
		[-20764, -13135, " ", $vqrange], _
		[-23220, -12300, " ", $vqrange], _
		[-20771, -13015, " ", $vqrange], _
		[-18584, -11654, " ", $vqrange], _
		[-18713, -9106, " ", $vqrange], _
		[-19311, -6675, " ", $vqrange], _
		[-17077, -7931, " ", $vqrange], _
		[-15990, -10300, " ", $vqrange], _
		[-14252, -10442, " ", $vqrange], _
		[-12689, -8483, " ", $vqrange], _
		[-11279, -6370, " ", $vqrange], _
		[-13838, -6366, " ", $vqrange], _
		[-15208, -4244, " ", $vqrange], _
		[-13592, -2287, " ", $vqrange], _
		[-11506, -834, " ", $vqrange], _
		[-8999, -1235, " ", $vqrange], _
		[-10571, -3206, " ", $vqrange], _
		[-12116, -4215, "shrine", $vqrange], _
		[-11408, -6625, " ", $vqrange], _
		[-9034, -5776, " ", $vqrange], _
		[-7695, -7949, " ", $vqrange], _
		[-6137, -9062, " ", $vqrange], _
		[-3690, -8370, " ", $vqrange], _
		[-5794, -6756, " ", $vqrange], _
		[-3833, -5190, " ", $vqrange], _
		[-1961, -4530, "shrine", $vqrange], _
		[-3799, -4504, " ", $vqrange], _
		[-2615, -3403, " ", $vqrange], _
		[-3436, -1418, " ", $vqrange], _
		[-2355, 886, " ", $vqrange] ]

	MoveTo(-2484, 118)
	MoveTo(-3059, -419)
	MoveTo(-3301, -2008)
	MoveTo(-2034, -4512)

	Info('Taking Blessing')
	GoToNPC(GetNearestNPCToCoords(-2034, -4512))
	Sleep(1000)
	Dialog(0x84)
	Sleep(1000)

	For $i = 0 To 202
		If MoveAggroAndKillInRange($aWaypoints[$i][0], $aWaypoints[$i][1], $aWaypoints[$i][2], $aWaypoints[$i][3]) == $FAIL Then Return $FAIL
	Next

	If Not GetAreaVanquished() Then
		Error('The map has not been completely vanquished.')
		Return $FAIL
	Else
		Info('Map has been fully vanquished.')
		Return $SUCCESS
	EndIf
EndFunc