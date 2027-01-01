local scenes = {
    { Name = "プロローグ「蛇足」", Scripts = { "CLAA01", "CLAA02" } },
    { Name = "共通「この新聞部には問題がある！」", Scripts = { "CLAA03", "CLAA04", "CLAA05", "CLAA06", "CLZZ99" } },
    {
        Name = "有村雛絵編「先輩って、お人よしですよね」",
        Scripts = {
            "CLAH01", "CLAH02", "CLAH03", "CLAH04", "CLAH05", "CLAH06",
            "CLAH07", "CLAH08", "CLAH09", "CLAH10", "CLAH11",
        },
    },
    { Name = "有村雛絵編「スクランブル交差点の中心で愛を語る」", Scripts = { "CLAH12" } },
    { Name = "有村雛絵編「一生逃がしませんよ〜」", Scripts = { "CLAH13" } },
    {
        Name = "香月華編「スマホに届いたメール」",
        Scripts = {
            "CLKA01", "CLKA02", "CLKA03", "CLKA04", "CLKA05", "CLKA06",
            "CLKA07", "CLKA08", "CLKA09", "CLKA10", "CLKA11",
        },
    },
    { Name = "香月華編「……お揃い、かも」", Scripts = { "CLKA12" } },
    {
        Name = "来栖乃々編「校内恋愛禁止令」",
        Scripts = {
            "CLKN01", "CLKN02", "CLKN03", "CLKN04", "CLKN05", "CLKN06",
            "CLKN07", "CLKN08", "CLKN09", "CLKN10", "CLKN11", "CLKN12",
            "CLKN13", "CLKN14", "CLKN15", "CLKN16",
        },
    },
    { Name = "来栖乃々編「いつか」", Scripts = { "CLKN17" } },
    { Name = "来栖乃々編「私らしく」", Scripts = { "CLKN18" } },
    { Name = "尾上世莉架編「世莉架の想い」", Scripts = { "CLSE01", "CLSE02", "CLSE03", "CLSE04", "CLSE05" } },
    { Name = "尾上世莉架編「愛とか恋とかそういったもの」", Scripts = { "CLSE06" } },
    {
        Name = "結衣＆結人編「二人のミルフィーユ」",
        Scripts = {
            "CLYU01", "CLYU02", "CLYU03", "CLYU04", "CLYU05", "CLYU06",
            "CLYU07", "CLYU08", "CLYU09", "CLYU10", "CLYU11", "CLYU12",
            "CLYU13", "CLYU14", "CLYU15", "CLYU16", "CLYU17", "CLYU18",
            "CLYU19", "CLYU20",
        },
    },
    { Name = "結衣＆結人編「普通の女の子にもどります！」", Scripts = { "CLYU21" } },
    { Name = "結衣＆結人編「大好きだよ」", Scripts = { "CLYU22" } },
    { Name = "インターミッション０１", Scripts = { "CLZZ01" } },
    { Name = "インターミッション０２", Scripts = { "CLZZ02" } },
    { Name = "インターミッション０３", Scripts = { "CLZZ03" } },
    { Name = "インターミッション０４", Scripts = { "CLZZ04" } },
    { Name = "インターミッション０５", Scripts = { "CLZZ05" } },
    { Name = "エピローグ", Scripts = { "CLZZ06" } },
};

local sceneNames = {};
for _, scene in ipairs(scenes) do
    for _, script in ipairs(scene.Scripts) do
        sceneNames[script] = scene.Name;
    end
end

root.Discord = root.Discord or {};
root.Discord.MenuText = "メニュー画面";
root.Discord.GameText = "プレイ中";
root.Discord.SceneNames = sceneNames;
