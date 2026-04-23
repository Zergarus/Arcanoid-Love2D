local circle = {}
circle.x = 300
circle.y = 200
circle.radius = 10
circle.vx = 150
circle.vy = 100

local player = {}
player.x = 300
player.y = 500
player.w = 150
player.h = 90
player.vx = 200

local WIN_WIDTH = 1024
local WIN_HEIGHT = 720
local collision

function love.load()
	love.window.setMode(WIN_WIDTH, WIN_HEIGHT)
end

-- Increase the size of the rectangle every frame.
function love.update(dt)
	if love.keyboard.isDown("left") then
		if player.x - player.vx * dt > 0 then
			player.x = player.x - player.vx * dt
		end
	end

	if love.keyboard.isDown("right") then
		if player.x + player.w + player.vx * dt < WIN_WIDTH then
			player.x = player.x + player.vx * dt
		end
	end

	if collision ~= false then
		print(collision)
		collision = false
	else
		collision = CheckCollision(player.x, player.y, player.w, player.h, circle.x, circle.y, circle.radius)
	end
	if collision then
		if collision == "horizontal" then
			circle.vy = circle.vy * -1
		end
		if collision == "vertical" then
			circle.vx = circle.vx * -1
		end
	end
	circle.x = circle.x + circle.vx * dt
	circle.y = circle.y + circle.vy * dt
end

function love.draw()
	love.graphics.setColor(0, 0.4, 0.4)
	love.graphics.circle("fill", circle.x, circle.y, circle.radius)
	love.graphics.rectangle("fill", player.x, player.y, player.w, player.h)

	love.graphics.setColor(1, 1.4, 0.4)
	love.graphics.line(player.x, player.y, player.x, player.h + player.y)
	love.graphics.line(player.x + player.w, player.y, player.x + player.w, player.h + player.y)
end

function CheckCollision(player_x, player_y, player_w, player_h, ball_x, ball_y, ball_r)
	if
		ball_x + ball_r >= player_x
		and ball_y > player_y
		and ball_x + ball_r < player_x + player_w
		and ball_y + ball_r > player_y
		and ball_y + ball_r < player_y + player_h
	then
		circle.x = player.x - circle.radius
		return "vertical"
	end
	if
		player_x + player_w <= ball_x + ball_r
		and ball_x - ball_r < player_x + player_w
		and ball_y + ball_r > player_y
		and ball_y + ball_r < player_y + player_h
	then
		circle.x = player.x + player.w + circle.radius
		return "vertical"
	end

	if
		(
			player_x < ball_x + ball_r
			and ball_x + ball_r < player_x + player_w
			and player_y < ball_y + ball_r
			and ball_y + ball_r < player_y + player_h
		)
		or (player_x < ball_x - ball_r and ball_x - ball_r < player_x + player_w and player_y < ball_y - ball_r and ball_y - ball_r < player_y + player_h)
		or ball_y + ball_r >= WIN_HEIGHT
		or ball_y - ball_r <= 0
	then
		return "horizontal"
	end

	if ball_x + ball_r >= WIN_WIDTH or ball_x - ball_r <= 0 then
		return "vertical"
	end
	return false
	--[[
	if
		(
			player_x < ball_x + ball_r
			and ball_x < player_x + player_w
			and player_y < ball_y + ball_r
			and ball_y < player_y + player_h
		)
		or ball_y + ball_r <= 0
		or ball_x + ball_r >= WIN_WIDTH
		or ball_x + ball_r <= 0
		or ball_y + ball_r >= WIN_HEIGHT
	then
		return true
	else
		return false
	end
]]
end
