##/************************************************************/
##/* Author:		Kenneth Ly Au 							  */
##/* Creation Date: 9/10/2024 								  */
##/* Course: 		CSC355 010 								  */
##/* Professor: 	Professor Demarco						  */
##/* Assignment: 	Capstone							  	  */
##/* Purpose: 		Creates Locks for each level, forcing	  */
##/*				player progression						  */
##/************************************************************/
extends Node

##declare your locks here
var candy_level2_unlocked = false
var candy_level3_unlocked = false
var candy_world_completed = false

var forest_level2_unlocked = false
var forest_level3_unlocked = false
var forest_world_completed = false

var beach_level2_unlocked = false
var beach_level3_unlocked = false
var beach_world_completed = false

var candy_hidden_object_collected = false
var forest_hidden_object_collected = false
var beach_hidden_object_collected = false
var nextLevel = ""
var currentHub = ""

func _unlockCandyLandLevel2Lock():
	candy_level2_unlocked = true
func _checkCandyLandLevel2Lock():
	return candy_level2_unlocked
func _unlockCandyLandLevel3Lock():
	candy_level3_unlocked = true
func _checkCandyLandLevel3Lock():
	return candy_level3_unlocked

func _unlockForestLandLevel2Lock():
	forest_level2_unlocked = true
func _checkForestLandLevel2Lock():
	return forest_level2_unlocked
func _unlockForestLandLevel3Lock():
	forest_level3_unlocked = true
func _checkforestLandLevel3Lock():
	return forest_level3_unlocked

func _unlockBeachLandLevel2Lock():
	beach_level2_unlocked = true
func _checkBeachLandLevel2Lock():
	return beach_level2_unlocked
func _unlockBeachLandLevel3Lock():
	beach_level3_unlocked = true
func _checkBeachLandLevel3Lock():
	return beach_level3_unlocked
	
func _unlockCandy_hidden_object_collected():
	candy_hidden_object_collected = true
func _checkCandy_hidden_object_collected():
	return candy_hidden_object_collected
	
func _unlockBeach_hidden_object_collected():
	beach_hidden_object_collected = true
func _checkBeach_hidden_object_collected():
	return beach_hidden_object_collected
	
func _unlockForest_hidden_object_collected():
	forest_hidden_object_collected = true
func _checkForest_hidden_object_collected():
	return forest_hidden_object_collected
