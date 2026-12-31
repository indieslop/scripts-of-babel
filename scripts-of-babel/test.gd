extends Node

var printableChars = [
	"20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "2A", "2B", "2C", "2D", "2E", "2F",
	"30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "3A", "3B", "3C", "3D", "3E", "3F",
	"40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "4A", "4B", "4C", "4D", "4E", "4F",
	"50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "5A", "5B", "5C", "5D", "5E", "5F",
	"60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "6A", "6B", "6C", "6D", "6E", "6F",
	"70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "7A", "7B", "7C", "7D", "7E", "LB" # LB is my own thing, it's a linebreak
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../Label".interpretCode(generateCode(500))

func generateCode(size):
	var code = ""
	for i in size: # GENERATE THE CODE
		var hex = printableChars[randi_range(0, len(printableChars) - 1)]
		code += hex
	return code

func interpretCode(code):
	var text = ""
	var n = 0
	while n < len(code): # UNDERSTAND THE CODE
		var hex = code[n] + code[n + 1]
		if hex == "LB":
			text += "\n"
		else:
			text += char(hex.hex_to_int())
		n += 2
	return text

func textToCode(text):
	var code = ""
	for i in text:
		var ascii = ord(i)
		code += "%X" % ascii
	return code
