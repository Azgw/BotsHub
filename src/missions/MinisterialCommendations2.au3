#CS ===========================================================================
; Author: caustic-kronos (aka Kronos, Night, Svarog)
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

https://gwpvx.fandom.com/wiki/Build:Any/W_Ministerial_Commendation_Farmer
#CE ===========================================================================

#include-once

#include '../../lib/GWA2.au3'
#include '../../lib/GWA2_ID.au3'
#include '../../lib/Utils.au3'
#include <File.au3>

Opt('MustDeclareVars', True)

; ==== Constants ====
;Global Const $DW_COMMENDATIONS_FARMER_SKILLBAR = 'OgGlQlVp6smsJRg19RTKexTkL2XsDC'
Global Const $AW_COMMENDATIONS_FARMER_SKILLBAR = 'OwFkQpV63OGkLzBUDUAAPRuYfxOI'

Global Const $AW_COMMENDATIONS_FARM_INFORMATIONS = 'For best results, have :' & @CRLF _
	& '- a full hero team that can clear HM content easily' & @CRLF _
	& '- 10 Tactics (shield Req + weakness)' & @CRLF _
	& '- 10 Swordsmanship (sword Req + weakness)' & @CRLF _
	& '- Blessed insignias'& @CRLF _
	& '- A tactics shield q9 or less with the inscription Sleep now in the fire (+10 armor against fire damage)' & @CRLF _
	& '- A main hand with +20% enchantments duration and +5 armor' & @CRLF _
	& 'This farm bot is based on below articles:' & @CRLF _
	& 'https://gwpvx.fandom.com/wiki/Build:Any/W_Ministerial_Commendation_Farmer' & @CRLF _
; Average duration ~ 3m20
Global Const $AW_COMMENDATIONS_FARM_DURATION = (3 * 60 + 20) * 1000

Global Const $AW_ID_MIKU_AGENT = 58

; Skill numbers declared to make the code WAY more readable (UseSkillEx($SKILL_CONVICTION) is better than UseSkillEx(1))
; Profession specific
; Assassin
Global Const $AW_SKILL_SHADOW_REFUGE					= 1
Global Const $AW_SKILL_SHROUD_OF_DISTRESS				= 2
Global Const $AW_SKILL_DARK_ESCAPE						= 3
;Global Const $AW_SKILL_FOR_GREAT_JUSTICE				= 3
;Global Const $AW_SKILL_DWARVEN_STABILITY				= 3
Global Const $AW_SKILL_HEALING_SIGNET					= 4

; Profession independent (Warrior)
Global Const $AW_SKILL_TO_THE_LIMIT					= 5
Global Const $AW_SKILL_EBON_BATTLE_STANDARD_OF_HONOR	= 6
Global Const $AW_SKILL_HUNDRED_BLADES					= 7
Global Const $AW_SKILL_WHIRLWIND_ATTACK				= 8

; Ineptitude mesmer (1)
Global Const $AW_INEPT_COMMENDATIONS_FARMER_SKILLBAR = 'OQlkAkB8wYm0LACIHUeGJQN2NGRA+C'
Global Const $AW_STAND_YOUR_GROUND_SKILL_POSITION		= 6
Global Const $AW_MAKE_HASTE_SKILL_POSITION				= 7

; ESurge mesmers (2,3,4)
Global Const $AW_ES_COMMENDATIONS_FARMER_SKILLBAR = 'OQpkAkC8womzJIHM9MdDBcaG4+C'
Global Const $AW_ENERGY_SURGE_SKILL_POSITION			= 1
Global Const $AW_ESURGE_MYSTIC_HEALING_SKILL_POSITION  = 8

; SoS Ritualist (5)
Global Const $AW_SOS_COMMENDATIONS_FARMER_SKILLBAR = 'OAqkEqiMpoiz1Ej5Np2SzJ3w8+C'
Global Const $AW_SOS_SKILL_POSITION					= 1
Global Const $AW_SPLINTER_WEAPON_SKILL_POSITION		= 2
Global Const $AW_ANCESTORS_RAGE_SKILL_POSITION			= 3
Global Const $AW_SOS_RECOVERY_SKILL_POSITION			= 4
Global Const $AW_SOS_MEND_BODY_AND_SOUL_SKILL_POSITION	= 5
Global Const $AW_SPIRIT_LIGHT							= 6
Global Const $AW_SOS_MYSTIC_HEALING_SKILL_POSITION		= 8

