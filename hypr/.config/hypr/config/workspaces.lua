-- Workspace rules wiki: https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Quando MONITOR1 / MONITOR2 / PRIMARY_MONITOR estiverem preenchidos em config/variables.lua
-- (ou em config/local.lua), as workspaces fixas serão vinculadas automaticamente aos monitores.

if PRIMARY_MONITOR ~= "" then
    hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR })
end

if MONITOR1 ~= "" then
    hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true })
    hl.workspace_rule({ workspace = "2", monitor = MONITOR1, persistent = true })
    hl.workspace_rule({ workspace = "3", monitor = MONITOR1, persistent = true })
    hl.workspace_rule({ workspace = "4", monitor = MONITOR1, persistent = true })
    hl.workspace_rule({ workspace = "5", monitor = MONITOR1, persistent = true })
    hl.workspace_rule({ workspace = "6", monitor = MONITOR1, persistent = true })
end

if MONITOR2 ~= "" then
    hl.workspace_rule({ workspace = "7", monitor = MONITOR2, default = true, persistent = true })
    hl.workspace_rule({ workspace = "8", monitor = MONITOR2, persistent = true })
    hl.workspace_rule({ workspace = "9", monitor = MONITOR2, persistent = true })
end
