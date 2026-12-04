local Object = require "classic"
local Personagem = Object:extend()

function Personagem:new(x, y, inimigo)
    self.tempoTiro = 0
    self.direcao = 1
    self.inimigo = inimigo
    self.velocidade = inimigo and 200 or 300
    self.vida = 100
    self.altura = 50
    self.largura = 50
    self.y = y
    self.x = x
end

function Personagem:draw()
    if self.inimigo then
        love.graphics.setColor(1, 0.2, 0.2)
    else
        love.graphics.setColor(0.2, 0.6, 1)
    end

    love.graphics.rectangle("fill", self.x, self.y, self.largura, self.altura)
end

function Personagem:receberDano()
    self.vida = math.max(0, self.vida - 10)

    if self.inimigo then
        self.velocidade = self.velocidade * 0.9
    end
end

function Personagem:update(dt)
    if self.inimigo then
        self.x = self.x + self.velocidade * self.direcao * dt

        if self.x <= 0 then
            self.x = 0
            self.direcao = 1
        elseif self.x + self.largura >= love.graphics.getWidth() then
            self.x = love.graphics.getWidth() - self.largura
            self.direcao = -1
        end
    else
        if love.keyboard.isDown("left") then
            self.x = self.x - self.velocidade * dt
        elseif love.keyboard.isDown("right") then
            self.x = self.x + self.velocidade * dt
        end

        self.x = math.max(0, math.min(love.graphics.getWidth() - self.largura, self.x))
    end
end

return Personagem