; Prot Ritualist (6)
Global Const $AW_ST_COMMENDATIONS_FARMER_SKILLBAR = 'OAqjAykpaOYTr3jLcCNdmWz7LA'
Global Const $AW_SOUL_TWISTING_SKILL_POSITION			= 1
Global Const $AW_SHELTER_SKILL_POSITION				= 2
Global Const $AW_UNION_SKILL_POSITION					= 3
Global Const $AW_DISPLACEMENT_SKILL_POSITION			= 4
Global Const $AW_ARMOR_OF_UNFEELING_SKILL_POSITION		= 5
Global Const $AW_SBOON_OF_CREATION_SKILL_POSITION		= 6
Global Const $AW_PROT_MYSTIC_HEALING_SKILL_POSITION	= 8

; BiP Necro (7)
Global Const $AW_BIP_COMMENDATIONS_FARMER_SKILLBAR = 'OAhjQkGZIP3hhWV9iJNncDzqHA'
Global Const $AW_BLOOD_BOND_SKILL_POSITION 			= 2
Global Const $AW_BIP_MEND_BODY_AND_SOUL_SKILL_POSITION	= 5
; Global Const $AW_SPIRIT_TRANSFER						= 4
Global Const $AW_RECUPERATION_SKILL_POSITION			= 8

; Order heros are added to the team
Global Const $AW_HERO_MESMER_INEPTITUDE	= 1
Global Const $AW_HERO_MESMER_DPS_1			= 2
Global Const $AW_HERO_MESMER_DPS_2			= 3
Global Const $AW_HERO_MESMER_DPS_3			= 4
Global Const $AW_HERO_RITUALIST_SOS		= 5
Global Const $AW_HERO_RITUALIST_PROT		= 6
Global Const $AW_HERO_NECRO_BIP			= 7

Global Const $AW_ID_MESMER_MERCENARY_HERO = $ID_MERCENARY_HERO_1
Global Const $AW_ID_RITUALIST_MERCENARY_HERO = $ID_MERCENARY_HERO_2

#CS ===========================================================================
Character location :	X: -6322,	Y: -5266
Heroes locations :
- Me1 dps				X: -6488,	Y: -5084
- Me2 dps				X: -6052,	Y: -5522
- Me3 dps				X: -5820,	Y: -5309
- Me1 ineptitude/speed	X: -6041,	Y: -5072
- Rt SoS				X: -6307,	Y: -5273
- Rt heal				X: -6244,	Y: -4860
- N BiP					X: -6004,	Y: -4620

Platform center :		X: -6699,	Y: -5645
Away from loot :		X: -7295,	Y: -6395

Travel :
1st stairs :			X: -4693,	Y: -3137 (time : until all mobs are dead)
2nd stairs :			X: -4199,	Y: -1475 (time : 6s no speed)
3rd stairs :			X: -4709,	Y: -609 (3s)
1st corner :			X: -3116,	Y: 650 (7s)
2nd corner :			X: -2518,	Y: 631 (1.5s)
4th stairs :			X: -2096,	Y: -1067 (6s)
5th stairs :			X: -815,	Y: -1898 (5s)
last stairs :			X: -690,	Y: -3769 (6.5s)

DPS spot :				X: -850, Y: -3961 (1s)
#CE ===========================================================================

Global $ministerial_commendations_farm_setup = True
Global $ministerial_commendations_player_profession = $ID_ASSASSIN
Global $logging_file
Global $last_hero_heal_time = 0
Global Const $SoD = True


;~ Main loop of the Ministerial Commendations farm
Func AWMinisterialCommendationsFarm()
	If Not $ministerial_commendations_farm_setup Then SetupAWMinisterialCommendationsFarm()

	Local $result = AWMinisterialCommendationsFarmLoop()
	TravelToOutpost($ID_Kaineng_Center, $district_name)
	Return $result
EndFunc


;~ Setup for the farm - load build and heroes, move in the correct zone
Func SetupAWMinisterialCommendationsFarm()
	Info('Setting up farm')
	TravelToOutpost($ID_Kaineng_Center, $district_name)

	SetupPlayerAWMinisterialCommendationsFarm()
	SetupTeamAWMinisterialCommendationsFarm()

	SwitchMode($ID_HARD_MODE)
	$ministerial_commendations_farm_setup = True
	Info('Preparations complete')
	Return $SUCCESS
EndFunc

; Updated 
Func SetupPlayerAWMinisterialCommendationsFarm()
	Info('Setting up player build skill bar')
	Switch DllStructGetData(GetMyAgent(), 'Primary')
	 	Case $ID_DERVISH
			$ministerial_commendations_player_profession = $ID_DERVISH
			Info('Player''s profession is dervish. Loading up recommended build automatically')
			LoadSkillTemplate($DW_COMMENDATIONS_FARMER_SKILLBAR)
		Case $ID_ASSASSIN
			$ministerial_commendations_player_profession = $ID_ASSASSIN
			Info('Player''s profession is assassin. Loading up recommended build automatically')
			LoadSkillTemplate($AW_COMMENDATIONS_FARMER_SKILLBAR)
		Case Else
			Info('Assuming player build is set up manually')
	EndSwitch
	RandomSleep(250)
