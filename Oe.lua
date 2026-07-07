local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "JOKER | Ölümcül Dokunuş", KeySystem = false})
local Tab = Window:CreateTab("JOKER GÜCÜ", 4483362458)

-- Tek Vuruşta Ölüm (İttiğin an canı sıfırla)
Tab:CreateToggle({
   Name = "Ölümcül İtme (One-Hit Kill)",
   Callback = function(Value)
      _G.OneHitKill = Value
      -- İtme veya saldırı anını dinle
      game:GetService("RunService").Stepped:Connect(function()
         if _G.OneHitKill then
            for _, player in pairs(game.Players:GetPlayers()) do
               if player ~= game.Players.LocalPlayer and player.Character then
                  local humanoid = player.Character:FindFirstChild("Humanoid")
                  -- Karakter senin çok yakınındaysa (temas ediyorsan) canını sıfırla
                  local dist = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                  if dist < 10 and humanoid then
                     humanoid.Health = 0
                  end
               end
            end
         end
      end)
   end,
})
