-- BloxFruits_DeltaHub | Jeu : Blox Fruits | Auteur : CreateurRoblox
-- PlaceId de référence : 2753915549 | Généré avec DeltaStudio

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
do
    local tries = 0
    while not LocalPlayer and tries < 50 do
        tries += 1
        task.wait(0.1)
        LocalPlayer = Players.LocalPlayer
    end
end

local ok, err = pcall(function()
    local Etat = {
        AutoWin = false,
        AutoFarm = false,
        AutoQuete = false,
        AutoCollect = false,
        AutoStats = false,
        RadarVisuel = false,
        ZoneSure = false,
        MirageAutoHop = false,
        MirageAutoTp = false,
        MirageAutoGear = false,
        SilentAimPvp = false,
        AntiStun = false,
        GachaLuck = false,
        AutoRollGacha = false,
        InfMoney = false,
        AutoBeliChest = false,
        NoCooldown = false,
        AutoSpamAttaques = false,
        TradeFreeze = false,
        Aimbot = false,
        Triggerbot = false,
        Ragebot = false,
        BallNoclip = false,
        Physique = false,
        SautInfini = false,
        Noclip = false,
        FullBright = false
    }

    local function getHumanoid()
        local char = LocalPlayer.Character
        return char and char:FindFirstChildOfClass("Humanoid")
    end

    local function getRoot()
        local char = LocalPlayer.Character
        return char and char:FindFirstChild("HumanoidRootPart")
    end

    local function deplacerVers(cibleCFrame)
        local root = getRoot()
        if not root then return end
        local distance = (root.Position - cibleCFrame.Position).Magnitude
        local duree = math.clamp(distance / 280, 0.15, 3)
        local tween = TweenService:Create(root, TweenInfo.new(duree), { CFrame = cibleCFrame })
        tween:Play()
    end

    local TRADE_FREEZE_LOCK_JUMP = true
    local TRADE_FREEZE_BLOCK_CANCEL = true
    -- Blox Fruits : Freeze Trade Table (Bloquer Saut & Annuler sur la table de trade · Troll)
    local PlayersTrade = game:GetService("Players")
    local RunServiceTrade = game:GetService("RunService")
    local ReplicatedStorageTrade = game:GetService("ReplicatedStorage")
    local UserInputTrade = game:GetService("UserInputService")
    local StarterGuiTrade = game:GetService("StarterGui")
    local LocalPlayerTrade = PlayersTrade.LocalPlayer
    do
        local tries = 0
        while not LocalPlayerTrade and tries < 50 do
            tries += 1
            task.wait(0.1)
            LocalPlayerTrade = PlayersTrade.LocalPlayer
        end
    end

    local TRADE_FREEZE_LOCK_JUMP = (TRADE_FREEZE_LOCK_JUMP ~= false)
    local TRADE_FREEZE_BLOCK_CANCEL = (TRADE_FREEZE_BLOCK_CANCEL ~= false)
    local tradeFreezeStatutLabelRef = nil
    local estSandboxTrade = (identifyexecutor and identifyexecutor() == "DeltaStudio Sandbox")

    local cibleTradeActuelle = nil
    local siegeTradeCible = nil
    local sauvegardeCibleTrade = {}
    local sauvegardeBoutonsTrade = {}

    local function majStatutTradeFreeze(txt)
        if tradeFreezeStatutLabelRef then
            tradeFreezeStatutLabelRef.Text = "Trade Freeze : " .. txt
        end
    end

    local function estNomTableOuSiegeTrade(inst)
        if not inst then return false end
        local nom = string.lower(tostring(inst.Name or ""))
        if string.find(nom, "trade") or string.find(nom, "table") or string.find(nom, "chair") or string.find(nom, "seat") then
            return true
        end
        local p = inst.Parent
        if p then
            local pNom = string.lower(tostring(p.Name or ""))
            if string.find(pNom, "trade") or string.find(pNom, "cafe") or string.find(pNom, "mansion") then
                return true
            end
        end
        return false
    end

    local function trouverCibleTableTrade()
        local monChar = LocalPlayerTrade.Character
        local monRoot = monChar and monChar:FindFirstChild("HumanoidRootPart")
        local monHum = monChar and monChar:FindFirstChildOfClass("Humanoid")
        local monSiege = monHum and monHum.SeatPart
        local refPos = (monSiege and monSiege.Position) or (monRoot and monRoot.Position)

        local meilleurJoueur = nil
        local meilleurSiege = nil
        local meilleureDist = 36

        for _, plr in ipairs(PlayersTrade:GetPlayers()) do
            if plr ~= LocalPlayerTrade and plr.Character then
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                local root = plr.Character:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 then
                    local seat = hum.SeatPart
                    if seat and estNomTableOuSiegeTrade(seat) then
                        if not refPos then
                            return plr, seat
                        end
                        local d = (root.Position - refPos).Magnitude
                        if d <= 36 and d < meilleureDist then
                            meilleureDist = d
                            meilleurJoueur = plr
                            meilleurSiege = seat
                        end
                    elseif refPos then
                        local d = (root.Position - refPos).Magnitude
                        if d <= 26 and d < meilleureDist then
                            meilleureDist = d
                            meilleurJoueur = plr
                            meilleurSiege = nil
                        end
                    end
                end
            end
        end

        if not meilleurJoueur and estSandboxTrade then
            for _, plr in ipairs(PlayersTrade:GetPlayers()) do
                if plr ~= LocalPlayerTrade then
                    return plr, nil
                end
            end
        end

        return meilleurJoueur, meilleurSiege
    end

    local function trouverSiegeTradeProche(pos)
        if not pos then return nil end
        local okDesc, liste = pcall(function()
            return workspace:GetDescendants()
        end)
        if not okDesc or type(liste) ~= "table" then return nil end
        local meilleur, minD = nil, 24
        for _, obj in ipairs(liste) do
            if obj and obj.IsA and obj:IsA("Seat") and estNomTableOuSiegeTrade(obj) then
                local d = (obj.Position - pos).Magnitude
                if d < minD then
                    minD = d
                    meilleur = obj
                end
            end
        end
        return meilleur
    end

    local function estDansTradeGui(ui, estBoutonSaut)
        local cur = ui
        local contientTrade = false
        local dansTouchGui = false
        for _ = 1, 8 do
            if not cur then break end
            local n = string.lower(tostring(cur.Name or ""))
            if string.find(n, "bloxfruits") or string.find(n, "deltahub") or string.find(n, "fakebloxfruitshop") or string.find(n, "deltamirage") or n == "delta_toggle" then
                return false
            end
            if string.find(n, "trade") then
                contientTrade = true
            end
            if string.find(n, "touchgui") then
                dansTouchGui = true
            end
            cur = cur.Parent
        end
        if estBoutonSaut then
            return dansTouchGui
        end
        return contientTrade
    end

    local function verrouillerGuiTradeClient(bloquer)
        local racines = {}
        local pGui = LocalPlayerTrade:FindFirstChild("PlayerGui")
        if pGui then table.insert(racines, pGui) end
        pcall(function()
            local cg = game:GetService("CoreGui")
            if cg then table.insert(racines, cg) end
        end)

        for _, racine in ipairs(racines) do
            local okDesc, desc = pcall(function()
                return racine:GetDescendants()
            end)
            if okDesc and type(desc) == "table" then
                for _, ui in ipairs(desc) do
                    if ui and ui.IsA and ui:IsA("GuiButton") then
                        local nomBas = string.lower(tostring(ui.Name or ""))
                        local txtBas = ""
                        pcall(function()
                            if ui.Text then txtBas = string.lower(tostring(ui.Text)) end
                        end)
                        local estBoutonSaut = string.find(nomBas, "jumpbutton") ~= nil
                        local estBoutonAnnuler = (
                            string.find(nomBas, "cancel") or string.find(nomBas, "decline") or
                            string.find(nomBas, "leave") or string.find(nomBas, "exit") or
                            string.find(txtBas, "cancel") or string.find(txtBas, "decline") or
                            string.find(txtBas, "annuler")
                        ) ~= nil
                        if (estBoutonSaut or estBoutonAnnuler) and estDansTradeGui(ui, estBoutonSaut) then
                            pcall(function()
                                if bloquer then
                                    if (estBoutonAnnuler and TRADE_FREEZE_BLOCK_CANCEL) or (estBoutonSaut and TRADE_FREEZE_LOCK_JUMP) then
                                        if not sauvegardeBoutonsTrade[ui] then
                                            sauvegardeBoutonsTrade[ui] = {
                                                Active = ui.Active,
                                                AutoColor = ui.AutoButtonColor,
                                                Text = ui.Text
                                            }
                                        end
                                        ui.Active = false
                                        ui.AutoButtonColor = false
                                        if ui:IsA("TextButton") and (string.find(nomBas, "cancel") or string.find(txtBas, "cancel") or string.find(txtBas, "annuler")) then
                                            ui.Text = "FREEZE LOCKED"
                                        end
                                    end
                                elseif sauvegardeBoutonsTrade[ui] then
                                    local sv = sauvegardeBoutonsTrade[ui]
                                    ui.Active = sv.Active
                                    ui.AutoButtonColor = sv.AutoColor
                                    if ui:IsA("TextButton") and sv.Text then
                                        ui.Text = sv.Text
                                    end
                                    sauvegardeBoutonsTrade[ui] = nil
                                end
                            end)
                        end
                    end
                end
            end
        end
    end

    local function restaurerCibleTradeFreeze()
        if cibleTradeActuelle and cibleTradeActuelle.Character then
            local char = cibleTradeActuelle.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")
            local sv = sauvegardeCibleTrade[cibleTradeActuelle]
            if hum and sv then
                pcall(function()
                    hum.WalkSpeed = sv.WalkSpeed or 16
                    hum.JumpPower = sv.JumpPower or 50
                    if hum.JumpHeight ~= nil then hum.JumpHeight = sv.JumpHeight or 7.2 end
                end)
            end
            if root then
                pcall(function()
                    root.Anchored = false
                end)
            end
        end
        cibleTradeActuelle = nil
        siegeTradeCible = nil
        verrouillerGuiTradeClient(false)
    end

    local function maintenirFreezePartenaire()
        if not Etat.TradeFreeze then return end
        if not cibleTradeActuelle or not cibleTradeActuelle.Character then
            cibleTradeActuelle, siegeTradeCible = trouverCibleTableTrade()
        end
        if not cibleTradeActuelle then
            majStatutTradeFreeze("En attente sur table...")
            return
        end

        local char = cibleTradeActuelle.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if hum then
            if not sauvegardeCibleTrade[cibleTradeActuelle] then
                sauvegardeCibleTrade[cibleTradeActuelle] = {
                    WalkSpeed = hum.WalkSpeed,
                    JumpPower = hum.JumpPower,
                    JumpHeight = hum.JumpHeight
                }
            end
            if TRADE_FREEZE_LOCK_JUMP then
                pcall(function()
                    hum.UseJumpPower = true
                    hum.JumpPower = 0
                    if hum.JumpHeight ~= nil then hum.JumpHeight = 0 end
                    hum.WalkSpeed = 0
                    hum.Sit = true
                    hum.PlatformStand = false
                end)
            end
        end

        if root and TRADE_FREEZE_LOCK_JUMP then
            if not siegeTradeCible then
                siegeTradeCible = trouverSiegeTradeProche(root.Position)
            end
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                if siegeTradeCible and siegeTradeCible.CFrame then
                    root.CFrame = siegeTradeCible.CFrame * CFrame.new(0, 1.5, 0)
                end
            end)
        end

        if TRADE_FREEZE_BLOCK_CANCEL then
            verrouillerGuiTradeClient(true)
        end
        majStatutTradeFreeze("BLOQUÉ : " .. tostring(cibleTradeActuelle.Name))
    end

    local function appliquerFreezeTableTrade(actif)
        if actif then
            cibleTradeActuelle, siegeTradeCible = trouverCibleTableTrade()
            maintenirFreezePartenaire()
            local nom = cibleTradeActuelle and cibleTradeActuelle.Name or "Partenaire Trade"
            if estSandboxTrade and not cibleTradeActuelle then
                majStatutTradeFreeze("ACTIF (Prêt Table de Trade)")
                nom = "Partenaire Table"
            end
            print("[Blox Fruits] Freeze Trade Table activé sur :", nom)
            StarterGuiTrade:SetCore("SendNotification", {
                Title = "Freeze Trade Table (Troll)",
                Text = nom .. " bloqué sur la chaise (Saut & Annuler verrouillés) !",
                Duration = 4
            })
        else
            restaurerCibleTradeFreeze()
            majStatutTradeFreeze("OFF")
            print("[Blox Fruits] Freeze Trade Table désactivé.")
        end
    end

    local function forcerVerrouillageTradeTroll()
        Etat.TradeFreeze = true
        appliquerFreezeTableTrade(true)
        local remotes = ReplicatedStorageTrade:FindFirstChild("Remotes")
        local commF = remotes and remotes:FindFirstChild("CommF_")
        if not estSandboxTrade and commF and commF.InvokeServer then
            pcall(function()
                commF:InvokeServer("TradeFunction", "Lock")
            end)
        end
    end

    if hookmetamethod and getnamecallmethod and newcclosure then
        pcall(function()
            local oldTradeNamecall = nil
            oldTradeNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, a1, a2, a3, a4)
                local method = getnamecallmethod()
                if Etat.TradeFreeze and TRADE_FREEZE_BLOCK_CANCEL and (method == "InvokeServer" or method == "FireServer") and self then
                    local rNom = string.lower(tostring(self.Name or ""))
                    local arg1 = string.lower(tostring(a1 or ""))
                    local arg2 = string.lower(tostring(a2 or ""))
                    if string.find(rNom, "trade") or string.find(arg1, "trade") then
                        if string.find(arg1, "cancel") or string.find(arg1, "decline") or string.find(arg1, "leave") or string.find(arg2, "cancel") or string.find(arg2, "decline") then
                            return nil
                        end
                    end
                end
                if a4 ~= nil then
                    return oldTradeNamecall(self, a1, a2, a3, a4)
                elseif a3 ~= nil then
                    return oldTradeNamecall(self, a1, a2, a3)
                elseif a2 ~= nil then
                    return oldTradeNamecall(self, a1, a2)
                elseif a1 ~= nil then
                    return oldTradeNamecall(self, a1)
                else
                    return oldTradeNamecall(self)
                end
            end))
        end)
    end

    RunServiceTrade.Heartbeat:Connect(function()
        if Etat.TradeFreeze then
            maintenirFreezePartenaire()
        end
    end)

    UserInputTrade.JumpRequest:Connect(function()
        if Etat.TradeFreeze and TRADE_FREEZE_LOCK_JUMP and cibleTradeActuelle and cibleTradeActuelle.Character then
            local hum = cibleTradeActuelle.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function() hum.Sit = true end)
            end
        end
    end)

    if Etat.TradeFreeze then
        appliquerFreezeTableTrade(true)
    end

    local SEA_DUNGEON_DISTANCE = 58
    local SEA_DUNGEON_THEME_DEFAUT = "dragonic"
    -- Blox Fruits : Spawner Sea Dungeon (Lair) devant le joueur (Update 31)
    local PlayersSD = game:GetService("Players")
    local StarterGuiSD = game:GetService("StarterGui")
    local LocalPlayerSD = PlayersSD.LocalPlayer
    local SEA_DUNGEON_DISTANCE = SEA_DUNGEON_DISTANCE or 58
    local SEA_DUNGEON_THEME_DEFAUT = SEA_DUNGEON_THEME_DEFAUT or "dragonic"

    local THEMES_SEA_DUNGEON = {
        dragonic = {
            nom = "Dragonic",
            base = Color3.fromRGB(48, 22, 18),
            pierre = Color3.fromRGB(68, 30, 22),
            neon = Color3.fromRGB(251, 146, 60),
            portail = Color3.fromRGB(245, 158, 11),
            formeLosange = true
        },
        burning = {
            nom = "Burning",
            base = Color3.fromRGB(42, 20, 16),
            pierre = Color3.fromRGB(64, 24, 18),
            neon = Color3.fromRGB(239, 68, 68),
            portail = Color3.fromRGB(249, 115, 22),
            formeLosange = false
        },
        demonic = {
            nom = "Demonic",
            base = Color3.fromRGB(28, 18, 42),
            pierre = Color3.fromRGB(46, 26, 68),
            neon = Color3.fromRGB(192, 132, 252),
            portail = Color3.fromRGB(147, 51, 234),
            formeLosange = false
        },
        crystal = {
            nom = "Crystal",
            base = Color3.fromRGB(22, 42, 62),
            pierre = Color3.fromRGB(36, 68, 96),
            neon = Color3.fromRGB(56, 189, 248),
            portail = Color3.fromRGB(14, 165, 233),
            formeLosange = true
        },
        skyward = {
            nom = "Skyward",
            base = Color3.fromRGB(218, 226, 238),
            pierre = Color3.fromRGB(241, 245, 249),
            neon = Color3.fromRGB(250, 204, 21),
            portail = Color3.fromRGB(125, 211, 252),
            formeLosange = false
        }
    }

    local ORDRE_THEMES_SD = { "dragonic", "burning", "demonic", "crystal", "skyward" }
    local indexThemeSD = 1
    for i, k in ipairs(ORDRE_THEMES_SD) do
        if k == SEA_DUNGEON_THEME_DEFAUT then indexThemeSD = i end
    end

    local seaDungeonModeleActuel = nil
    local seaDungeonStatutLabelRef = nil

    local function majStatutSeaDungeon(txt)
        if seaDungeonStatutLabelRef then
            seaDungeonStatutLabelRef.Text = "Sea Dungeon : " .. txt
        end
    end

    local function creerBlocSD(parent, nom, size, cf, col, estNeon, transp)
        local p = Instance.new("Part")
        p.Name = nom
        p.Anchored = true
        p.CanCollide = not estNeon
        p.Size = size
        p.CFrame = cf
        p.Color = col
        p.Transparency = transp or 0
        pcall(function()
            p.Material = estNeon and Enum.Material.Neon or Enum.Material.Slate
            p.TopSurface = Enum.SurfaceType.Smooth
            p.BottomSurface = Enum.SurfaceType.Smooth
        end)
        p.Parent = parent
        return p
    end

    local function supprimerSeaDungeon(majCb)
        local existant = workspace:FindFirstChild("SeaDungeonSpawned")
        if existant then
            pcall(function() existant:Destroy() end)
        end
        seaDungeonModeleActuel = nil
        local msg = "Aucun (Supprimé)"
        majStatutSeaDungeon(msg)
        if majCb then majCb(msg) end
    end

    local function tpVersSeaDungeon(majCb)
        local char = LocalPlayerSD and LocalPlayerSD.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local mdl = seaDungeonModeleActuel or workspace:FindFirstChild("SeaDungeonSpawned")
        if not mdl or not root then
            local errMsg = "Spawnez d'abord un donjon"
            majStatutSeaDungeon(errMsg)
            if majCb then majCb(errMsg) end
            return false
        end
        local miroir = mdl:FindFirstChild("DarkMirrorDisc") or mdl:FindFirstChild("DungeonBase")
        if miroir and miroir.Position then
            root.CFrame = CFrame.new(miroir.Position.X, miroir.Position.Y + 6, miroir.Position.Z)
            local okMsg = "TP sur le Dark Mirror !"
            majStatutSeaDungeon(okMsg)
            if majCb then majCb(okMsg) end
            return true
        end
        return false
    end

    local function cycleThemeSeaDungeon()
        indexThemeSD = (indexThemeSD % #ORDRE_THEMES_SD) + 1
        SEA_DUNGEON_THEME_DEFAUT = ORDRE_THEMES_SD[indexThemeSD]
        return THEMES_SEA_DUNGEON[SEA_DUNGEON_THEME_DEFAUT]
    end

    local function spawnSeaDungeonDevant(themeCle, majCb)
        local cle = string.lower(tostring(themeCle or SEA_DUNGEON_THEME_DEFAUT or "dragonic"))
        local theme = THEMES_SEA_DUNGEON[cle] or THEMES_SEA_DUNGEON.dragonic

        local existant = workspace:FindFirstChild("SeaDungeonSpawned")
        if existant then
            pcall(function() existant:Destroy() end)
        end

        local char = LocalPlayerSD and LocalPlayerSD.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local dist = tonumber(SEA_DUNGEON_DISTANCE) or 58
        local basePos = Vector3.new(0, 2, -dist)
        local baseCF = CFrame.new(basePos.X, basePos.Y, basePos.Z)

        if root and root.CFrame then
            local okCF, calcCF = pcall(function()
                local lv = root.CFrame.LookVector
                local dx = lv and lv.X or 0
                local dz = lv and lv.Z or -1
                local cible = Vector3.new(
                    root.Position.X + dx * dist,
                    root.Position.Y - 3,
                    root.Position.Z + dz * dist
                )
                return CFrame.new(cible.X, cible.Y, cible.Z)
            end)
            if okCF and calcCF then
                baseCF = calcCF
                basePos = baseCF.Position
            end
        end

        local mdl = Instance.new("Model")
        mdl.Name = "SeaDungeonSpawned"
        mdl.Parent = workspace
        seaDungeonModeleActuel = mdl

        -- Base de l'île Sea Dungeon + anneau d'écume
        local base = creerBlocSD(mdl, "DungeonBase", Vector3.new(44, 6, 44), baseCF, theme.base, false, 0)
        local ecume = creerBlocSD(mdl, "SeaFoamRing", Vector3.new(50, 1.5, 50), baseCF * CFrame.new(0, -1.8, 0), Color3.fromRGB(224, 242, 254), true, 0.35)
        local socle = creerBlocSD(mdl, "CenterPlatform", Vector3.new(20, 2.5, 20), baseCF * CFrame.new(0, 4, 0), theme.pierre, false, 0)

        -- 4 piliers runiques aux coins
        local offsetsCoins = {
            { -16, -16 }, { 16, -16 }, { -16, 16 }, { 16, 16 }
        }
        for i, off in ipairs(offsetsCoins) do
            creerBlocSD(mdl, "Pillar_" .. i, Vector3.new(4, 18, 4), baseCF * CFrame.new(off[1], 11, off[2]), theme.pierre, false, 0)
            creerBlocSD(mdl, "Rune_" .. i, Vector3.new(1.2, 12, 4.4), baseCF * CFrame.new(off[1], 11, off[2]), theme.neon, true, 0.1)
        end

        -- Arche d'entrée monumentale + crête thématique
        creerBlocSD(mdl, "GateLeft", Vector3.new(5, 26, 5), baseCF * CFrame.new(-10, 15, -14), theme.pierre, false, 0)
        creerBlocSD(mdl, "GateRight", Vector3.new(5, 26, 5), baseCF * CFrame.new(10, 15, -14), theme.pierre, false, 0)
        creerBlocSD(mdl, "GateTop", Vector3.new(28, 5, 6), baseCF * CFrame.new(0, 29, -14), theme.pierre, false, 0)
        creerBlocSD(mdl, "GateCrest", Vector3.new(10, 6, 4), baseCF * CFrame.new(0, 34, -14), theme.neon, true, 0.08)

        -- Dark Mirror central (plateforme miroir Yin-Yang)
        local miroir = creerBlocSD(mdl, "DarkMirrorDisc", Vector3.new(11, 0.9, 11), baseCF * CFrame.new(0, 5.7, 2), Color3.fromRGB(15, 23, 42), false, 0)
        creerBlocSD(mdl, "MirrorGlowRing", Vector3.new(12.6, 0.5, 12.6), baseCF * CFrame.new(0, 5.5, 2), theme.neon, true, 0.18)

        -- Portail Sea Dungeon lumineux (losange pour Dragonic/Crystal, arche sinon)
        local portail = creerBlocSD(mdl, "DungeonPortal", Vector3.new(14, 18, 1.8), baseCF * CFrame.new(0, 16, -14), theme.portail, true, 0.25)
        if theme.formeLosange then
            pcall(function() portail.CFrame = portail.CFrame * CFrame.Angles(0, 0, math.rad(45)) end)
        end

        pcall(function()
            local lum = Instance.new("PointLight", portail)
            lum.Color = theme.portail
            lum.Range = 56
            lum.Brightness = 4
        end)

        -- Étiquette flottante BillboardGui "Sea Dungeon · Danger 6"
        pcall(function()
            local bb = Instance.new("BillboardGui", portail)
            bb.Size = UDim2.fromOffset(220, 48)
            bb.StudsOffset = Vector3.new(0, 16, 0)
            bb.AlwaysOnTop = true
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size = UDim2.fromScale(1, 1)
            lbl.BackgroundTransparency = 1
            lbl.Text = "SEA DUNGEON · " .. string.upper(theme.nom) .. "\nDanger Level 6"
            lbl.TextColor3 = theme.neon
            lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            lbl.TextStrokeTransparency = 0
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 16
        end)

        -- Prompt interactif sur le Dark Mirror
        pcall(function()
            local prompt = Instance.new("ProximityPrompt", miroir)
            prompt.ActionText = "Activer le Dark Mirror"
            prompt.ObjectText = "Sea Dungeon · " .. theme.nom
            prompt.HoldDuration = 0.5
            prompt.MaxActivationDistance = 16
            prompt.Triggered:Connect(function()
                StarterGuiSD:SetCore("SendNotification", {
                    Title = "Sea Dungeon (" .. theme.nom .. ")",
                    Text = "Dark Mirror activé ! Portail ouvert devant toi.",
                    Duration = 4
                })
            end)
        end)

        local statutTxt = theme.nom .. " spawné (" .. math.floor(dist) .. " studs)"
        majStatutSeaDungeon(statutTxt)
        if majCb then majCb(statutTxt) end

        pcall(function()
            StarterGuiSD:SetCore("SendNotification", {
                Title = "Sea Dungeon Spawné !",
                Text = "Lair " .. theme.nom .. " apparu à " .. math.floor(dist) .. " studs devant vous (Danger 6).",
                Duration = 5
            })
        end)
        print("[Blox Fruits] Sea Dungeon spawné :", theme.nom, "distance =", dist, "pos =", math.floor(basePos.X), math.floor(basePos.Y), math.floor(basePos.Z))
        return mdl, ecume, socle, base
    end

    local function rendreDeplacable(objet, poignee)
        objet.Active = true
        local zone = poignee or objet
        zone.Active = true
        local glisser = false
        local aBouge = false
        local debutSouris = nil
        local debutPos = nil

        zone.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                glisser = true
                aBouge = false
                debutSouris = input.Position
                debutPos = objet.Position
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                glisser = false
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if glisser and debutSouris and debutPos and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - debutSouris
                if math.abs(delta.X) > 6 or math.abs(delta.Y) > 6 then
                    aBouge = true
                end
                objet.Position = UDim2.new(
                    debutPos.X.Scale,
                    debutPos.X.Offset + delta.X,
                    debutPos.Y.Scale,
                    debutPos.Y.Offset + delta.Y
                )
            end
        end)

        return function()
            return aBouge
        end
    end

    local function creerBoutonToggle(screenGuiParent, cibleInterface)
        local btnToggle = Instance.new("TextButton", screenGuiParent)
        btnToggle.Name = "Toggle"
        btnToggle.Size = UDim2.fromOffset(82, 34)
        btnToggle.Position = UDim2.new(0, 18, 0, 88)
        btnToggle.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        btnToggle.Text = "Toggle"
        btnToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnToggle.Font = Enum.Font.GothamBold
        btnToggle.TextSize = 13
        btnToggle.ZIndex = 10
        Instance.new("UICorner", btnToggle).CornerRadius = UDim.new(0, 8)
        local toggleStroke = Instance.new("UIStroke", btnToggle)
        toggleStroke.Color = Color3.fromRGB(147, 197, 253)
        toggleStroke.Thickness = 1.2

        local estDeplace = rendreDeplacable(btnToggle)
        btnToggle.MouseButton1Click:Connect(function()
            if estDeplace() then return end
            cibleInterface.Visible = not cibleInterface.Visible
        end)
        return btnToggle
    end

    local parentGui = (pcall(function() return gethui() end) and gethui()) or game:GetService("CoreGui")
    local ancien = parentGui:FindFirstChild("BloxFruits_DeltaHub_GUI")
    if ancien then ancien:Destroy() end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "BloxFruits_DeltaHub_GUI"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.Parent = parentGui

    local fenetre = Instance.new("Frame", screenGui)
    fenetre.Name = "FenetrePrincipale"
    fenetre.Size = UDim2.fromOffset(275, 326)
    fenetre.Position = UDim2.new(0, 24, 0.5, -140)
    fenetre.BackgroundColor3 = Color3.fromRGB(15, 23, 42)
    fenetre.Active = true

    local coin = Instance.new("UICorner", fenetre)
    coin.CornerRadius = UDim.new(0, 8)

    local barre = Instance.new("TextLabel", fenetre)
    barre.Name = "BarreTitre"
    barre.Size = UDim2.new(1, 0, 0, 36)
    barre.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
    barre.Text = "  BloxFruits_DeltaHub"
    barre.TextColor3 = Color3.fromRGB(248, 250, 252)
    barre.TextXAlignment = Enum.TextXAlignment.Left
    barre.Font = Enum.Font.GothamBold
    barre.TextSize = 13

    local btnFermer = Instance.new("TextButton", barre)
    btnFermer.Size = UDim2.fromOffset(28, 28)
    btnFermer.Position = UDim2.new(1, -32, 0, 4)
    btnFermer.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
    btnFermer.Text = "X"
    btnFermer.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", btnFermer).CornerRadius = UDim.new(0, 6)
    btnFermer.MouseButton1Click:Connect(function()
        fenetre.Visible = false
    end)

    rendreDeplacable(fenetre, barre)
    local btnToggleHub = creerBoutonToggle(screenGui, fenetre)

    local conteneur = Instance.new("ScrollingFrame", fenetre)
    conteneur.Size = UDim2.new(1, -16, 1, -48)
    conteneur.Position = UDim2.fromOffset(8, 42)
    conteneur.BackgroundTransparency = 1
    conteneur.ScrollBarThickness = 4
    pcall(function() conteneur.CanvasSize = UDim2.new(0, 0, 0, 0); conteneur.AutomaticCanvasSize = Enum.AutomaticSize.Y end)

    local layout = Instance.new("UIListLayout", conteneur)
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    pcall(function()
        if layout.GetPropertyChangedSignal then
            layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                conteneur.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 12)
            end)
        end
    end)

    local function creerBouton(libelle, callback)
        local btn = Instance.new("TextButton", conteneur)
        btn.Size = UDim2.new(1, 0, 0, 32)
        btn.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamSemibold
        btn.TextSize = 12
        btn.Text = libelle
        local c = Instance.new("UICorner", btn)
        c.CornerRadius = UDim.new(0, 6)
        btn.MouseButton1Click:Connect(function() callback(btn) end)
        return btn
    end

    local tradeFreezeStatutHubLbl = Instance.new("TextLabel", conteneur)
    tradeFreezeStatutHubLbl.Size = UDim2.new(1, 0, 0, 24)
    tradeFreezeStatutHubLbl.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
    tradeFreezeStatutHubLbl.TextColor3 = Color3.fromRGB(244, 114, 182)
    tradeFreezeStatutHubLbl.Font = Enum.Font.GothamSemibold
    tradeFreezeStatutHubLbl.TextSize = 11
    tradeFreezeStatutHubLbl.Text = "Trade Freeze : OFF"
    tradeFreezeStatutLabelRef = tradeFreezeStatutHubLbl
    local btnTradeFreezeHub = creerBouton("Freeze Trade Table : OFF", function(btn)
        Etat.TradeFreeze = not Etat.TradeFreeze
        appliquerFreezeTableTrade(Etat.TradeFreeze)
        btn.Text = "Freeze Trade Table : " .. (Etat.TradeFreeze and "ON" or "OFF")
    end)
    btnTradeFreezeHub.BackgroundColor3 = Color3.fromRGB(219, 39, 119)
    local btnForceLockTradeHub = creerBouton("Verrouiller Chaise & Annuler (Troll)", function()
        forcerVerrouillageTradeTroll()
        btnTradeFreezeHub.Text = "Freeze Trade Table : ON"
    end)
    btnForceLockTradeHub.BackgroundColor3 = Color3.fromRGB(147, 51, 234)
    local seaDungeonStatutHubLbl = Instance.new("TextLabel", conteneur)
    seaDungeonStatutHubLbl.Size = UDim2.new(1, 0, 0, 24)
    seaDungeonStatutHubLbl.BackgroundColor3 = Color3.fromRGB(30, 41, 59)
    seaDungeonStatutHubLbl.TextColor3 = Color3.fromRGB(56, 189, 248)
    seaDungeonStatutHubLbl.Font = Enum.Font.GothamSemibold
    seaDungeonStatutHubLbl.TextSize = 11
    seaDungeonStatutHubLbl.Text = "Sea Dungeon : Prêt (Dragonic)"
    seaDungeonStatutLabelRef = seaDungeonStatutHubLbl
    local btnSpawnSeaDungeonHub = creerBouton("Spawn Sea Dungeon (Devant)", function()
        spawnSeaDungeonDevant(SEA_DUNGEON_THEME_DEFAUT)
    end)
    btnSpawnSeaDungeonHub.BackgroundColor3 = Color3.fromRGB(8, 145, 178)
    local btnThemeSeaDungeonHub = creerBouton("Thème Dungeon : Dragonic", function(btn)
        local th = cycleThemeSeaDungeon()
        btn.Text = "Thème Dungeon : " .. th.nom
        majStatutSeaDungeon("Prêt (" .. th.nom .. ")")
    end)
    btnThemeSeaDungeonHub.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
    local btnDelSeaDungeonHub = creerBouton("Supprimer Sea Dungeon", function()
        supprimerSeaDungeon()
    end)
    btnDelSeaDungeonHub.BackgroundColor3 = Color3.fromRGB(71, 85, 105)

    LocalPlayer.CameraMaxZoomDistance = 400
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = 90
    end

    local hud = Instance.new("ScreenGui")
    hud.Name = "BloxFruits_DeltaHub_Coords"
    hud.ResetOnSpawn = false
    hud.Parent = (pcall(function() return gethui() end) and gethui()) or game:GetService("CoreGui")
    local coordsLabel = Instance.new("TextLabel", hud)
    coordsLabel.Size = UDim2.fromOffset(220, 28)
    coordsLabel.Position = UDim2.new(0.5, -110, 0, 10)
    coordsLabel.BackgroundColor3 = Color3.fromRGB(15, 23, 42)
    coordsLabel.TextColor3 = Color3.fromRGB(248, 250, 252)
    Instance.new("UICorner", coordsLabel).CornerRadius = UDim.new(0, 6)
    rendreDeplacable(coordsLabel)
    RunService.RenderStepped:Connect(function()
        local root = getRoot()
        if root then
            local p = root.Position
            coordsLabel.Text = string.format("X: %d | Y: %d | Z: %d", math.floor(p.X), math.floor(p.Y), math.floor(p.Z))
        end
    end)

    LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)

    StarterGui:SetCore("SendNotification", {
        Title = "Blox Fruits Hub",
        Text = "Script Blox Fruits chargé sur Delta Executor.",
        Duration = 4
    })
end)
if not ok then
    warn("Erreur dans le script :", err)
end
