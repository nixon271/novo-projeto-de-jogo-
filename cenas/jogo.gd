extends Node2D
@export var velocidade: int
func _ready() -> void:
	velocidade = 400
func _process(delta: float) -> void:
	$Fundo1.position.x -= velocidade*delta*0.05
	$Fundo2.position.x -= velocidade*delta*0.05
	if $Fundo1.position.x < -1152:
		$Fundo1.position.x = 1152# coloque ele após a cena na direita
	if $Fundo2.position.x < -1152:
		$Fundo2.position.x = 1152
		
		$Mid1.position.x -= velocidade * delta * 0.2
	$Mid1.position.x -= velocidade * delta * 0.2
	if $Mid1.position.x < -1152:
		$Mid1.position.x += 1152 * 2
	if $Mid1.position.x < -1152:
		$Mid1.position.x += 1152 * 2

	# 3. Camada Intermediária 2 - middleground2.png (60% da velocidade)
	$Mid3.position.x -= velocidade * delta * 0.6
	$Mid4.position.x -= velocidade * delta * 0.6
	if $Mid3.position.x < -1152:
		$Mid3.position.x += 1152 * 2
	if $Mid4.position.x < -1152:
		$Mid4.position.x += 1152 * 2

	$Chao1.position.x -= velocidade*delta*2
	$Chao2.position.x -= velocidade*delta*2
	if $Chao1.position.x < -1152: # se o fundo sair de cena pela esquerda
		$Chao1.position.x = 1152 
	if $Chao2.position.x < -1152:
		$Chao2.position.x = 1152