EndFunc

; Adapted, works fine now.
Func SetupTeamAWMinisterialCommendationsFarm()
	If IsTeamAutoSetup() Then Return $SUCCESS
	Info('Setting up team')
	LeaveParty()
	RandomSleep(500)
	AddHero($ID_MERCENARY_HERO_1)
	AddHero($ID_MERCENARY_HERO_2)
	AddHero($ID_MERCENARY_HERO_3)
	AddHero($ID_MERCENARY_HERO_4)
	AddHero($ID_MERCENARY_HERO_6)
	AddHero($ID_XANDRA)
	AddHero($ID_MERCENARY_HERO_5)
	RandomSleep(500)
	LoadSkillTemplate($AW_INEPT_COMMENDATIONS_FARMER_SKILLBAR,$HERO_MESMER_INEPTITUDE)
	ToggleHeroSkillSlot($HERO_MESMER_INEPTITUDE,$MAKE_HASTE_SKILL_POSITION)
	LoadSkillTemplate($ES_COMMENDATIONS_FARMER_SKILLBAR,$HERO_MESMER_DPS_1)
	LoadSkillTemplate($ES_COMMENDATIONS_FARMER_SKILLBAR,$HERO_MESMER_DPS_2)
	LoadSkillTemplate($ES_COMMENDATIONS_FARMER_SKILLBAR,$HERO_MESMER_DPS_3)
	LoadSkillTemplate($SOS_COMMENDATIONS_FARMER_SKILLBAR,$HERO_RITUALIST_SOS)
	LoadSkillTemplate($ST_COMMENDATIONS_FARMER_SKILLBAR,$HERO_RITUALIST_PROT)
	LoadSkillTemplate($BIP_COMMENDATIONS_FARMER_SKILLBAR,$HERO_NECRO_BIP)
	RandomSleep(500)
	If GetPartySize() <> 8 Then
		Warn('Could not set up party correctly. Team size different than 8')
	EndIf
EndFunc


Func AWMinisterialCommendationsFarmLoop()
	If GetMapID() <> $ID_Kaineng_Center Then Return $FAIL
	If $log_level == 0 Then $logging_file = FileOpen(@ScriptDir & '/logs/commendation_farm-' & GetCharacterName() & '.log', $FO_APPEND + $FO_CREATEPATH + $FO_UTF8)

	Info('Entering quest')
	AWEnterAChanceEncounterQuest()
	If GetMapID() <> $ID_KAINENG_A_CHANCE_ENCOUNTER Then Return $FAIL

	Info('Preparing to fight')
	AWPrepareToFight()

	Info('Fighting the first group')
	AWInitialFight()
	If (AWIsFail()) Then Return $FAIL

	Info('Running to kill spot')
	AWRunToKillSpot()
	If (AWIsFail()) Then Return $FAIL

	Info('Waiting for spike')
	AWLogIntoFile('Waiting for ball')
	AWWaitForPurityBall()
	If (AWIsFail()) Then Return $FAIL

	Info('Spiking the farm group')
	AWKillMinistryOfPurity()

	RandomSleep(1000)

	Info('Picking up loot')
	PickUpItems(AWHealWhilePickingItems)

	; Do a second round as the bot cannot always pick up everything in a single one
	RandomSleep(1000)
	PickUpItems(AWHealWhilePickingItems)

	If $log_level == 0 Then FileClose($logging_file)
	Return $SUCCESS
EndFunc


;~ Enter the mission A Chance Encounter
Func AWEnterAChanceEncounterQuest()
	Local $me = GetMyAgent()
	Local $coordsX = DllStructGetData($me, 'X')
	Local $coordsY = DllStructGetData($me, 'Y')

	If -1400 < $coordsX And $coordsX < -550 And - 2000 < $coordsY And $coordsY < -1100 Then
		MoveTo(1474, -1197, 25, 0)
	EndIf

	RandomSleep(1000)
	UseCitySpeedBoost()
	Local $npc = GetNearestNPCToCoords(2240, -1264)
	GoToNPC($npc)
	If GetDistance(GetMyAgent(), $npc) > $RANGE_ADJACENT Then
		MoveTo(1474, -1197, 25, 0)
		GoToNPC($npc)
	EndIf
	RandomSleep(250)
	Dialog(0x84)
	RandomSleep(500)
	WaitMapLoading($ID_KAINENG_A_CHANCE_ENCOUNTER)
EndFunc


