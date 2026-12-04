extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print ("debug+testing of coin ")
#both _ready and _proccess are fore before the 2d body enters so they arent to relevent (note to self)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#pass deadass just means do nothing -> could delete code but i'll keep it for audio r smthign else future on
	

#signal from the signal area of the node  pseudo = when in contact pick up + play sounds
func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	pass
	# learnign thingo, on area shape =/ body entered and shit it will not work
#holy shit i understand why the above doesnt work, its a area body they thing thats suppose to not interact but know when other things interact. ie if a coin touches another coin this would run

func _on_body_entered(body: Node2D) -> void:
	print("contact" )
	queue_free()
	

#experimenting about the diffrence -> outcome is right now they act basically the same. for some reason on the debug terminal thing it prints contact 2 last but im guessing thats because its in the code later vs somethign else

func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print ("contact2")
