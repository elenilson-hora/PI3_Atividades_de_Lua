local Tiro = require "tiro"
local Personagem = require "personagem"
local mensagem
local tiros
local inimigo
local player

function love.load()
    love.window.setMode(800, 600)
    love.window.setTitle("Shoot the enemy")

    mensagem = nil
    tiros = {}
    inimigo = Personagem(375, 480, true)
    player = Personagem(375, 80, false)
end

function love.keypressed(tecla)
    if tecla == "space" and not mensagem then
        table.insert(tiros, Tiro(player.x + player.largura / 2 - 4, player.y + player.altura, false))
    elseif tecla == "r" then
        love.load()
    end
end

function love.update(dt)
    if mensagem then
        return
    end

    dt = math.min(dt, 1 / 30)
    inimigo:update(dt)
    player:update(dt)
    inimigo.tempoTiro = inimigo.tempoTiro + dt

    if inimigo.tempoTiro >= 1 then
        inimigo.tempoTiro = 0
        table.insert(tiros, Tiro(inimigo.x + inimigo.largura / 2 - 4, inimigo.y - 16, true))
    end

    for i = #tiros, 1, -1 do
        local tiro = tiros[i]
        tiro:update(dt)

        local alvo = inimigo

        if tiro.doInimigo then
            alvo = player
        end

        if tiro:colidiu(alvo) then
            alvo:receberDano()
            table.remove(tiros, i)

            if player.vida <= 0 then
                mensagem = "Voce perdeu! R para reiniciar."
                break
            elseif inimigo.vida <= 0 then
                mensagem = "Voce venceu! R para reiniciar."
                break
            end
        elseif tiro.y + tiro.altura < 0 or tiro.y > love.graphics.getHeight() then
            table.remove(tiros, i)
        end
    end
end

function love.draw()
    player:draw()
    inimigo:draw()

    for _, tiro in ipairs(tiros) do
        tiro:draw()
    end

    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Inimigo: " .. inimigo.vida, 650, 20)
    love.graphics.print("Player: " .. player.vida, 20, 20)
    love.graphics.print("Setas: mover | Espaco: atirar | R: reiniciar", 20, 570)

    if mensagem then
        love.graphics.printf(mensagem, 0, 280, 800, "center")
    end
end
