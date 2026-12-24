class_name NeuraNetwork
extends RefCounted

var X: Array = []
var W: Array = []
var b: Array = []
var X2: Array = []
var W2: Array = []
var b2: Array = []
var OUTPUT: Array = []

func carica(individuo: Dictionary):
	W = individuo["W1"]
	b = individuo["b1"]
	W2 = individuo["W2"]
	b2 = individuo["b2"]

func forward():
	# Svuota gli arrai prima di dare il forward pass
	X2.clear()
	OUTPUT.clear()
	
	# Layer 1 input 4 -> hidden 4
	for j in range(W.size()):
		var out := 0.0
		for i in range(X.size()):
			out += W[j][i] * X[i]
		out += b[j]
		X2.append(tanh(out))
		
	# Layer 2 hidden 4 -> out 1
	for j in range(W2.size()):
		var out := 0.0
		for i in range(X2.size()):
			out += W2[j][i] * X2[i]
		out += b2[j]
		OUTPUT.append(tanh(out))
		
	return OUTPUT[0]
