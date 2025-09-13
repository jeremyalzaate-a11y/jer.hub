LocalScript
-- Obtén el jugador y el personaje
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
-- Ajustar la velocidad del personaje
local speed = 50 -- Ajusta la velocidad según lo que quieras
-- Evento que se activa cuando presionas la tecla de correr (Shift por ejemplo)
local userInputService = game:GetService("UserInputService")
local runSpeed = 16 -- Velocidad normal de caminar
local sprintSpeed = speed -- Velocidad al correr
-- Evento de salto infinito
local jumpHeight = 100 -- Ajusta la altura del salto
-- Función para cambiar la velocidad al correr
userInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.UserInputType == Enum.UserInputType.Keyboard then
-- Si presionas Shift, corres más rápido
if input.KeyCode == Enum.KeyCode.LeftShift then
humanoid.WalkSpeed = sprintSpeed
end
end
end)
userInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Keyboard then
-- Si dejas de presionar Shift, vuelves a caminar normalmente
if input.KeyCode == Enum.KeyCode.LeftShift then
humanoid.WalkSpeed = runSpeed
end
end
end)
-- Hacer salto infinito
local function infiniteJump()
while true do
if humanoid:GetState() == Enum.HumanoidStateType.Seated or humanoid:GetState() == Enum.HumanoidStateType.Physics then
humanoid:ChangeState(Enum.HumanoidStateType.Physics)
end
humanoid:Move(Vector3.new(0, jumpHeight, 0)) -- Salta con la altura definida
wait(0.1) -- Espacio entre saltos para no saturar el juego
end
end
-- Inicia el salto infinito cuando el personaje está listo
if humanoid and humanoid.Health > 0 then
infiniteJump()
end
