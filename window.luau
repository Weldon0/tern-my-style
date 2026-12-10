-- Real brand logos for coding agents in Tern's left sidebar & tabs.
local icons = {
	{ "agy", "provider-google-antigravity" },
	{ "agent", "provider-google-antigravity" },
	{ "claude", "provider-anthropic" },
	{ "codex", "provider-openai" },
	{ "gemini", "provider-gemini" },
	{ "copilot", "provider-github-copilot" },
}

for _, pair in ipairs(icons) do
	pcall(tern.chrome.program_icon, pair[1], pair[2])
end

-- Prevent Overseer's docked "Projects" split pane from hijacking a tab's title
-- in the left sidebar when clicked.
local lastRealTitle = {}
tern.chrome.tab_title(function(tab)
	if not tab then return nil end
	if tab.title and tab.title ~= "" and tab.title ~= "Projects" then
		lastRealTitle[tab.id] = tab.title
		return nil
	end
	if tab.title == "Projects" and (tab.panes or 0) > 1 then
		if lastRealTitle[tab.id] then
			return lastRealTitle[tab.id]
		end
		if tab.cwd and tab.cwd ~= "" then
			return string.match(tab.cwd, "([^/]+)/*$") or tab.cwd
		end
	end
	return nil
end)

tern.chrome.status(function()
	return { { text = "Projects", icon = "branch", command = "plugin.overseer.projects" } }
end)

