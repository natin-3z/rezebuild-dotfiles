-- Workspace rules wiki: https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Quando MONITOR1 / PRIMARY_MONITOR estiverem preenchidos em config/variables.lua,
-- os workspaces fixos serão vinculados automaticamente ao monitor principal.

if PRIMARY_MONITOR ~= "" then
    hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR, default = true })
end

if MONITOR1 ~= "" then
    hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true })
    hl.workspace_rule({ workspace = "2", monitor = MONITOR1, default = true, persistent = true })
    hl.workspace_rule({ workspace = "3", monitor = MONITOR1, default = true, persistent = true })
end

-- Exemplo para segundo monitor:
-- if MONITOR2 ~= "" then
--     hl.workspace_rule({ workspace = "4", monitor = MONITOR2, default = true, persistent = true })
--     hl.workspace_rule({ workspace = "5", monitor = MONITOR2, default = true, persistent = true })
--     hl.workspace_rule({ workspace = "6", monitor = MONITOR2, default = true, persistent = true })
-- end
