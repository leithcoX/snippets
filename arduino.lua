local ls = require("luasnip")
local s = ls.snippet
-- local as = require "luasnip.util.extend_decorator".apply(s, { snippetType = "autosnippet" })
-- local sn = ls.snippet_node
-- local isn = ls.indent_snippet_node
local t = ls.text_node
local i = ls.insert_node
-- local f = ls.function_node
-- local c = ls.choice_node
-- local d = ls.dynamic_node
-- local r = ls.restore_node
-- local events = require("luasnip.util.events")
-- local ai = require("luasnip.nodes.absolute_indexer")
-- local extras = require("luasnip.extras")
-- local l = extras.lambda
-- local rep = extras.rep
-- local p = extras.partial
-- local m = extras.match
-- local n = extras.nonempty
-- local dl = extras.dynamic_lambda
-- local fmt = require("luasnip.extras.fmt").fmt
-- local fmta = require("luasnip.extras.fmt").fmta
-- local conds = require("luasnip.extras.expand_conditions")
-- local postfix = require("luasnip.extras.postfix").postfix
-- local types = require("luasnip.util.types")
-- local parse = require("luasnip.util.parser").parse_snippet
-- local ms = ls.multi_snippet

return {
	-- Setup and Loop
	s("setup", {
		t("void setup()"),
		t({ "", "{" }),
		t({ "", "\t" }),
		i(1, "//Serial.begin(115200);"),
		t({ "", "", "\t" }),
		i(2),
		t({ "", "}" }),
	}),

	s("loop", {
		t("void loop()"),
		t({ "", "{" }),
		t({ "", "\t" }),
		i(1),
		t({ "", "}" }),
	}),

	-- Digital Write / Read
	s("dwh", {
		t("digitalWrite("),
		i(1, "13"),
		t(", "),
		i(2, "HIGH"),
		t(");"),
	}),

	s("dwl", {
		t("digitalWrite("),
		i(1, "13"),
		t(", "),
		i(2, "LOW"),
		t(");"),
	}),

	s("dr", {
		t("digitalRead("),
		i(1, "13"),
		t(");"),
	}),

	s("ar", {
		t("analogRead("),
		i(1, "13"),
		t(");"),
	}),

	-- PinMode
	s("pmi", {
		t("pinMode("),
		i(1, "13"),
		t(", "),
		i(2, "INPUT"),
		t(");"),
	}),

	s("pmo", {
		t("pinMode("),
		i(1, "13"),
		t(", "),
		i(2, "OUTPUT"),
		t(");"),
	}),

	-- Map
	s("map", {
		t("map("),
		i(1, "x"),
		t(", "),
		i(2, "0"),
		t(", "),
		i(3, "1023"),
		t(", "),
		i(4, "0"),
		t(", "),
		i(5, "255"),
		t(");"),
	}),

	-- Serial
	s("sr", {
		t("Serial.read();"),
	}),

	s("sp", {
		t("Serial.print("),
		i(1, '"hello"'),
		t(");"),
	}),

	s("spl", {
		t("Serial.println("),
		i(1, '"hello"'),
		t(");"),
	}),

	-- If / Else
	s("if", {
		t("if ("),
		i(1, "condition"),
		t({ ")", "{" }),
		t({ "", "\t" }),
		i(2),
		t({ "", "}" }),
	}),

	s("elif", {
		t("else if ("),
		i(1, "condition"),
		t({ ")", "{" }),
		t({ "", "\t" }),
		i(2),
		t({ "", "}" }),
	}),

	s("el", {
		t({ "else", "{" }),
		t({ "", "\t" }),
		i(1),
		t({ "", "}" }),
	}),
}
