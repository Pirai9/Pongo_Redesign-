

Ball = Class{}

function Ball:init(x, y, width, height)
    self.x = x
    self.y = y
    self.width = width
    self.height = height






    self.rotation = 0
    self.angularVelocity = 0
    self.dy = 0
    self.dx = 0
end

function Ball:collides(paddle)
    -- circle-rectangle collision using closest-point test
    local ballCenterX = self.x + self.width / 2
    local ballCenterY = self.y + self.height / 2
    local radius = self.width / 2

    local closestX = math.max(paddle.x, math.min(ballCenterX, paddle.x + paddle.width))
    local closestY = math.max(paddle.y, math.min(ballCenterY, paddle.y + paddle.height))

    local dx = ballCenterX - closestX
    local dy = ballCenterY - closestY

    return dx * dx + dy * dy <= radius * radius
end

function Ball:reset()
    self.x = VIRTUAL_WIDTH / 2 - self.width / 2
    self.y = VIRTUAL_HEIGHT / 2 - self.height / 2
    self.dx = 0
    self.dy = 0
    self.rotation = 0
    self.angularVelocity = 0
end

function Ball:update(dt)
    self.x = self.x + self.dx * dt
    self.y = self.y + self.dy * dt
    self.rotation = self.rotation + self.angularVelocity * dt
    self.angularVelocity = self.angularVelocity * 0.995
end

function Ball:render()
    if ballImage then
        local iw = ballImage:getWidth()
        local ih = ballImage:getHeight()
        local sx = self.width / iw
        local sy = self.height / ih
        local cx = self.x + self.width / 2
        local cy = self.y + self.height / 2
        love.graphics.draw(ballImage, cx, cy, self.rotation, sx, sy, iw / 2, ih / 2)
    else
        love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
    end
end