;~ Prepare the party for the initial fight
Func AWPrepareToFight()
	AWStartingPositions()
	RandomSleep(5000)
	UseHeroSkill($HERO_RITUALIST_SOS, $SOS_SKILL_POSITION)
	RandomSleep(2500)
	UseHeroSkill($HERO_RITUALIST_PROT, $SHELTER_SKILL_POSITION)
	RandomSleep(2500)
	UseHeroSkill($HERO_RITUALIST_PROT, $UNION_SKILL_POSITION)
	UseHeroSkill($HERO_RITUALIST_SOS, $SOS_RECOVERY_SKILL_POSITION)
	RandomSleep(2500)
	UseHeroSkill($HERO_RITUALIST_PROT, $DISPLACEMENT_SKILL_POSITION)
	UseHeroSkill($HERO_NECRO_BIP, $RECUPERATION_SKILL_POSITION)
	RandomSleep(2500)
	UseHeroSkill($HERO_RITUALIST_SOS, $ARMOR_OF_UNFEELING_SKILL_POSITION)
	RandomSleep(11000)
	UseHeroSkill($HERO_RITUALIST_SOS, $SPLINTER_WEAPON_SKILL_POSITION, GetMyAgent())
	UseHeroSkill($HERO_MESMER_DPS_1, $ENERGY_SURGE_SKILL_POSITION)
	UseHeroSkill($HERO_MESMER_DPS_2, $ENERGY_SURGE_SKILL_POSITION)
	UseHeroSkill($HERO_MESMER_DPS_3, $ENERGY_SURGE_SKILL_POSITION)
	UseHeroSkill($HERO_NECRO_BIP, $BLOOD_BOND_SKILL_POSITION)
	RandomSleep(2500)
	; Enemies turn hostile now
	UseHeroSkill($HERO_MESMER_INEPTITUDE, $STAND_YOUR_GROUND_SKILL_POSITION)
	UseSkillEx($SKILL_EBON_BATTLE_STANDARD_OF_HONOR)
	RandomSleep(1000)
EndFunc


;~ Move party into a good starting position
Func AWStartingPositions()
	CommandHero($HERO_MESMER_DPS_1, -6524, -5178)
	CommandHero($HERO_MESMER_DPS_2, -6165, -5585)
	CommandHero($HERO_MESMER_DPS_3, -6224, -5075)
	CommandHero($HERO_MESMER_INEPTITUDE, -6033, -5271)
	;CommandHero($HERO_RITUALIST_SOS, -6084, -5378)
	CommandHero($HERO_RITUALIST_SOS, -5900, -5480)
	CommandHero($HERO_RITUALIST_PROT, -5766, -5226)
	CommandHero($HERO_NECRO_BIP, -6170, -4792)
	MoveTo(-6270, -5300)
	RandomSleep(1000)
EndFunc

Func AWInitialFightAttackDW()
	AttackOrUseSkill(500, $SKILL_I_AM_UNSTOPPABLE, $SKILL_HUNDRED_BLADES, $SKILL_TO_THE_LIMIT)
EndFunc

Func AWInitialFightAttackAWSoD()
	AttackOrUseSkill(500, $SKILL_SHROUD_OF_DISTRESS, $SKILL_TO_THE_LIMIT, $SKILL_HUNDRED_BLADES, $SKILL_WHIRLWIND_ATTACK)
EndFunc

Func AWInitialFightAttackAW()
	AttackOrUseSkill(500, $SKILL_HUNDRED_BLADES, $SKILL_TO_THE_LIMIT, $SKILL_WHIRLWIND_ATTACK)
EndFunc

Func AWInitialFightAttack()
	Switch DllStructGetData(GetMyAgent(), 'Primary')
	 	Case $ID_DERVISH
			AWInitialFightAttackDW()
		Case $ID_ASSASSIN
			If $SoD Then
				AWInitialFightAttackAWSoD()
			Else
				AWInitialFightAttackAW()
			EndIf
		Case Else
			Info('Cannot figure out how to fight.')
	EndSwitch
EndFunc

Func PrepRuningDW()
	If IsRecharged($SKILL_I_AM_UNSTOPPABLE) Then UseSkillEx($SKILL_I_AM_UNSTOPPABLE)
EndFunc

Func PrepRuningAWSoD()
	If IsRecharged($SKILL_SHROUD_OF_DISTRESS) Then UseSkillEx($SKILL_SHROUD_OF_DISTRESS)
EndFunc

Func PrepRuningAW()
	If IsRecharged($SKILL_DWARVEN_STABILITY) Then UseSkillEx($SKILL_DWARVEN_STABILITY)
	Sleep(300)
	If IsRecharged($SKILL_DARK_ESCAPE) Then UseSkillEx($SKILL_DARK_ESCAPE)
EndFunc

Func PrepRuning()
	Switch DllStructGetData(GetMyAgent(), 'Primary')
	 	Case $ID_DERVISH
			PrepRuningDW()
		Case $ID_ASSASSIN
		If $SoD Then
			PrepRuningAWSoD()
		Else
			PrepRuningAW()
		EndIf
		Case Else
			Info('No bot found for your profession.')
	EndSwitch
