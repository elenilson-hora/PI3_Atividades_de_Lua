local Object = require "classic"
local Shot = Object:extend()

function Shot:new(x, y, doInimigo)
    self.doInimigo = doInimigo
    self.velocidade = doInimigo and -350 or 500
    self.altura = 16
    self.largura = 8
    self.y = y
    self.x = x
end

function Shot:draw()
    love.graphics.setColor(1, 1, 0)
    love.graphics.rectangle("fill", self.x, self.y, self.largura, self.altura)
end

function Shot:update(dt)
    self.y = self.y + self.velocidade * dt
end

function Shot:colidiu(alvo)
    return self.y < alvo.y + alvo.altura and self.y + self.altura > alvo.y and self.x < alvo.x + alvo.largura and self.x + self.largura > alvo.x
end

return Shot
