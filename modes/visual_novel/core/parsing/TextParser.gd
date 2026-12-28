class_name TextParser
extends RefCounted

func sum(xs: Array[int], from: int = 0, to: int = -1) -> int:
	var acc = 0
	var last = len(xs) if to == -1 else to
	for i in range(from, last):
		acc += xs[i]
	return acc

func parse_text(source: String) -> ParserResult:
	var tag_regex = RegEx.new()
	tag_regex.compile("\\{([ps])=(-?\\d+(?:\\.\\d+)?)\\}")

	var clean: Array[String] = []
	var instructions: Array[ParserInstructionEntry] = []

	var clean_index = 0
	var regexMatch = tag_regex.search(source)
	while regexMatch:
		var i = regexMatch.get_start()
		var text = source.substr(0, i)
		var tag_type = regexMatch.get_string(1)
		var value = regexMatch.get_string(2).to_float()

		clean.append(text)
		clean_index += text.length()

		var instruction_type = "pause" if tag_type == "p" else "speed"
		instructions.append(
			ParserInstructionEntry.new(
				instruction_type,
				value,
				clean_index
			)
		)

	source = source.substr(regexMatch.get_end())
	regexMatch = tag_regex.search(source)

	return ParserOk.new(
		"".join(clean),
		instructions
		)	