EndFunc


;~ Deal with the initial group fight
Func AWInitialFight()
	Local $deadlock = TimerInit()
	AWLogIntoFile('New run started')
	RandomSleep(1000)
	Local $foesInRange = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_COMPASS)

	; Wait until there are enemies
	While $foesInRange == 0 And TimerDiff($deadlock) < 10000
		RandomSleep(1000)
		$foesInRange = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_COMPASS)
		If AWIsFail() Then Return
	WEnd

	Local $deathTimer = Null
	; Now there are enemies let's fight until one mob is left
	While $foesInRange > 1 And TimerDiff($deadlock) < 80000
		AWHelpMikuAndCharacter()
		AWInitialFightAttack()
		If AWIsFail() Then
			If $deathTimer = Null Then
				$deathTimer = TimerInit()
			ElseIf TimerDiff($deathTimer) > 10000 Then
				Return
			EndIf
		Else
			$foesInRange = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_COMPASS)
			If $deathTimer <> Null Then $deathTimer = Null
		EndIf
	WEnd
	If (TimerDiff($deadlock) > 80000) Then Info('Timed out waiting for most mobs to be dead')

	PickUpItems(Null, PickOnlyImportantItem)

	; Unflag all heroes
	CancelAllHeroes()

	; Hero cast speed on character
	UseHeroSkill($HERO_MESMER_INEPTITUDE, $MAKE_HASTE_SKILL_POSITION, GetMyAgent())

	; Move all heroes to podium to kill last foes
	CommandAll(-6699, -5645)

	PrepRuning()
	; Run to first stairs
	Move(-4693, -3137)

	$deadlock = TimerInit()
	; Wait for all foes in range of Miku to be dead
	While (CountFoesInRangeOfAgent($ID_MIKU_AGENT, $RANGE_SPELLCAST) > 0 And TimerDiff($deadlock) < 45000 And Not AWIsFail())
		Move(-4693, -3137)
		RandomSleep(750)
	WEnd
	RandomSleep(500)
	If (TimerDiff($deadlock) > 45000) Then Info('Timed out waiting for all mobs to be dead')

	UseHeroSkill($HERO_RITUALIST_SOS, $SOS_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
	UseHeroSkill($HERO_NECRO_BIP, $SOS_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
	AWLogIntoFile('Initial fight duration - ' & Round(TimerDiff($deadlock)/1000) & 's')

	; Move all heroes to not interfere with loot
	CommandAll(-7075, -5685)
EndFunc

;~ Returns the agent of Miku or the character if Miku is too far
Func AWGetMikuAgentOrMine()
	If GetAgentExists($ID_MIKU_AGENT) Then Return GetAgentByID($ID_MIKU_AGENT)
	Return GetMyAgent()
EndFunc


;~ Heal Miku and character if they need it
Func AWHelpMikuAndCharacter()
	Local $me = GetMyAgent()
	If DllStructGetData(AWGetMikuAgentOrMine(), 'HealthPercent') < 0.50 Then
		UseHeroSkill($HERO_RITUALIST_SOS, $SPIRIT_LIGHT, AWGetMikuAgentOrMine())
		UseHeroSkill($HERO_RITUALIST_SOS, $SOS_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
		;UseHeroSkill($HERO_NECRO_BIP, $SPIRIT_TRANSFER, AWGetMikuAgentOrMine())
		UseHeroSkill($HERO_NECRO_BIP, $BIP_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
	ElseIf DllStructGetData($me, 'HealthPercent') < 0.40 Then
		UseHeroSkill($HERO_RITUALIST_SOS, $SPIRIT_LIGHT, $me)
		UseHeroSkill($HERO_RITUALIST_SOS, $SOS_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
		;UseHeroSkill($HERO_NECRO_BIP, $SPIRIT_TRANSFER, $me)
		UseHeroSkill($HERO_NECRO_BIP, $BIP_MEND_BODY_AND_SOUL_SKILL_POSITION, AWGetMikuAgentOrMine())
	EndIf
EndFunc


Func AWKeepAggroAndDontDie()
	If CountFoesInRangeOfAgent(GetMyAgent(), 1500) > 0 Then
		UseSkillEx($SKILL_DARK_ESCAPE)
	EndIf
	HealFromHeroes()
EndFunc


; Also, spike when there are 20ish targets, and maybe spike twice?
Func GetRechargeTime($skillSlot, $heroIndex = 0)
	Local $skillbar = GetSkillbar($heroIndex)
	Local $recharge = DllStructGetData($skillbar, 'Recharge' & $skillSlot)
	If $recharge == 0 Then Return True
	Info('Recharge')
	Info($recharge)
	Info('GetSkillTimer()')
	Info(GetSkillTimer())
	Return $recharge - GetSkillTimer()
EndFunc

Func IsShadowRefugeAboutToEnd()
	Return GetRechargeTime($SKILL_SHADOW_REFUGE) > 2500 And GetRechargeTime($SKILL_SHADOW_REFUGE) <= 3500
EndFunc

;~ Function to call while running to the kill spot
Func MoveToWhileKeepingAggroAndNotDying($X, $Y, $precision = 25, $random = 50)
	Local $deadlock = TimerInit()
	MoveTo($X, $Y ,$precision, $random = 50, AWKeepAggroAndDontDie)
	While CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_SPIRIT) == 0 And TimerDiff($deadlock) < 10000
		RandomSleep(500)
	WEnd
EndFunc

;~ Run to farm spot
Func AWRunToKillSpot()
	MoveToWhileKeepingAggroAndNotDying(-4199, -1475)
	MoveToWhileKeepingAggroAndNotDying(-4709, -609)
	MoveToWhileKeepingAggroAndNotDying(-3116, 650)	
	MoveToWhileKeepingAggroAndNotDying(-2518, 631)
	MoveToWhileKeepingAggroAndNotDying(-2096, -1067)
	MoveToWhileKeepingAggroAndNotDying(-815, -1898)
	MoveToWhileKeepingAggroAndNotDying(-690, -3769)
	MoveTo(-850, -3961, 0, 0)
	RandomSleep(500)
EndFunc


Func BuildUpAdrenalineTTL()
	If IsRecharged($SKILL_TO_THE_LIMIT) Then
		UseSkillEx($SKILL_TO_THE_LIMIT)
	EndIf
EndFunc

Func BuildUpAdrenalineFGS()
	If IsRecharged($SKILL_FOR_GREAT_JUSTICE) Then
		UseSkillEx($SKILL_FOR_GREAT_JUSTICE)
	EndIf
	If IsRecharged($SKILL_TO_THE_LIMIT) Then
		UseSkillEx($SKILL_TO_THE_LIMIT)
	EndIf
EndFunc

Func BuildUpAdrenaline()
	Local $foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_SPELLCAST)
	If ($foesCount > 4 And IsRecharged($SKILL_TO_THE_LIMIT) And GetSkillbarSkillAdrenaline($SKILL_WHIRLWIND_ATTACK) < 130) Then
		;If $SoD Then
		;	BuildUpAdrenalineFGS()
		;Else
			BuildUpAdrenalineTTL()
		;EndIf
	EndIf
EndFunc

Func AWMinisterialCommendationsStayAliveDW()
	If DllStructGetData(GetMyAgent(), 'HealthPercent') < 0.90 And IsRecharged($SKILL_I_AM_UNSTOPPABLE) Then
		UseSkillEx($SKILL_I_AM_UNSTOPPABLE)
		RandomSleep(50)
	EndIf
	If IsRecharged($SKILL_CONVICTION) And GetEffectTimeRemaining(GetEffect($ID_CONVICTION)) == 0 Then
		UseSkillEx($SKILL_CONVICTION)
		Sleep(100 + $ping)

		If IsRecharged($SKILL_VITAL_BOON) Then
			UseSkillEx($SKILL_VITAL_BOON)
			Sleep(20 + $ping)
		EndIf
	EndIf
	If DllStructGetData(GetMyAgent(), 'HealthPercent') < 0.60 And IsRecharged($SKILL_VITAL_BOON) And GetEffectTimeRemaining(GetEffect($ID_VITAL_BOON)) == 0 Then
		UseSkillEx($SKILL_VITAL_BOON)
		Sleep(20 + $ping)
	EndIf

	If DllStructGetData(GetMyAgent(), 'HealthPercent') < 0.45 And IsRecharged($SKILL_GRENTHS_AURA) Then
		While IsPlayerAlive() And IsRecharged($SKILL_GRENTHS_AURA)
			UseSkillEx($SKILL_GRENTHS_AURA)
			RandomSleep(50)
		WEnd
	EndIf
EndFunc

Func AWMinisterialCommendationsStayAliveAWSoD()
	If IsRecharged($SKILL_SHADOW_REFUGE) Then
		UseSkillEx($SKILL_SHADOW_REFUGE)
		RandomSleep(1000)
	EndIf
	If IsRecharged($SKILL_SHROUD_OF_DISTRESS) Then 
		UseSkillEx($SKILL_SHROUD_OF_DISTRESS)
		RandomSleep(1000)
	EndIf
	If IsRecharged($SKILL_DARK_ESCAPE) Then 
		UseSkillEx($SKILL_DARK_ESCAPE)
	EndIf
	If DllStructGetData(GetMyAgent(), 'HealthPercent') < 0.70 And IsRecharged($SKILL_HEALING_SIGNET) Then
		UseSkillEx($SKILL_HEALING_SIGNET)
	EndIf
EndFunc

Func AWMinisterialCommendationsStayAliveAW()
	If IsRecharged($SKILL_SHADOW_REFUGE) And GetEffectTimeRemaining(GetEffect($ID_SHADOW_REFUGE)) == 0 Then
		UseSkillEx($SKILL_SHADOW_REFUGE)
		RandomSleep(1000)
	EndIf
	If IsRecharged($SKILL_DWARVEN_STABILITY) Then 
		UseSkillEx($SKILL_DWARVEN_STABILITY)
		RandomSleep(1000)
	EndIf
	If IsRecharged($SKILL_DARK_ESCAPE) Then 
		UseSkillEx($SKILL_DARK_ESCAPE)
	EndIf
	If DllStructGetData(GetMyAgent(), 'HealthPercent') < 0.65 And IsRecharged($SKILL_HEALING_SIGNET) Then
		UseSkillEx($SKILL_HEALING_SIGNET)
	EndIf
EndFunc

Func AWMinisterialCommendationsStayAlive()
	Switch DllStructGetData(GetMyAgent(), 'Primary')
		Case $ID_DERVISH
			AWMinisterialCommendationsStayAliveDW()
		Case $ID_ASSASSIN
			If $SoD Then
				AWMinisterialCommendationsStayAliveAWSoD()
			Else
				AWMinisterialCommendationsStayAliveAW()
			EndIf
		Case Else
			Info('No bot found for your profession.')
	EndSwitch
EndFunc

;~ Wait for all enemies to be balled
Func AWWaitForPurityBall()
	Local $deadlock = TimerInit()
	Local $foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_SPELLCAST)

	; Wait until an enemy is in range
	While IsPlayerAlive() And $foesCount == 0 And TimerDiff($deadlock) < 55000
		RandomSleep(500)
		$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_SPELLCAST)
	WEnd

	AWLogIntoFile('Initial foes count - ' & AWCountFoesOnTopOfTheStairs())

	Local $ping = GetPing()
	;Local $lastNearbyCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
	;Local $nearbyStallTimer = TimerInit()
	While IsPlayerAlive() And TimerDiff($deadlock) < 75000 And (Not AWIsFurthestMobInBall() Or GetSkillbarSkillAdrenaline($SKILL_WHIRLWIND_ATTACK) < 130)
		; Build adrenaline
		BuildUpAdrenaline()

		; Use defensive and self healing skills
		AWMinisterialCommendationsStayAlive()

		; Get help from heroes
		HealFromHeroes()

		; TODO - Deal with this.
		;Local $nearbyCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
		;If $nearbyCount <> $lastNearbyCount Then
		;	$lastNearbyCount = $nearbyCount
		;	$nearbyStallTimer = TimerInit()
		;ElseIf $nearbyCount >= 7 And TimerDiff($nearbyStallTimer) > 15000 Then
		;	Info('Enough foes are close; starting spike despite a few stragglers')
		;	ExitLoop
		;EndIf

		$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
		RandomSleep(250)
	WEnd
	If (TimerDiff($deadlock) > 75000) Then Info('Timed out waiting for mobs to ball')
	AWLogIntoFile('Ball ready - ' & Round(TimerDiff($deadlock)/1000) & 's')
EndFunc


;~ Return True if mission failed (you or Miku died)
Func AWIsFail()
	If GetIsDead($ID_MIKU_AGENT) Then
		Warn('Miku died.')
		AWLogIntoFile('Miku died.')
		Return True
	ElseIf IsPlayerDead() Then
		Warn('Player died.')
		AWLogIntoFile('Player died.')
		Return True
	EndIf
	Return False
EndFunc


;~ Kill mobs
Func AWKillMinistryOfPurity()
	Local $deadlock
	Local $foesCount

	HealFromHeroes()
	AWMinisterialCommendationsStayAlive()

	If IsPlayerDead() Then Return

	Local $initialFoeCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
	Local $initialAdrenaline = GetSkillbarSkillAdrenaline($SKILL_WHIRLWIND_ATTACK)
	Local $adrenaline = $initialAdrenaline
	$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
	; Whirlwind attack needs specific care to be used
	; We try to cast Whirlwind during a downtime of the defensive buffs
	While IsRecharged($SKILL_WHIRLWIND_ATTACK) And $adrenaline >= $initialAdrenaline And $foesCount > 0
		If IsPlayerDead() Then Return
		RandomSleep(50)

		HealFromHeroes()
		AWMinisterialCommendationsStayAlive()
		BuildUpAdrenaline()

		If IsShadowRefugeAboutToEnd() Then
			UseSkillEx($SKILL_EBON_BATTLE_STANDARD_OF_HONOR)
			UseSkillEx($SKILL_HUNDRED_BLADES)
			ForceAllHealFromHeroes()
			UseSkillEx($SKILL_WHIRLWIND_ATTACK, GetNearestEnemyToAgent(GetMyAgent()))
		Else
			RandomSleep(200)
		EndIf
		$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
	WEnd

	$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)

	; If enough foes are still alive, we have 10s to finish them else we just pick up and leave
	$deadlock = TimerInit()
	While $foesCount > 5 And TimerDiff($deadlock) < 10000
		If IsPlayerDead() Then Return

		AWMinisterialCommendationsStayAlive()
		HealFromHeroes()
		BuildUpAdrenaline()
		If IsShadowRefugeAboutToEnd() Then
			AttackOrUseSkill(500, $SKILL_EBON_BATTLE_STANDARD_OF_HONOR, $SKILL_HUNDRED_BLADES, $SKILL_TO_THE_LIMIT, $SKILL_WHIRLWIND_ATTACK)
		Else
			RandomSleep(250)
		EndIf

		$foesCount = CountFoesInRangeOfAgent(GetMyAgent(), $RANGE_NEARBY)
	WEnd
	CancelAction()

	If (TimerDiff($deadlock) > 10000) Then Info('Left ' & $foesCount & ' mobs alive out of ' & $initialFoeCount & ' foes')
	AWLogIntoFile('Mobs killed - ' & ($initialFoeCount - $foesCount))
	AWLogIntoFile('Mobs left alive - ' & $foesCount)

	Sleep(250)
