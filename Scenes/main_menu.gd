extends Node2D

@export var his_prefix : String = "HI-SCORE: "

func _ready():
	$SCORE.text = "SCORE: " + str(Config.get_options_default("Score","lastscore",0))
	$HISCORE.text = his_prefix + str(Config.get_options_default("Score","hiscore",0))
	if Config.get_options_default("Score","lastscore",0) > Config.get_options_default("Score","hiscore",0):
		Config.save_options("Score","hiscore",Config.get_options_default("Score","lastscore",0))
