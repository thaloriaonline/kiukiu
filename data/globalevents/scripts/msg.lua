function onThink(interval, lastExecution)
MENSAGEM = {
"Make your donation and help the server grow - https://tibao.online/donate",
"Go premium and enjoy all the benefits -> https://tibao.online/premium",

}
doBroadcastMessage(MENSAGEM[math.random(1,#MENSAGEM)],19)
return TRUE
end