EndFunc


;~ Heal the character while he is picking items
Func AWHealWhilePickingItems()
	ForceAllHealFromHeroes()
	AWMinisterialCommendationsStayAlive()
EndFunc


; Heroes with Mystic Healing provide additional long range support
Func HealFromHeroes()
	Local $hp = DllStructGetData(GetMyAgent(), 'HealthPercent')
	Local $canHeal = $last_hero_heal_time == 0 Or TimerDiff($last_hero_heal_time) > 4000

	If Not $canHeal Then Return

	If $hp < 0.65 Then
		ForceAllHealFromHeroes()
		$last_hero_heal_time = TimerInit()
	ElseIf $hp < 0.8 Then
		UseHeroSkill($HERO_MESMER_DPS_1, $ESURGE_MYSTIC_HEALING_SKILL_POSITION)
		UseHeroSkill($HERO_MESMER_DPS_2, $ESURGE_MYSTIC_HEALING_SKILL_POSITION)
		UseHeroSkill($HERO_RITUALIST_PROT, $PROT_MYSTIC_HEALING_SKILL_POSITION)
		$last_hero_heal_time = TimerInit()
	EndIf
EndFunc

; Force all heals, e.g., to spike
Func ForceAllHealFromHeroes()
	UseHeroSkill($HERO_MESMER_DPS_1, $ESURGE_MYSTIC_HEALING_SKILL_POSITION)
	UseHeroSkill($HERO_MESMER_DPS_2, $ESURGE_MYSTIC_HEALING_SKILL_POSITION)
	UseHeroSkill($HERO_MESMER_DPS_3, $ESURGE_MYSTIC_HEALING_SKILL_POSITION)
	UseHeroSkill($HERO_RITUALIST_SOS, $SOS_MYSTIC_HEALING_SKILL_POSITION)
	UseHeroSkill($HERO_RITUALIST_PROT, $PROT_MYSTIC_HEALING_SKILL_POSITION)
