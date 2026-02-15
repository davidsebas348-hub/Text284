local workspace = game:GetService("Workspace")

local function activateLavash()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("MeshPart")
		and obj.Name == "Lavash"
		and obj.Parent
		and obj.Parent.Name == "Done" then
			
			local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
			if prompt then
				-- Forzar Enabled en true
				prompt.Enabled = true
				
				-- Activarlo aunque estuviera en false
				pcall(function()
					fireproximityprompt(prompt)
				end)
				
				print("Lavash activado")
			end
		end
	end
end

activateLavash()
