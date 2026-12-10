-- Real brand logos for coding agents in Tern's left sidebar & tabs.
local icons = {
	{ "agy", "provider-google-antigravity" },
	{ "claude", "provider-anthropic" },
	{ "codex", "provider-openai" },
	{ "gemini", "provider-gemini" },
	{ "copilot", "provider-github-copilot" },
}

for _, pair in ipairs(icons) do
	pcall(tern.chrome.program_icon, pair[1], pair[2])
end
