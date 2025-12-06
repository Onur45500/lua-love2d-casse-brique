io.stdout:setvbuf("no")

if arg[#arg] == "-debug" then
    require("mobdebug").start()
end

local pad = {}
pad.x = 0
pad.y = 0
pad.width = 100
pad.height = 20

local balle = {}
balle.x = 0
balle.y = 0
balle.colle = true
balle.radius = 10
balle.vitesse_x = 200
balle.vitesse_y = -200

function Demarre()
    print("Demarre function called")
    balle.colle = true

    niveau = {}
    
    for l = 1, 5 do
        niveau[l] = {}
        for c = 1, 10 do
            niveau[l][c] = 1
        end
    end
end

function love.load()
    hauteur = love.graphics.getHeight()
    largeur = love.graphics.getWidth()

    love.window.setTitle("Casse-briques")
    love.window.setMode(800, 600)

    pad.y = hauteur - pad.height

    balle.x = pad.x + pad.width / 2
    balle.y = pad.y - balle.radius

    Demarre()
end

function love.update(dt)
    pad.x = love.mouse.getX() - pad.width / 2

    if pad.x < 0 then
        pad.x = 0
    elseif pad.x + pad.width > largeur then
        pad.x = largeur - pad.width
    end

    if balle.colle then
        balle.x = pad.x + pad.width / 2
        balle.y = pad.y - balle.radius
    else
        balle.x = balle.x + balle.vitesse_x * dt
        balle.y = balle.y + balle.vitesse_y * dt
        if balle.x - balle.radius < 0 then
            balle.vitesse_x = -balle.vitesse_x
            balle.x = balle.radius
        elseif balle.x + balle.radius > largeur then
            balle.vitesse_x = -balle.vitesse_x
            balle.x = largeur - balle.radius
        end
        if balle.y - balle.radius < 0 then
            balle.vitesse_y = -balle.vitesse_y
            balle.y = balle.radius
        end
        if balle.y + balle.radius > hauteur then
            balle.colle = true
            balle.vitesse_y = -200
            balle.vitesse_x = 200
        end
        if balle.y + balle.radius >= pad.y and
           balle.x + balle.radius >= pad.x and
           balle.x - balle.radius <= pad.x + pad.width then
            balle.vitesse_y = -balle.vitesse_y
            balle.y = pad.y - balle.radius
        end
        
        local ligne = math.floor((balle.y - 50) / 30) + 1
        local colonne = math.floor(balle.x / 80) + 1
        if ligne >= 1 and ligne <= #niveau and colonne >= 1 and colonne <= #niveau[ligne] then
            if niveau[ligne][colonne] == 1 then
                niveau[ligne][colonne] = 0
                balle.vitesse_y = -balle.vitesse_y
            end
        end
    end

    if love.mouse.isDown(1) then
        balle.colle = false
    end
end

function love.draw()
    love.graphics.rectangle("fill", pad.x, pad.y, pad.width, pad.height)
    love.graphics.circle("fill", balle.x, balle.y, balle.radius)

    local bx, by = 0, 0 
    for l = 1, #niveau do
        for c = 1, #niveau[l] do
            if niveau[l][c] == 1 then
                bx = (c - 1) * 80
                by = (l - 1) * 30 + 50
                love.graphics.rectangle("fill", bx, by, 78, 28)
            end
        end
    end
end
