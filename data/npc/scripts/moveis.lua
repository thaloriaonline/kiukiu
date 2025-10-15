local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) 	npcHandler:onCreatureSay(cid, type, msg) end
function onThink() 						npcHandler:onThink() end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

-- Items Rookgaard by Rodrigo (Nottinghster)

	-- Itens para comprar

	shopModule:addBuyableItem({'wooden chair'},3901,15,'barrel') -- Barril Falta a Caixa
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser') -- Dresser Falta a Caixa
	shopModule:addBuyableItem({'box'},1739,10,'box') -- Box OK
	shopModule:addBuyableItem({'large trunk'},1750,18,'large trunk')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	shopModule:addBuyableItem({'dresser'},1724,70,'dresser')
	

npcHandler:addModule(FocusModule:new())


large trunk,1750,18;drawer,1716,18;locker,1732,30;Trough,1728,10;blue round pillow,1690,25;red round pillow,1691,25;purple round pillow,1692,25;small turqoise pillow,1683,20;blue tapestry,1872,25;green tapestry,1860,25;orange tapestry,1866,25;purple tapestry,1857,25;red tapestry,1869,25;white tapestry,1880,25;yellow tapestry,1863,25;
red cushioned chair kit,3903,40;green cushioned chair kit,3904,40;wooden chair kit,3901,15;rocking chair kit,3928,25;sofa chair kit,3902,55;barrel kit,3916,12;bookcase kit,3938,70;box kit,5086,10;chest kit,3925,10;crate kit,3930,10;drawer kit,3921,18;dresser kit,3932,25;locker kit,3934,30;trough kit,3935,7;bird cage kit,3918,50;coal basin kit,3908,25;globe kit,3927,50;table lamp kit,3937,35;water pipe,2099,40;flower bowl,2102,6;god flowers,2100,5;honey flower,2103,5;indoor plant kit,3929,8;potted flower,2104,5;harp kit,3917,50;piano kit,3926,200;/ pillow,1681,25;green pillow,1679,25;heart pillow,1685,30;red pillow,1680,25;round blue pillow,1686,25;round purple pillow,1692,25;round red pillow,1687,25;round turquoise pillow,1693,25;white pillow,1684,20;round green pillow,1688,25;round yellow pillow,1689,25;barrel kit,3916,12;blue round pillow,1690,25;red round pillow,1691,25;purple round pillow,1692,25;small turqoise pillow,1683,20;blue tapestry,1872,25;green tapestry,1860,25;orange tapestry,1866,25;purple tapestry,1857,25;red tapestry,1869,25;white tapestry,1880,25;yellow tapestry,1863,25;big table kit,3909,30;round table kit,3911,25;small table kit,3912,20;square table kit,3910,25;

amphora,2023,4,0;vase,2008,3,0" />
barrel,1774,12;dresser,1724,70;box,1738,10;large trunk,1750,18;drawer,1716,18;locker,1732,30;Trough,1728,10;blue round pillow,1690,25;red round pillow,1691,25;purple round pillow,1692,25;small turqoise pillow,1683,20;blue tapestry,1872,25;green tapestry,1860,25;orange tapestry,1866,25;purple tapestry,1857,25;red tapestry,1869,25;white tapestry,1880,25;yellow tapestry,1863,25;" />
exotic flowers,2107,300;indoor plant kit,3937,8;god flowers,2100,5;flower bowl,2102,6;honey flower,2103,5;potted flower,2104,5;" />
blue pillow,1686,25;green pillow,1688,25;heart pillow,1685,30;red pillow,1687,25;round blue pillow,1690,25;round purple pillow,1692,25;round red pillow,1691,25;Round Turquoise Pillow,1693,25;small blue pillow,1681,20;small green pillow,1679,20;small orange pillow,1682,20;small purple pillow,1678,20;small red pillow,1680,20;Small Turquoise Pillow,1683,20;small white pillow,1684,20;yellow pillow,1689,25;blue tapestry,1872,25;green tapestry,1860,25;orange tapestry,1866,25;purple tapestry,1857,25;red tapestry,1869,25;white tapestry,1880,25;yellow tapestry,1863,25;" />
big table kit,3909,35;round table kit,3911,25;small table kit,3912,20;square table kit,3910,25;" />
round mirror,1845,40;castle picture,1852,50;people picture,1854,50;gold picture,1853,50;" />
barrel,1774,12;dresser,1724,70;box,1739,10;large trunk,1750,18;drawer,1716,18;locker,1732,30;Trough,1728,10;" />





