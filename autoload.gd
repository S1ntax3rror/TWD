extends Node

#Boss
var shield_minions_alive = 0
var shield_used = false
var boss_death = false
var bossfight = false

#portal
var portal_avaiable = false
var bossplane = false

#Dmg calc
func calc_dmg(dmg: float, shield: float):
	dmg = dmg - dmg * shield
	return dmg
