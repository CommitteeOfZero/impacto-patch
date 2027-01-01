local scenes = {
    { Name = "Introductory Chu☆Chu!", Scripts = { "CHLCC_AA00" } },
    {
        Name = "Let’s All Chu☆Chu!",
        Scripts = {
            "CHLCC_AA01", "CHLCC_AA02", "CHLCC_AA03", "CHLCC_AA04", "CHLCC_AA05", "CHLCC_AA06",
            "CHLCC_AA07", "CHLCC_AA08", "CHLCC_AA09", "CHLCC_AA10", "CHLCC_AA11", "CHLCC_AA12",
            "CHLCC_AA13", "CHLCC_AA14", "CHLCC_AA15", "CHLCC_AA16", "CHLCC_AA17", "CHLCC_AA18",
            "CHLCC_AA19",
        },
    },
    { Name = "Seira Chu☆Chu!", Scripts = { "CHLCC_AA20" } },
    {
        Name = "Ayase Chu☆Chu!",
        Scripts = {
            "CHLCC_AY01", "CHLCC_AY02", "CHLCC_AY03", "CHLCC_AY04", "CHLCC_AY05", "CHLCC_AY06",
            "CHLCC_AY07", "CHLCC_AY08", "CHLCC_AY09",
        },
    },
    {
        Name = "Kozue Chu☆Chu!",
        Scripts = {
            "CHLCC_KO01", "CHLCC_KO02", "CHLCC_KO03", "CHLCC_KO04", "CHLCC_KO05", "CHLCC_KO06",
            "CHLCC_KO07", "CHLCC_KO08", "CHLCC_KO09", "CHLCC_KO10",
        },
    },
    {
        Name = "Nanami Chu☆Chu!",
        Scripts = {
            "CHLCC_NA01", "CHLCC_NA02", "CHLCC_NA03", "CHLCC_NA04", "CHLCC_NA05", "CHLCC_NA06",
            "CHLCC_NA07", "CHLCC_NA08", "CHLCC_NA09",
        },
    },
    {
        Name = "Rimi Chu☆Chu!",
        Scripts = {
            "CHLCC_RI01", "CHLCC_RI02", "CHLCC_RI03", "CHLCC_RI04", "CHLCC_RI05", "CHLCC_RI06",
            "CHLCC_RI07", "CHLCC_RI08", "CHLCC_RI09",
        },
    },
    {
        Name = "Sena Chu☆Chu!",
        Scripts = {
            "CHLCC_SE01", "CHLCC_SE02", "CHLCC_SE03", "CHLCC_SE04", "CHLCC_SE05", "CHLCC_SE06",
            "CHLCC_SE07",
        },
    },
    {
        Name = "Yua Chu☆Chu!",
        Scripts = {
            "CHLCC_YU01",
        },
    },
    {
        Name = "Yua Chu☆Chu! (A)",
        Scripts = {
            "CHLCC_YU02A", "CHLCC_YU03A", "CHLCC_YU04A", "CHLCC_YU05A", "CHLCC_YU06A",
            "CHLCC_YU07A", "CHLCC_YU08A", "CHLCC_YU09A",
        },
    },
    {
        Name = "Yua Chu☆Chu! (B)",
        Scripts = {
            "CHLCC_YU02B", "CHLCC_YU03B", "CHLCC_YU04B", "CHLCC_YU05B", "CHLCC_YU06B", "CHLCC_YU07B",
            "CHLCC_YU08B", "CHLCC_YU09B",
        },
    },
};

local sceneNames = {};
for _, scene in ipairs(scenes) do
    for _, script in ipairs(scene.Scripts) do
        sceneNames[script] = scene.Name;
    end
end

root.Discord = root.Discord or {};
root.Discord.MenuText = "In the menus";
root.Discord.GameText = "In game";
root.Discord.SceneNames = sceneNames;
