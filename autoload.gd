extends Node

var shield_minions_alive = 0
var shield_used = false
var boss_death = false

func calc_dmg(dmg: float, shield: float):
	dmg = dmg - dmg * shield
	return dmg
