extends Node

var printableChars = [
	"0A", "09",
	"20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "2A", "2B", "2C", "2D", "2E", "2F",
	"30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "3A", "3B", "3C", "3D", "3E", "3F",
	"40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "4A", "4B", "4C", "4D", "4E", "4F",
	"50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "5A", "5B", "5C", "5D", "5E", "5F",
	"60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "6A", "6B", "6C", "6D", "6E", "6F",
	"70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "7A", "7B", "7C", "7D", "7E"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../code".text = generateCode($"../charSlider".value)
	$"../script".text = interpretCode($"../code".text)
	if OS.has_feature("web"):
		$"../runPython".disabled = true
		$"../fuckTheWeb".visible = true
		$"../WebVersionNoRun".visible = true

func _process(delta: float) -> void:
	$"../charSlider/Label".text = "Amount of Characters: " + str(int($"../charSlider".value)) + "    Default = 1000"

func runScript(script):
	var file = FileAccess.open("res://script.py", FileAccess.WRITE)
	file.store_string(script)
	file.close()
	
	var output = []
	var globalPath = ProjectSettings.globalize_path("res://script.py")
	OS.execute("python", [globalPath], output, true)
	$"../output".text = ""
	for i in output:
		$"../output".text += i

func generateCode(size):
	var code = ""
	for i in size: # GENERATE THE CODE
		var hex = printableChars[randi_range(0, len(printableChars) - 1)]
		code += hex
	return code

func interpretCode(code):
	var text = ""
	var n = 0
	while n + 1 < len(code): # UNDERSTAND THE CODE
		if code[n] in ["A", "9"]: #if code[n] is either "A" or "0A" -- which is a new line
			var hex = code[n]
			text += char(hex.hex_to_int())
			n += 1
		else:
			if len(code) > 1:
				var hex = code[n] + code[n + 1]
				if hex in printableChars:
					text += char(hex.hex_to_int())
					n += 2
				else:
					text += "-ERROR"
					break
			else:
				text += "-ERROR"
				break
	return text

func textToCode(text):
	var code = ""
	for i in text:
		var ascii = ord(i)
		code += "%X" % ascii
	return code

func _on_code_to_python_button_up() -> void:
	$"../script".text = interpretCode($"../code".text)

func _on_python_to_code_button_up() -> void:
	$"../code".text = textToCode($"../script".text)

func _on_run_python_button_up() -> void:
	runScript($"../script".text)

func _on_new_code_button_up() -> void:
	$"../code".text = generateCode($"../charSlider".value)
	$"../script".text = interpretCode($"../code".text)

func _on_reset_to_1000_button_up() -> void:
	$"../charSlider".value = 1000