EndFunc

;~ Return True if the furthest foe from the player (direction center of Kaineng) is adjacent
Func AWIsFurthestMobInBall()
	Local $furthestEnemy = GetNearestEnemyToCoords(1817, -798)
	Return GetDistance($furthestEnemy, GetMyAgent()) <= $RANGE_NEARBY
EndFunc


;~ Count number of foes on top of the stairs
Func AWCountFoesOnTopOfTheStairs()
	Return CountFoesInRangeOfAgent(GetMyAgent(), 0, AWIsOnTopOfTheStairs)
EndFunc


;~ Count number of foes under the stairs
Func AWCountFoesUnderTheStairs()
	Return CountFoesInRangeOfAgent(GetMyAgent(), 0, AWIsUnderTheStairs)
EndFunc


;~ Returns whether an agent is on top of the stairs
Func AWIsOnTopOfTheStairs($agent)
	Return IsOverLine(1, 1, 4800, DllStructGetData($agent, 'X'), DllStructGetData($agent, 'Y'))
EndFunc


;~ Returns whether an agent is under the stairs
Func AWIsUnderTheStairs($agent)
	Return Not IsOverLine(1, 1, 4800, DllStructGetData($agent, 'X'), DllStructGetData($agent, 'Y'))
EndFunc


;~ Log string into the log file
Func AWLogIntoFile($string)
	If $log_level == 0 Then _FileWriteLog($logging_file, $string)
EndFunc
