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
var candlyLandLevel2Lock = true
var candlyLandLevel3Lock = true
var ForestLevel2Lock = true
var ForestLevel3Lock = true
var HiddenObjectCandy = false
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
func _unlockHiddenObjectCandy():
	HiddenObjectCandy = true

func _unlockForestLevel2Lock():
	ForestLevel2Lock = false
	
func _unlockForestLevel3Lock():
	ForestLevel3Lock = false

## Global function used to unlock levels
func _unlockCandlyLandLevel2Lock():
	candlyLandLevel2Lock = false

## Global function to check the lock
func checkCandlyLandLevel2Lock():
	return candlyLandLevel2Lock

## Global function used to unlock levels
func _unlockCandlyLandLevel3Lock():
	candlyLandLevel3Lock = false

## Global function to check the lock
func checkCandlyLandLevel3Lock():
	return candlyLandLevel3Lock
