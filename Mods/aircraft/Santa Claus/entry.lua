local root = current_mod_path
local title = _("DCS Santa Claus AI by Yaja")
declare_plugin("santas_sleigh", {
    displayName = title,
    fileMenuName = title,
    info = _("AI sleigh with nine reindeer."),
    developerName = "Yaja",
    version = "1.0.0",
    state = "installed",
    installed = true,
    dirName = root,
    Skins = { { name = title, dir = "Skins/1" } },
})
mount_vfs_model_path(root .. "/Shapes")
mount_vfs_liveries_path(root .. "/Liveries")
for _, folder in ipairs({"Textures/santas_team.zip", "ImagesGUI", "Skins/1/ME"}) do
    mount_vfs_texture_path(root .. "/" .. folder)
end
dofile(root .. "/santas_sleigh_attachments.lua")
dofile(root .. "/santas_sleigh.lua")
plugin_done()
