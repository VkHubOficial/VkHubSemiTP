-- [[ CARREGADOR ULTRA-RÁPIDO & PING OPTIMIZER ]] --

-- Ajuste de Rede (Ping) sem travar o jogo
local settings = settings()
settings.Network.IncomingReplicationLag = -1
game:GetService("Lighting").GlobalShadows = false

-- Lista de scripts para execução simultânea
local scripts = {
    "https://pastefy.app/m0s1IIEL/raw",
    "https://pastefy.app/EpfIWhHI/raw",
    "https://pastefy.app/nVBNA25O/raw"
}

-- Carregamento em Paralelo (Sem travar a CPU)
for _, url in ipairs(scripts) do
    task.spawn(function()
        local success, result = pcall(function()
            return loadstring(game:HttpGet(url))()
        end)
        
        if success then
            print("Sucesso ao carregar: " .. url)
        else
            warn("Erro ao carregar script (" .. url .. "): " .. tostring(result))
        end
    end)
end

print("Todos os 3 scripts foram iniciados com otimização de Ping!")
