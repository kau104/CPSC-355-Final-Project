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
var forest_level2_unlocked = false
var forest_level3_unlocked = false
var beach_level2_unlocked = false
var beach_level3_unlocked = false
var candy_hidden_object_collected = false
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
func _unlockCandy_hidden_object_collected():
	candy_hidden_object_collected = true
func _checkCandy_hidden_object_collected():
	return candy_hidden_object_collected
