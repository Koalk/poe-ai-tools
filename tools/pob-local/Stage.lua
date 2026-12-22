-- Local dev hook (not upstream): build one leveling loadout from a JSON spec file.
-- Called from api.stats_get with names = { "__stage", <spec path>, [mode] }.
-- Spec fields: name, copyTreeFrom, level, items[{text,slots}], skills[{label,gems,main}], main{group,statSet},
-- config{}, ascRefund[], asc[], variants{nodeId:effectId}, refund[], budget, maxPts, w, metric, candFile,
-- improve (iterations), keep[] (node ids never refunded), stats[].
-- mode "delete": delete loadout S.name and activate S.copyTreeFrom (or the first loadout).
-- mode "simlist": batch of build_simulate what-ifs (see the mode for its fields).
-- modes "treecmp" / "treeset": compare or apply complete node lists (see the mode for its fields).
-- mode "tree": skip loadout creation, gear, skills and config; rerun refunds/greedy/improve on the active loadout.
local dkjson = require("dkjson")

return function(ctx, path, mode)
	local api, build, recalcNow, outputOf, Fail = ctx.api, ctx.build, ctx.recalcNow, ctx.outputOf, ctx.Fail
	local f = assert(io.open(path, "r"))
	local S = dkjson.decode(f:read("*a"))
	f:close()
	local log = {}
	local function L(s) log[#log + 1] = tostring(s) end

	local function findSpec(title)
		for i, sp in ipairs(build.treeTab.specList) do
			if (sp.title or "Default") == title then return i end
		end
	end
	local function isPassive(n) -- quest reward nodes (PoB 0.27+) are free: not a point, not to be cleared
		return not n.isQuestReward and not n.ascendancyName and n.type ~= "ClassStart" and n.type ~= "AscendClassStart"
	end
	local function usedPts()
		local u = 0
		for _, n in pairs(build.spec.allocNodes) do if isPassive(n) then u = u + 1 end end
		return u
	end
	local function notableNames(spec)
		local t = {}
		for _, n in pairs(spec.allocNodes) do
			if isPassive(n) and (n.type == "Notable" or n.type == "Keystone") then t[n.dn] = true end
		end
		return t
	end

	if mode == "delete" then
		local nextName = S.copyTreeFrom or (build.treeTab.specList[1].title or "Default")
		build:SyncLoadouts()
		build:DeleteLoadout(S.name, nextName)
		build:SyncLoadouts()
		return { values = { deleted = S.name, active = build.spec.title } }
	end

	if mode == "candidates" then
		-- Support gems (by tier) that PoB allows on the active skills of group S.group in the active loadout.
		recalcNow(build)
		local group = build.skillsTab.socketGroupList[S.group]
		local calcLib = LoadModule and calcLib or _G.calcLib
		local out = {}
		for _, as in ipairs(group.displaySkillList or {}) do
			for _, gd in pairs(build.data.gems) do
				local ge = gd.grantedEffect
				if ge and ge.support and not gd.name:match("^Lineage") and _G.calcLib.canGrantedEffectSupportActiveSkill(ge, as) then
					out[#out + 1] = (gd.Tier or gd.tier or "?") .. " " .. gd.name .. " -> " .. as.activeEffect.grantedEffect.name
				end
			end
		end
		table.sort(out)
		return { values = { candidates = out } }
	end

	if mode == "clone" then
		-- Copy loadout S.from (tree incl. weapon-set nodes, item set, skill set, config set) to a new loadout S.name and activate it.
		build:SyncLoadouts()
		local specI = findSpec(S.from)
		if not specI then Fail("BAD_ARGS", "no loadout " .. tostring(S.from)) end
		if findSpec(S.name) then Fail("BAD_ARGS", "loadout exists: " .. S.name) end
		local function idOf(order, sets)
			for _, id in ipairs(order) do if sets[id].title == S.from then return id end end
		end
		local itemId = idOf(build.itemsTab.itemSetOrderList, build.itemsTab.itemSets)
		local skillId = idOf(build.skillsTab.skillSetOrderList, build.skillsTab.skillSets)
		local cfgId = idOf(build.configTab.configSetOrderList, build.configTab.configSets)
		build:CustomLoadout(specI, itemId or -1, skillId or -1, cfgId or -1, S.name)
		build:SyncLoadouts()
		build:SetActiveLoadout(build:GetLoadoutByName(S.name))
		build.characterLevelAutoMode = true
		recalcNow(build)
		return { values = { active = build.spec.title, points = usedPts(), items = itemId, skills = skillId, config = cfgId } }
	end

	if mode == "importfile" then
		-- Import a build code from S.file as a new unsaved build (discards the open build's unsaved edits).
		local fh = assert(io.open(S.file, "r"))
		local code = fh:read("*a"):gsub("%s+", "")
		fh:close()
		return api.build_import({ code = code, name = S.name, onUnsaved = "discard" })
	end

	if mode == "setgems" then
		-- S.edits = [{group=index, gems=[{name|id, level}]}]: replace the gem list of a group (keeps label, pins, enabled).
		local function gemKey(name)
			for k, gd in pairs(build.data.gems) do if gd.name == name then return k end end
		end
		local out = {}
		for _, e in ipairs(S.edits) do
			local grp = build.skillsTab.socketGroupList[e.group]
			grp.gemList = {}
			for _, gm in ipairs(e.gems) do
				local key = gm.id or gemKey(gm.name)
				if key and build.data.gems[key] then
					grp.gemList[#grp.gemList + 1] = { nameSpec = build.data.gems[key].name, gemId = key, level = gm.level or 1, quality = gm.quality or 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
				else out[#out + 1] = "unknown " .. tostring(gm.name or gm.id) end
			end
			build.skillsTab:ProcessSocketGroup(grp)
			out[#out + 1] = tostring(grp.label) .. ": " .. #grp.gemList .. " gems"
		end
		build.buildFlag = true
		recalcNow(build)
		return { values = { log = out } }
	end

	if mode == "groups" then
		-- Group surgery on the active skill set. S.delete: group indexes to delete. S.groups: list of
		-- {label, enabled, gems = [{name | id, level, quality}]} appended; "id" is a data.gems key (needed for the two
		-- gems both named "Parry"). Returns the resulting group list.
		local list = build.skillsTab.socketGroupList
		table.sort(S.delete or {}, function(a, b) return a > b end)
		for _, i in ipairs(S.delete or {}) do table.remove(list, i) end
		local function gemKey(name)
			for k, gd in pairs(build.data.gems) do if gd.name == name then return k end end
		end
		local unknown = {}
		for _, g in ipairs(S.groups or {}) do
			local grp = { label = g.label, enabled = g.enabled ~= false, gemList = {}, set1 = g.set1, set2 = g.set2, set3 = g.set3 }
			for _, gm in ipairs(g.gems) do
				local key = gm.id or gemKey(gm.name)
				if key and build.data.gems[key] then
					grp.gemList[#grp.gemList + 1] = { nameSpec = build.data.gems[key].name, gemId = key, level = gm.level or 1, quality = gm.quality or 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
				else unknown[#unknown + 1] = gm.name or gm.id end
			end
			list[#list + 1] = grp
			build.skillsTab:ProcessSocketGroup(grp)
		end
		build.buildFlag = true
		recalcNow(build)
		local out = {}
		for i, grp in ipairs(list) do
			local names = {}
			for _, gm in ipairs(grp.gemList) do names[#names + 1] = tostring(gm.gemId):match("([^/]+)$") .. "@" .. tostring(gm.level) end
			out[i] = (grp.label or "?") .. ": " .. table.concat(names, ", ")
		end
		return { values = { groups = out, unknown = unknown } }
	end

	if mode == "dumpsets" or mode == "editsets" then
		-- dumpsets: every skill set's groups. editsets: S.sets = { [titlePrefix] = { drop = {labels}, setSupports =
		-- { [label] = {support names} }, add = { {label, gems=[{name|id,level}]} }, level = n } }; matched by title prefix.
		local function gemKey(name)
			for k, gd in pairs(build.data.gems) do if gd.name == name then return k end end
		end
		local out = {}
		for _, id in ipairs(build.skillsTab.skillSetOrderList) do
			local ss = build.skillsTab.skillSets[id]
			local edit
			if mode == "editsets" then
				for prefix, e in pairs(S.sets or {}) do
					if ss.title:sub(1, #prefix) == prefix then edit = e end
				end
			end
			if edit then
				local list = ss.socketGroupList
				local drop = {}
				for _, l in ipairs(edit.drop or {}) do drop[l] = true end
				for i = #list, 1, -1 do
					if drop[list[i].label] then table.remove(list, i) end
				end
				for label, sups in pairs(edit.setSupports or {}) do
					for _, grp in ipairs(list) do
						if grp.label == label then
							local keep = {}
							for _, gm in ipairs(grp.gemList) do
								local gd = gm.gemData or (gm.gemId and build.data.gems[gm.gemId])
								if not (gd and gd.grantedEffect and gd.grantedEffect.support) then keep[#keep + 1] = gm end
							end
							for _, nm in ipairs(sups) do
								local key = gemKey(nm)
								if key then keep[#keep + 1] = { nameSpec = nm, gemId = key, level = edit.level or 1, quality = 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
								else out[#out + 1] = "UNKNOWN " .. nm end
							end
							grp.gemList = keep
						end
					end
				end
				for _, g in ipairs(edit.add or {}) do
					local grp = { label = g.label, enabled = g.enabled ~= false, gemList = {} }
					for _, gm in ipairs(g.gems) do
						local key = gm.id or gemKey(gm.name)
						if key and build.data.gems[key] then
							grp.gemList[#grp.gemList + 1] = { nameSpec = build.data.gems[key].name, gemId = key, level = gm.level or 1, quality = gm.quality or 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
						else out[#out + 1] = "UNKNOWN " .. tostring(gm.name or gm.id) end
					end
					list[#list + 1] = grp
				end
				for _, grp in ipairs(list) do build.skillsTab:ProcessSocketGroup(grp) end
			end
			for i, grp in ipairs(ss.socketGroupList) do
				local names = {}
				for _, gm in ipairs(grp.gemList) do names[#names + 1] = (gm.nameSpec or "?") .. "@" .. tostring(gm.level) end
				out[#out + 1] = ss.title:sub(1, 2) .. " #" .. i .. " " .. tostring(grp.label) .. ": " .. table.concat(names, ", ")
			end
		end
		build.buildFlag = true
		recalcNow(build)
		if S.out then
			local fh = assert(io.open(S.out, "w"))
			fh:write(table.concat(out, "\n"))
			fh:close()
			return { values = { written = #out } }
		end
		return { values = { sets = out } }
	end

	if mode == "supportrank" then
		-- S.group: socket group index; S.combos: list of support-name lists; S.level: support gem level;
		-- S.part / S.statSet optional; S.stats: output names. Each combo replaces ALL supports of the group.
		local group = build.skillsTab.socketGroupList[S.group]
		local oldMain = build.mainSocketGroup
		build.mainSocketGroup = S.mainGroup or S.group
		if S.part then group.mainActiveSkill = group.mainActiveSkill or 1 end
		local saved = {}
		for i, g in ipairs(group.gemList) do saved[i] = g end
		local active = {}
		for _, g in ipairs(saved) do
			if not (g.gemData and g.gemData.grantedEffect and g.gemData.grantedEffect.support) then active[#active + 1] = g end
		end
		local function gemKey(name)
			for k, gd in pairs(build.data.gems) do if gd.name == name then return k end end
		end
		if S.active then
			active = { { nameSpec = S.active, gemId = gemKey(S.active), level = S.activeLevel or 4, quality = 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 } }
			group.mainActiveSkill = 1
		end
		local names = S.stats or { "TotalDPS", "CombinedDPS", "ManaCost", "ManaPerSecondCost", "Speed", "AverageHit" }
		local res = {}
		for ci, combo in ipairs(S.combos) do
			group.gemList = {}
			for _, g in ipairs(active) do group.gemList[#group.gemList + 1] = g end
			local bad = {}
			for _, nm in ipairs(combo) do
				local key = gemKey(nm)
				if key then
					group.gemList[#group.gemList + 1] = { nameSpec = nm, gemId = key, level = S.level or 1, quality = 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
				else bad[#bad + 1] = nm end
			end
			build.skillsTab:ProcessSocketGroup(group)
			build.buildFlag = true
			recalcNow(build)
			if S.statSet then
				local as = group.displaySkillList and group.displaySkillList[1]
				if as then
					local src = as.activeEffect.srcInstance
					src.statSet = src.statSet or {}
					src.statSet[as.activeEffect.grantedEffect.id] = S.statSet
					build.buildFlag = true
					recalcNow(build)
				end
			end
			local o = outputOf(build)
			local ms = build.calcsTab.mainEnv and build.calcsTab.mainEnv.player.mainSkill
			local sets = {}
			local ge = ms and ms.activeEffect.grantedEffect
			if ge and ge.statSets then for i, st in ipairs(ge.statSets) do sets[i] = st.label end end
			local row = { combo = table.concat(combo, " + "), unknown = #bad > 0 and bad or nil, skill = ge and ge.name, statSets = ci == 1 and sets or nil }
			for _, n in ipairs(names) do row[n] = o[n] end
			-- which supports PoB actually applied
			local used = {}
			for _, as in ipairs(group.displaySkillList or {}) do
				for _, eff in ipairs(as.effectList or {}) do if eff.grantedEffect.support then used[eff.grantedEffect.name] = true end end
			end
			local ign = {}
			for _, nm in ipairs(combo) do if not used[nm] then ign[#ign + 1] = nm end end
			if #ign > 0 then row.ignored = ign end
			res[ci] = row
		end
		group.gemList = saved
		build.skillsTab:ProcessSocketGroup(group)
		build.mainSocketGroup = oldMain
		build.buildFlag = true
		recalcNow(build)
		return { values = { rows = res } }
	end

	if mode == "gearstrip" then
		-- S.list: loadout names; S.rules: [{slots=[slot names], patterns=[lua patterns]}]. For each loadout's item set, copy
		-- the item in each listed slot without the matching mod lines, add it, equip it there. Reports stats before/after.
		build:SyncLoadouts()
		local rep = {}
		for _, nm in ipairs(S.list) do
			build:SetActiveLoadout(build:GetLoadoutByName(nm))
			build.characterLevelAutoMode = true
			recalcNow(build)
			build:EstimatePlayerProgress()
			recalcNow(build)
			local before = outputOf(build)
			local b = { before.CombinedDPS, before.TotalEHP }
			local iset = build.itemsTab.activeItemSet
			local changed = {}
			for _, r in ipairs(S.rules) do
				for _, slotName in ipairs(r.slots) do
					local sl = iset[slotName]
					local item = sl and sl.selItemId and build.itemsTab.items[sl.selItemId]
					if item then
						local raw = item:BuildRaw()
						local out, dropped = {}, {}
						for line in (raw .. "\n"):gmatch("([^\n]*)\n") do
							local drop = false
							for _, p in ipairs(r.patterns) do if line:match(p) then drop = true end end
							if drop then dropped[#dropped + 1] = line else out[#out + 1] = line end
						end
						if #dropped > 0 then
							local newItem = new("Item"):Item(table.concat(out, "\n"))
							build.itemsTab:AddItem(newItem, true)
							build.itemsTab.slots[slotName]:SetSelItemId(newItem.id)
							changed[#changed + 1] = slotName .. ": -" .. table.concat(dropped, " / -")
						end
					end
				end
			end
			build.itemsTab:PopulateSlots()
			build.buildFlag = true
			recalcNow(build)
			build:EstimatePlayerProgress()
			recalcNow(build)
			local o = outputOf(build)
			rep[#rep + 1] = string.format("%s | DPS %.0f -> %.0f (%.1f%%) | EHP %.0f -> %.0f | res %s/%s/%s | %s", nm, b[1] or 0, o.CombinedDPS or 0,
				((o.CombinedDPS or 0) / math.max(b[1] or 1, 1) - 1) * 100, b[2] or 0, o.TotalEHP or 0, tostring(o.FireResist), tostring(o.ColdResist), tostring(o.LightningResist), table.concat(changed, " ; "))
		end
		if S.out then local fh = assert(io.open(S.out, "w")); fh:write(table.concat(rep, "\n")); fh:close() end
		return { values = { rows = rep } }
	end

	if mode == "pools" then
		-- Fit the ACTIVE loadout to 1.0's two point pools and spend the freed set points.
		-- S.loadout, S.W (set points per set), S.sets (used sets), S.metric = {["1"]={group,statSet}, ["3"]=..., ["2"]="ehp"},
		-- S.prefer = {single={id:set}, dup=[ids]} from the previous loadout, S.fill (default true), S.maxPath (default 2),
		-- S.ehpWeight (default 0.5), S.out (json). Dup nodes stay shared in PoB (PoB holds one set per node) and are listed.
		build:SyncLoadouts()
		build:SetActiveLoadout(build:GetLoadoutByName(S.loadout))
		build.characterLevelAutoMode = true
		recalcNow(build); build:EstimatePlayerProgress(); recalcNow(build)
		local spec = build.spec
		local level0 = build.characterLevel
		local main0 = build.mainSocketGroup
		local ss0 = build.skillsTab.socketGroupList[main0]
		local stat0 = ss0 and ss0.mainActiveSkill
		local mo = build.calcsTab.mainOutput or {}
		local extra, conv = mo.ExtraPoints or 0, mo.PassivePointsToWeaponSetPoints or 0
		local R = level0 - 1 + extra - conv
		local used = {}
		for _, s in ipairs(S.sets) do used[s] = true end
		local start
		for _, n in pairs(spec.allocNodes) do if n.type == "ClassStart" then start = n end end
		local dup, dupN = {}, 0
		local preferSingle, preferDup = {}, {}
		for k, v in pairs((S.prefer or {}).single or {}) do preferSingle[tonumber(k)] = v end
		for _, id in ipairs((S.prefer or {}).dup or {}) do preferDup[id] = true end
		local function setCount(k)
			local c = 0
			for _, n in pairs(spec.allocNodes) do if isPassive(n) and (n.allocMode or 0) == k then c = c + 1 end end
			return c
		end
		local function isReg(n) return n.alloc and isPassive(n) and (n.allocMode or 0) == 0 and not dup[n.id] end
		local function reachAll(present, skip)
			local seen, q = { [start.id] = true }, { start }
			while #q > 0 do
				local cur = table.remove(q)
				for _, o in ipairs(cur.linked) do
					if not seen[o.id] and o.id ~= skip and present(o) then seen[o.id] = true; q[#q + 1] = o end
				end
			end
			return seen
		end
		local function regCount() local c = 0 for _, n in pairs(spec.allocNodes) do if isReg(n) then c = c + 1 end end return c end
		local function allOk(seen, want)
			for _, n in pairs(spec.allocNodes) do if want(n) and not seen[n.id] then return false end end
			return true
		end
		local decisions = { single = {}, dup = {} }
		local log = {}
		-- peel
		local guard = 0
		while regCount() > R and guard < 200 do
			guard = guard + 1
			local best, bestKind, bestSet, bestScore
			for id, n in pairs(spec.allocNodes) do
				if isReg(n) and n.type ~= "Keystone" and not n.isJewelSocket and n.type ~= "Socket" then
					local seen = reachAll(function(o) return isReg(o) end, id)
					if allOk(seen, function(o) return isReg(o) and o.id ~= id end) then
						local need = {}
						for k in pairs(used) do
							local sk = reachAll(function(o) return isReg(o) or dup[o.id] or (o.alloc and isPassive(o) and o.allocMode == k) end, id)
							if not allOk(sk, function(o) return isPassive(o) and o.id ~= id and (dup[o.id] or o.allocMode == k) end) then need[#need + 1] = k end
						end
						local kind, ks
						if #need == 1 then kind, ks = "single", need[1] else kind = "dup" end
						local fits = true
						if kind == "single" then fits = setCount(ks) + dupN + 1 <= S.W
						else for k in pairs(used) do if setCount(k) + dupN + 1 > S.W then fits = false end end end
						if fits then
							local score = (kind == "single" and 100 or 0) + (n.type == "Notable" and 0 or 10)
							if preferSingle[id] and kind == "single" and preferSingle[id] == ks then score = score + 1000 end
							if preferDup[id] and kind == "dup" then score = score + 1000 end
							score = score - id / 1e6
							if not bestScore or score > bestScore then best, bestKind, bestSet, bestScore = n, kind, ks, score end
						end
					end
				end
			end
			if not best then log[#log + 1] = "peel stuck: no movable node fits"; break end
			if bestKind == "single" then
				best.allocMode = bestSet
				decisions.single[tostring(best.id)] = bestSet
				log[#log + 1] = string.format("set %d <- %s (%d)", bestSet, best.dn, best.id)
			else
				dup[best.id] = true; dupN = dupN + 1
				decisions.dup[#decisions.dup + 1] = best.id
				log[#log + 1] = string.format("all sets <- %s (%d)", best.dn, best.id)
			end
		end
		spec:BuildAllDependsAndPaths()
		recalcNow(build)
		-- fill
		local function metricOf(k)
			local m = S.metric and S.metric[tostring(k)]
			if not m then return nil end
			pcall(api.main_skill_set, { group = m.group, statSet = m.statSet })
			recalcNow(build)
			local o = outputOf(build)
			return m.ehp and 0 or (o.CombinedDPS or 0), o.TotalEHP or 0
		end
		local fills = {}
		if S.fill ~= false then
			local ew = S.ehpWeight or 0.5
			for k in pairs(used) do
				local m = S.metric and S.metric[tostring(k)]
				if m then
					local spare = S.W - setCount(k) - dupN
					while spare > 0 do
						local d0, e0 = metricOf(k)
						local cands = {}
						for id, n in pairs(spec.nodes) do
							if not n.alloc and isPassive(n) and n.type ~= "Keystone" and not n.isJewelSocket and n.type ~= "Socket" and n.type ~= "Mastery"
								and n.pathDist and n.pathDist >= 1 and n.pathDist <= math.min(S.maxPath or 2, spare) then
								cands[#cands + 1] = n
							end
						end
						local bestN, bestS, bestAdd
						local function pathOf(n)
							local t = {}
							for _, pn in ipairs(n.path or {}) do if not pn.alloc then t[#t + 1] = pn end end
							return t
						end
						local function put(list, on)
							for _, pn in ipairs(list) do
								if on then pn.alloc = true; pn.allocMode = k; spec.allocNodes[pn.id] = pn
								else pn.alloc = false; pn.allocMode = 0; spec.allocNodes[pn.id] = nil end
							end
						end
						for _, n in ipairs(cands) do
							local added = pathOf(n)
							local okSet = #added > 0 and #added <= spare
							for _, pn in ipairs(added) do
								if pn.type == "Keystone" or pn.isJewelSocket or pn.ascendancyName or pn.type == "Mastery" then okSet = false end
							end
							if okSet then
								put(added, true)
								local sk = reachAll(function(o) return isReg(o) or dup[o.id] or (isPassive(o) and o.alloc and o.allocMode == k) end, nil)
								okSet = allOk(sk, function(o) return isPassive(o) and o.allocMode == k end)
								if okSet then
									local d1, e1 = metricOf(k)
									local sc = ((d0 > 0) and ((d1 - d0) / d0) or 0) + ew * ((e1 - e0) / math.max(e0, 1))
									sc = sc / #added
									if not bestS or sc > bestS then bestN, bestS, bestAdd = n, sc, #added end
								end
								put(added, false)
							end
						end
						if bestN then
							local added = pathOf(bestN)
							put(added, true)
							spec:BuildAllDependsAndPaths()
						end
						if not bestN or bestS <= 0 then log[#log + 1] = string.format("set %d: %d spare left, no gain", k, spare); break end
						fills[#fills + 1] = { id = bestN.id, set = k, name = bestN.dn }
						log[#log + 1] = string.format("fill set %d + %s (%d) cost %d score %.4f", k, bestN.dn, bestN.id, bestAdd, bestS)
						spare = S.W - setCount(k) - dupN
					end
				end
			end
		end
		build.mainSocketGroup = main0
		build.buildFlag = true
		recalcNow(build); build:EstimatePlayerProgress(); recalcNow(build)
		local res = {
			loadout = S.loadout, levelBefore = level0, levelAfter = build.characterLevel, R = R, W = S.W,
			regular = regCount(), dupCount = dupN, sets = { setCount(1), setCount(2), setCount(3) },
			decisions = decisions, fills = fills, log = log,
			dupNames = (function() local t = {} for id in pairs(dup) do t[#t + 1] = spec.nodes[id].dn .. " (" .. id .. ")" end table.sort(t) return t end)(),
		}
		if S.out then local fh = assert(io.open(S.out, "w")); fh:write(dkjson.encode(res, { indent = true })); fh:close() end
		return { values = { levelBefore = level0, levelAfter = build.characterLevel, R = R, regular = res.regular, dup = dupN, sets = res.sets, nlog = #log } }
	end

	if mode == "setreach" then
		-- For S.loadout and set S.set: nodes whose name/stats match any of S.patterns (lua, lowercased), within S.maxCost
		-- new nodes of what that set already has (shared + set S.set). Lists cost, path and stats. S.out (json).
		build:SyncLoadouts()
		build:SetActiveLoadout(build:GetLoadoutByName(S.loadout))
		recalcNow(build)
		local spec = build.spec
		local k = S.set
		S.avoidSet = {}
		for _, id in ipairs(S.avoid or {}) do S.avoidSet[id] = true end
		local function present(n) return n.alloc and isPassive(n) and ((n.allocMode or 0) == 0 or n.allocMode == k) end
		local dist, prev = {}, {}
		local q = {}
		for _, n in pairs(spec.allocNodes) do if present(n) or n.type == "ClassStart" then dist[n.id] = 0; q[#q + 1] = n end end
		local head = 1
		while head <= #q do
			local cur = q[head]; head = head + 1
			for _, o in ipairs(cur.linked) do
				if dist[o.id] == nil and isPassive(o) and not o.ascendancyName and o.type ~= "ClassStart" and o.type ~= "Mastery" and not (S.avoid and S.avoidSet[o.id]) then
					dist[o.id] = dist[cur.id] + 1; prev[o.id] = cur; q[#q + 1] = o
				end
			end
		end
		local res = {}
		for id, d in pairs(dist) do
			local n = spec.nodes[id]
			if d >= 1 and d <= (S.maxCost or 6) then
				local text = (n.dn .. " " .. table.concat(n.sd or {}, "; ")):lower()
				local hit = false
				for _, p in ipairs(S.patterns) do if text:find(p) then hit = true end end
				if hit and (not S.notableOnly or n.type == "Notable") then
					local path, c = {}, n
					while c and dist[c.id] and dist[c.id] > 0 do table.insert(path, 1, c.dn .. " (" .. c.id .. ")"); c = prev[c.id] end
					res[#res + 1] = { id = id, name = n.dn, type = n.type, cost = d, stats = table.concat(n.sd or {}, "; "), path = table.concat(path, " > ") }
				end
			end
		end
		table.sort(res, function(a, b) if a.cost ~= b.cost then return a.cost < b.cost end return a.name < b.name end)
		if S.out then local fh = assert(io.open(S.out, "w")); fh:write(dkjson.encode(res, { indent = true })); fh:close() end
		return { values = { count = #res } }
	end

	if mode == "budget" then
		-- In-game point pools (1.0): regular R = level - 1 + extra - conv; weapon set W = quest set points + conv, per set.
		-- S.list = [{loadout, W, sets=[used set numbers]}]. Reports shared/set counts, the overflow D = shared - R, and the
		-- shared nodes that can move into the sets ("leaf" = no other shared node loses its path to the start without it;
		-- keystones and jewel sockets excluded). S.out file.
		build:SyncLoadouts()
		local out = {}
		for _, e in ipairs(S.list) do
			build:SetActiveLoadout(build:GetLoadoutByName(e.loadout))
			build.characterLevelAutoMode = true
			recalcNow(build); build:EstimatePlayerProgress(); recalcNow(build)
			local spec = build.spec
			local used, _, _, _, w1, w2, w3 = spec:CountAllocNodes()
			local mo = build.calcsTab.mainOutput or {}
			local extra, conv = mo.ExtraPoints or 0, mo.PassivePointsToWeaponSetPoints or 0
			local shared = used - w1 - w2 - w3
			local R = build.characterLevel - 1 + extra - conv
			local D = shared - R
			-- shared node graph
			local sharedSet, start = {}, nil
			for id, n in pairs(spec.allocNodes) do
				if n.type == "ClassStart" then start = n end
				if isPassive(n) and (n.allocMode or 0) == 0 then sharedSet[id] = n end
			end
			local function reach(skip)
				local seen, q, cnt = { [start.id] = true }, { start }, 0
				while #q > 0 do
					local cur = table.remove(q)
					for _, o in ipairs(cur.linked) do
						if not seen[o.id] and o.id ~= skip and (sharedSet[o.id] or o.type == "ClassStart") then
							seen[o.id] = true; q[#q + 1] = o; cnt = cnt + 1
						end
					end
				end
				return cnt
			end
			local total = reach(nil)
			local cands = {}
			for id, n in pairs(sharedSet) do
				if n.type ~= "Keystone" and not n.isJewelSocket and n.type ~= "Socket" and reach(id) == total - 1 then
					cands[#cands + 1] = string.format("%s%s(%d)", n.dn, n.type == "Notable" and "*" or "", id)
				end
			end
			table.sort(cands)
			out[#out + 1] = string.format("%s | lvl %d extra %d conv %d | R %d | shared %d | sets %d/%d/%d | W %d | D %d | per-set after move %s | leaf candidates (%d): %s",
				e.loadout, build.characterLevel, extra, conv, R, shared, w1, w2, w3, e.W, D,
				(function() local t = {} for _, s in ipairs(e.sets) do t[#t + 1] = tostring(({ w1, w2, w3 })[s] + math.max(D, 0)) end return table.concat(t, "/") end)(),
				#cands, table.concat(cands, ", "))
		end
		local fh = assert(io.open(S.out, "w")); fh:write(table.concat(out, "\n")); fh:close()
		return { values = { written = #out } }
	end

	if mode == "cfg" then
		-- S.steps = [{loadout, values = {var: value}}]: activate each loadout and set config values on its config set.
		build:SyncLoadouts()
		local out = {}
		for _, st in ipairs(S.steps) do
			build:SetActiveLoadout(build:GetLoadoutByName(st.loadout))
			local ok, e = pcall(api.config_set, { values = st.values, reveal = false })
			recalcNow(build)
			local o = outputOf(build)
			out[#out + 1] = string.format("%s ok=%s Spirit %s unreserved %s", st.loadout, tostring(ok), tostring(o.Spirit), tostring(o.SpiritUnreserved)) .. (ok and "" or (" " .. tostring(type(e) == "table" and (e.message or e.code) or e)))
		end
		return { values = { log = out } }
	end

	if mode == "itemsetfrom" then
		-- S.base: item set title to copy; S.title: new set title (unlinked); S.slots = {slot: fromSetTitle};
		-- S.measure = [{loadout, sets=[titles], group, statSet}]: activate the loadout, swap to each item set, report.
		local function setByTitle(t)
			for _, id in ipairs(build.itemsTab.itemSetOrderList) do
				if build.itemsTab.itemSets[id].title == t then return build.itemsTab.itemSets[id] end
			end
		end
		local out = {}
		if S.title then
			local ns = setByTitle(S.title)
			if not ns then ns = build.itemsTab:CopyItemSet(setByTitle(S.base).id, S.title) end
			for slot, from in pairs(S.slots or {}) do
				local fs = setByTitle(from)
				ns[slot] = ns[slot] or {}
				ns[slot].selItemId = fs[slot] and fs[slot].selItemId or 0
				local it = build.itemsTab.items[ns[slot].selItemId]
				out[#out + 1] = slot .. " <- " .. tostring(it and it.name) .. " req L" .. tostring(it and it.requirements and it.requirements.level)
			end
			for slot, raw in pairs(S.items or {}) do
				local it = new("Item"):Item(raw)
				build.itemsTab:AddItem(it, true)
				ns[slot] = ns[slot] or {}
				ns[slot].selItemId = it.id
				out[#out + 1] = slot .. " <- new " .. tostring(it.name)
			end
		end
		build:SyncLoadouts()
		for _, m in ipairs(S.measure or {}) do
			build:SetActiveLoadout(build:GetLoadoutByName(m.loadout))
			local orig = build.itemsTab.activeItemSetId
			build.characterLevelAutoMode = true
			recalcNow(build)
			build:EstimatePlayerProgress()
			recalcNow(build)
			for _, t in ipairs(m.sets) do
				build.itemsTab:SetActiveItemSet(setByTitle(t).id)
				recalcNow(build)
				build:EstimatePlayerProgress()
				recalcNow(build)
				pcall(api.main_skill_set, { group = m.group, statSet = m.statSet })
				recalcNow(build)
				local o = outputOf(build)
				out[#out + 1] = string.format("%s | g%s | %s | lvl %s | DPS %.0f dot %.0f comb %.0f | mana/s %.0f | life %.0f EHP %.0f block %s | res %s/%s/%s/%s | spirit %s | Dex %s/%s Int %s/%s Str %s/%s", m.loadout, tostring(m.group), t, tostring(build.characterLevel), o.TotalDPS or 0, o.TotalDotDPS or 0, o.CombinedDPS or 0, o.ManaPerSecondCost or 0, o.Life or 0, o.TotalEHP or 0, tostring(o.EffectiveBlockChance), tostring(o.FireResist), tostring(o.ColdResist), tostring(o.LightningResist), tostring(o.ChaosResist), tostring(o.Spirit), o.TotalDPS or 0, o.TotalDotDPS or 0, o.CombinedDPS or 0, o.Life or 0, o.TotalEHP or 0, tostring(o.EffectiveBlockChance), tostring(o.Dex), tostring(o.ReqDex), tostring(o.Int), tostring(o.ReqInt), tostring(o.Str), tostring(o.ReqStr))
			end
			build.itemsTab:SetActiveItemSet(orig)
			recalcNow(build)
		end
		if S.out then local fh = assert(io.open(S.out, "w")); fh:write(table.concat(out, "\n")); fh:close() end
		return { values = { log = S.out and { #out .. " lines written" } or out } }
	end

	if mode == "addline" then
		-- S.edits = [{loadout, slot, line}]: add a mod line to the item in that slot, in the loadout's item set and in
		-- "<loadout> (baseline gear)" (both point at the new copy if they shared the item).
		build:SyncLoadouts()
		local out = {}
		for _, e in ipairs(S.edits) do
			build:SetActiveLoadout(build:GetLoadoutByName(e.loadout))
			local iset = build.itemsTab.activeItemSet
			local oldId = iset[e.slot] and iset[e.slot].selItemId
			local item = oldId and build.itemsTab.items[oldId]
			if item then
				local newItem = new("Item"):Item(item:BuildRaw() .. "\n" .. e.line)
				build.itemsTab:AddItem(newItem, true)
				for _, id in ipairs(build.itemsTab.itemSetOrderList) do
					local s = build.itemsTab.itemSets[id]
					if (s.title == e.loadout or s.title == e.loadout .. " (baseline gear)") and s[e.slot] and s[e.slot].selItemId == oldId then
						s[e.slot].selItemId = newItem.id
						out[#out + 1] = s.title .. " " .. e.slot .. " +" .. e.line
					end
				end
				build.itemsTab.slots[e.slot]:SetSelItemId(newItem.id)
			end
			build.itemsTab:PopulateSlots()
			build.buildFlag = true
			recalcNow(build)
		end
		return { values = { log = out } }
	end

	if mode == "regem" then
		-- S.steps = [{loadout, levelDelta (active gems), replace = {groupLabel: {old: new}}, disable = [labels],
		-- enable = [labels]}]. Activates each loadout and edits its skill set in place (labels, pins kept).
		local function gemKey(name)
			for k, gd in pairs(build.data.gems) do if gd.name == name then return k end end
		end
		build:SyncLoadouts()
		local out = {}
		for _, st in ipairs(S.steps) do
			build:SetActiveLoadout(build:GetLoadoutByName(st.loadout))
			for _, grp in ipairs(build.skillsTab.socketGroupList) do
				local lab = grp.label or ""
				for _, g in ipairs(grp.gemList) do
					local isSup = g.gemData and g.gemData.grantedEffect and g.gemData.grantedEffect.support
					if st.levelDelta and lab ~= "" and not isSup and (g.level or 1) > 1 then g.level = g.level + st.levelDelta end
					local rep = st.replace and st.replace[lab]
					if rep and rep[g.nameSpec] then
						local key = gemKey(rep[g.nameSpec])
						if key then
							out[#out + 1] = st.loadout .. " " .. lab .. ": " .. g.nameSpec .. " -> " .. rep[g.nameSpec]
							g.nameSpec = build.data.gems[key].name; g.gemId = key; g.gemData = nil
						else out[#out + 1] = "unknown " .. rep[g.nameSpec] end
					end
				end
				for _, d in ipairs(st.disable or {}) do if lab == d then grp.enabled = false; out[#out + 1] = st.loadout .. " off " .. lab end end
				for _, d in ipairs(st.enable or {}) do if lab == d then grp.enabled = true end end
				build.skillsTab:ProcessSocketGroup(grp)
			end
			build.buildFlag = true
			recalcNow(build)
		end
		return { values = { log = out } }
	end

	if mode == "variant" then
		-- S.variants = {nodeId: effectId} on the active loadout's tree (multiple-choice ascendancy nodes).
		local out = {}
		for k, v in pairs(S.variants) do
			out[#out + 1] = k .. "=" .. tostring(build.spec:SwitchVariantNode(tonumber(k), tonumber(v)))
		end
		build.spec:BuildAllDependsAndPaths()
		build.buildFlag = true
		recalcNow(build)
		local o = outputOf(build)
		return { values = { log = out, CombinedDPS = o.CombinedDPS, TotalEHP = o.TotalEHP, ManaPerSecondCost = o.ManaPerSecondCost } }
	end

	if mode == "gearpair" then
		-- Undo of gearstrip that keeps both versions. S.list: loadout names; S.patterns: the lua patterns gearstrip
		-- dropped; S.suffix (default " (baseline gear)"). For each loadout: copy its item set to "<title><suffix>"
		-- (unlinked, so it forms no loadout), then in the loadout's own set equip, per slot, an item with the same
		-- name/base whose text minus the pattern lines equals the equipped item's text (the original target-gear item).
		local suffix = S.suffix or " (baseline gear)"
		local function norm(raw)
			local out = {}
			for line in (raw .. "\n"):gmatch("([^\n]*)\n") do
				local drop = line:match("^Unique ID") ~= nil
				for _, p in ipairs(S.patterns) do if line:match(p) then drop = true end end
				if not drop then out[#out + 1] = line end
			end
			return table.concat(out, "\n")
		end
		local function lineCount(raw) local n = 0 for _ in raw:gmatch("\n") do n = n + 1 end return n end
		build:SyncLoadouts()
		local rep = {}
		for _, nm in ipairs(S.list) do
			build:SetActiveLoadout(build:GetLoadoutByName(nm))
			recalcNow(build)
			local iset = build.itemsTab.activeItemSet
			local exists = false
			for _, id in ipairs(build.itemsTab.itemSetOrderList) do
				if build.itemsTab.itemSets[id].title == nm .. suffix then exists = true end
			end
			if not exists then build.itemsTab:CopyItemSet(iset.id, nm .. suffix) end
			local changed, missing = {}, {}
			for slotName, sl in pairs(iset) do
				local item = type(sl) == "table" and sl.selItemId and sl.selItemId ~= 0 and build.itemsTab.items[sl.selItemId]
				if item and item.name then
					local raw = item:BuildRaw()
					local key = norm(raw)
					local best
					for id, c in pairs(build.itemsTab.items) do
						if id ~= item.id and c.name == item.name and c.baseName == item.baseName then
							local craw = c:BuildRaw()
							if lineCount(craw) > lineCount(raw) and norm(craw) == key then
								if not best or lineCount(craw) > lineCount(best:BuildRaw()) then best = c end
							end
						end
					end
					if best and build.itemsTab.slots[slotName] then
						build.itemsTab.slots[slotName]:SetSelItemId(best.id)
						changed[#changed + 1] = slotName
					else
						missing[#missing + 1] = slotName
					end
				end
			end
			build.itemsTab:PopulateSlots()
			build.buildFlag = true
			recalcNow(build)
			table.sort(changed)
			rep[#rep + 1] = string.format("%s | restored: %s | no original found: %s", nm, table.concat(changed, ", "), table.concat(missing, ", "))
		end
		if S.out then local fh = assert(io.open(S.out, "w")); fh:write(table.concat(rep, "\n")); fh:close() end
		return { values = { rows = rep } }
	end

	if mode == "bestsupports" then
		-- S.group, S.sockets, S.maxTier, S.metric (default CombinedDPS), S.statSet, S.exclude[names], S.fixed[names]
		-- (always kept), S.top (runner-ups to report per slot). Greedy fill + one swap round. Restores the group.
		local group = build.skillsTab.socketGroupList[S.group]
		local oldMain = build.mainSocketGroup
		build.mainSocketGroup = S.group
		local saved = {}
		for i, g in ipairs(group.gemList) do saved[i] = g end
		local active = {}
		for _, g in ipairs(saved) do
			if not (g.gemData and g.gemData.grantedEffect and g.gemData.grantedEffect.support) then active[#active + 1] = g end
		end
		local metric = S.metric or "CombinedDPS"
		local excl = {}
		for _, n in ipairs(S.exclude or {}) do excl[n] = true end
		local only
		if S.only then only = {} for _, n in ipairs(S.only) do only[n] = true end end
		recalcNow(build)
		local as0 = group.displaySkillList and group.displaySkillList[1]
		local cands = {}
		for k, gd in pairs(build.data.gems) do
			local ge = gd.grantedEffect
			local tier = tonumber(gd.Tier or 0) or 0
			if ge and ge.support and tier >= 1 and tier <= (S.maxTier or 5) and not gd.name:match("^Lineage") and not excl[gd.name] and (not only or only[gd.name])
				and as0 and _G.calcLib.canGrantedEffectSupportActiveSkill(ge, as0) then
				cands[#cands + 1] = { key = k, name = gd.name, fam = gd.gemFamily or gd.name, tier = tier }
			end
		end
		local function evalRaw(list)
			group.gemList = {}
			for _, g in ipairs(active) do group.gemList[#group.gemList + 1] = g end
			for _, c in ipairs(list) do
				group.gemList[#group.gemList + 1] = { nameSpec = c.name, gemId = c.key, level = 1, quality = 0, enabled = true, enableGlobal1 = true, enableGlobal2 = true, count = 1 }
			end
			build.skillsTab:ProcessSocketGroup(group)
			if S.statSet then
				local as = group.displaySkillList and group.displaySkillList[1]
				if as then
					local src = as.activeEffect.srcInstance
					src.statSet = src.statSet or {}
					src.statSet[as.activeEffect.grantedEffect.id] = S.statSet
				end
			end
			build.buildFlag = true
			recalcNow(build)
			local o = outputOf(build)
			return o[metric] or 0, o
		end
		local function eval(list)
			local ok, v, o = pcall(evalRaw, list)
			if ok then return v, o end
			return -1, {}
		end
		local function byName(n) for _, c in ipairs(cands) do if c.name == n then return c end end end
		local picked = {}
		for _, n in ipairs(S.fixed or {}) do local c = byName(n); if c then picked[#picked + 1] = c end end
		local base = eval({})
		local steps = {}
		while #picked < S.sockets do
			local fams = {}
			for _, p in ipairs(picked) do fams[p.fam] = true end
			local scored = {}
			for _, c in ipairs(cands) do
				if not fams[c.fam] then
					local trial = {}
					for _, p in ipairs(picked) do trial[#trial + 1] = p end
					trial[#trial + 1] = c
					local ok, v = pcall(eval, trial)
					if ok then scored[#scored + 1] = { c = c, v = v } end
				end
			end
			table.sort(scored, function(a, b) return a.v > b.v end)
			if not scored[1] then break end
			picked[#picked + 1] = scored[1].c
			local tops = {}
			for i = 1, math.min(S.top or 4, #scored) do tops[#tops + 1] = string.format("%s(T%d) %.0f", scored[i].c.name, scored[i].c.tier, scored[i].v) end
			steps[#steps + 1] = table.concat(tops, " | ")
		end
		-- one swap round
		local cur = eval(picked)
		local nFixed = #(S.fixed or {})
		for i = nFixed + 1, (S.noswap and 0 or #picked) do
			local fams = {}
			for j, p in ipairs(picked) do if j ~= i then fams[p.fam] = true end end
			for _, c in ipairs(cands) do
				if not fams[c.fam] and c.name ~= picked[i].name then
					local trial = {}
					for j, p in ipairs(picked) do trial[j] = p end
					trial[i] = c
					local ok, v = pcall(eval, trial)
					if ok and v > cur * 1.001 then cur = v; picked = trial; steps[#steps + 1] = "swap -> " .. c.name .. " " .. string.format("%.0f", v) end
				end
			end
		end
		local final, o = eval(picked)
		local names = {}
		for _, p in ipairs(picked) do names[#names + 1] = p.name .. "(T" .. p.tier .. ")" end
		local result = { skill = as0 and as0.activeEffect.grantedEffect.name, base = base, final = final, picks = names, steps = steps,
			mana = o.ManaPerSecondCost, speed = o.Speed, candidates = #cands }
		group.gemList = saved
		build.skillsTab:ProcessSocketGroup(group)
		build.mainSocketGroup = oldMain
		build.buildFlag = true
		recalcNow(build)
		return { values = result }
	end

	if mode == "compat" then
		-- For each loadout in S.names: support gems that PoB applies to no active skill in their group.
		local report = {}
		for _, nm in ipairs(S.names) do
			build:SyncLoadouts()
			build:SetActiveLoadout(build:GetLoadoutByName(nm))
			build.characterLevelAutoMode = true
			recalcNow(build)
			local rows = {}
			for gi, group in ipairs(build.skillsTab.socketGroupList) do
				local used, actives = {}, {}
				for _, as in ipairs(group.displaySkillList or {}) do
					actives[#actives + 1] = as.activeEffect.grantedEffect.name
					for _, eff in ipairs(as.effectList or {}) do
						if eff.grantedEffect.support then used[eff.grantedEffect.name] = (used[eff.grantedEffect.name] or "") .. as.activeEffect.grantedEffect.name .. " " end
					end
				end
				local bad, supCount = {}, 0
				for _, gem in ipairs(group.gemList) do
					local ge = gem.gemData and gem.gemData.grantedEffect
					if ge and ge.support then
						supCount = supCount + 1
						if not used[ge.name] then bad[#bad + 1] = ge.name end
					end
				end
				rows[#rows + 1] = { group = group.label or tostring(gi), actives = table.concat(actives, "/"), supports = supCount, unsupported = bad }
			end
			report[#report + 1] = { loadout = nm, groups = rows }
		end
		if S.out then
			local lines = {}
			for _, r in ipairs(report) do
				for _, g in ipairs(r.groups) do
					lines[#lines + 1] = r.loadout:sub(1, 2) .. " " .. g.group .. " [" .. g.actives .. "] supports=" .. g.supports .. (#g.unsupported > 0 and (" IGNORED: " .. table.concat(g.unsupported, ", ")) or "")
				end
			end
			local fh = assert(io.open(S.out, "w"))
			fh:write(table.concat(lines, "\n"))
			fh:close()
			return { values = { written = #lines } }
		end
		return { values = { report = report } }
	end

	if mode == "export" then
		local res = api.build_export({ format = "code" })
		local out = assert(io.open(S.out, "w"))
		out:write(res.code)
		out:close()
		return { values = { written = S.out, length = #res.code } }
	end

	if mode == "gameexport" then
		-- S.exports = [{name, stages=[{loadout, level}], description}]: planner data as JSON to S.out, without the
		-- game's BuildPlanner folder (the build_export_game tool always writes there).
		-- Two additions to the tool: skills granted by gear or the ascendancy (Parry, Blood of the Arena) are included when
		-- they hold supports, and each skill's hover text starts with the "(...)" part of its group label ("Set 1").
		local out, hidden, where = {}, {}, {}
		for _, setId in ipairs(build.skillsTab.skillSetOrderList) do
			for _, group in ipairs(build.skillsTab.skillSets[setId].socketGroupList) do
				local active, supports
				for _, gem in ipairs(group.gemList or {}) do
					local data = gem.gemData
					if data and data.grantedEffect and data.grantedEffect.support then supports = true
					elseif data and not active then active = data.gameId end
				end
				if group.source and supports then hidden[#hidden + 1] = { group, group.source }; group.source = nil end
				local text = (group.label or ""):match("%((.-)%)%s*$")
				if active and text and not where[active] then where[active] = text end
			end
		end
		local ok, err = pcall(function()
			for _, a in ipairs(S.exports) do
				local r = api.build_export_game(a)
				for _, f in ipairs(r.files) do
					for i, sk in ipairs(f.build.skills or {}) do
						if type(sk) == "string" then sk = { id = sk }; f.build.skills[i] = sk end
						local text = where[sk.id]
						if text then sk.additional_text = text .. (sk.additional_text and (". " .. sk.additional_text) or "") end
					end
					out[#out + 1] = f
				end
			end
		end)
		for _, e in ipairs(hidden) do e[1].source = e[2] end
		if not ok then error(err, 0) end
		local fh = assert(io.open(S.out, "w")); fh:write(dkjson.encode(out)); fh:close()
		return { values = { files = #out } }
	end

	if mode == "setnodes" then
		-- Set the ACTIVE loadout's passive (non-ascendancy) nodes to exactly S.nodes = {"id": set} (0 = shared).
		-- Ascendancy nodes and the class start are left alone. Returns counts, level and a connectivity check via ws.
		local spec = build.spec
		for id, n in pairs(spec.allocNodes) do
			if isPassive(n) then n.alloc = false; n.allocMode = 0; spec.allocNodes[id] = nil end
		end
		for sid, set in pairs(S.nodes) do
			local n = spec.nodes[tonumber(sid)]
			if n then n.alloc = true; n.allocMode = set; spec.allocNodes[n.id] = n else L("setnodes: no node " .. sid) end
		end
		spec:BuildAllDependsAndPaths()
		build.buildFlag = true
		recalcNow(build)
		mode = "ws"
		S = { }
	end

	if mode == "treecmp" or mode == "treeset" then
		-- Exact tree comparison. S.list = [{name, nodes = {"id": set}, attr = {"id": 1 Str | 2 Dex | 3 Int}, config}]: set the
		-- active loadout's passives to exactly each list (no path guessing, unlike simlist), report S.stats, then restore the
		-- tree and config. Attribute nodes without an entry in `attr` keep their choice, or become Strength when they had none.
		-- mode "treeset": apply S.list[1] and keep it.
		local spec = build.spec
		local stats = S.stats or { "CombinedDPS", "TotalDPS", "TotalEHP", "Life" }
		local state = spec:CreateUndoState()
		local lines = {}
		for _, e in ipairs(S.list) do
			for id, n in pairs(spec.allocNodes) do
				if isPassive(n) then n.alloc = false; n.allocMode = 0; spec.allocNodes[id] = nil end
			end
			local lost = {}
			for sid, set in pairs(e.nodes) do
				local id = tonumber(sid)
				local n = spec.nodes[id]
				if n then
					if n.isAttribute then
						local want = e.attr and e.attr[sid]
						if want or not spec.hashOverrides[id] then spec:SwitchAttributeNode(id, want or 1) end
						n = spec.nodes[id]
					end
					n.alloc = true; n.allocMode = set; spec.allocNodes[id] = n
				else lost[#lost + 1] = sid end
			end
			spec:BuildAllDependsAndPaths()
			local before = {}
			for k in pairs(e.config or {}) do before[k] = build.configTab.input[k] or false end
			if e.config then api.config_set({ values = e.config, reveal = false }) end
			build.buildFlag = true
			recalcNow(build)
			local left = 0
			for sid in pairs(e.nodes) do if not spec.allocNodes[tonumber(sid)] then lost[#lost + 1] = sid .. "(cut off)" else left = left + 1 end end
			local _, _, _, _, w1, w2, w3 = spec:CountAllocNodes()
			local o, t = outputOf(build), {}
			for _, k in ipairs(stats) do t[#t + 1] = k .. "=" .. (type(o[k]) == "number" and string.format("%.0f", o[k]) or tostring(o[k])) end
			lines[#lines + 1] = string.format("%s | shared %d sets %d/%d/%d | %s%s", e.name or "?", left - (w1 + w2 + w3), w1, w2, w3, table.concat(t, " "), #lost > 0 and (" | LOST " .. table.concat(lost, ",")) or "")
			if mode == "treeset" then
				build:EstimatePlayerProgress(); recalcNow(build)
				return { values = { lines = lines, level = build.characterLevel } }
			end
			if e.config then api.config_set({ values = before, reveal = false }) end
		end
		spec:RestoreUndoState(state)
		build.buildFlag = true
		recalcNow(build)
		if S.out then
			local fh = assert(io.open(S.out, "w")); fh:write(table.concat(lines, "\n")); fh:close()
			return { values = { written = #lines } }
		end
		return { values = { lines = lines } }
	end

	if mode == "setgreedy" then
		-- Greedy fill of ONE weapon set: S.set (1-3), S.points (set points to add), S.cands (node ids) or S.candFile,
		-- S.main = {group, statSet} (a skill pinned to that set, so its passives count), S.metric (default CombinedDPS),
		-- S.w (EHP weight, default 0.5), S.maxCost (default 8), S.fill (default true: spend leftovers on adjacent
		-- smalls). Each candidate is allocated in set mode (the set's own pathing), measured, and removed again.
		local spec = build.spec
		local metric = S.metric or "CombinedDPS"
		local w = S.w or 0.5
		if S.main then pcall(api.main_skill_set, S.main) end
		recalcNow(build)
		local cands = S.cands or {}
		if S.candFile then
			local cf = assert(io.open(S.candFile, "r")); cands = dkjson.decode(cf:read("*a")); cf:close()
		end
		local function setCount()
			local c = 0
			for _, n in pairs(spec.allocNodes) do if isPassive(n) and (n.allocMode or 0) == S.set then c = c + 1 end end
			return c
		end
		local function val() local o = outputOf(build); return o[metric] or 0, o.TotalEHP or 0 end
		local function trial(n)
			-- Returns cost 0 (rejected) when the path would move an allocated node into another pool
			-- (PoB converts set nodes on a shared path, which breaks the per-set budgets).
			local before = {}
			for k, nn in pairs(spec.allocNodes) do before[k] = nn.allocMode or 0 end
			spec.allocMode = S.set
			spec:AllocNode(n)
			spec.allocMode = 0
			local added, moved = {}, false
			for k, nn in pairs(spec.allocNodes) do
				if before[k] == nil then added[#added + 1] = nn elseif (nn.allocMode or 0) ~= before[k] then moved = true end
			end
			local m, e = 0, 0
			if not moved then
				build.buildFlag = true
				recalcNow(build)
				m, e = val()
			end
			for _, nn in ipairs(added) do spec.allocNodes[nn.id] = nil; nn.alloc = false; nn.allocMode = 0 end
			for k, mode0 in pairs(before) do
				local nn = spec.nodes[k]
				if nn then nn.allocMode = mode0; if not spec.allocNodes[k] then spec.allocNodes[k] = nn; nn.alloc = true end end
			end
			spec:BuildAllDependsAndPaths()
			if moved then return 0, m, e end
			return #added, m, e
		end
		local function commit(n)
			spec.allocMode = S.set
			spec:AllocNode(n)
			spec.allocMode = 0
			build.buildFlag = true
			recalcNow(build)
		end
		local startCount = setCount()
		local m00, e00 = val()
		local picks = {}
		for _ = 1, 40 do
			local room = math.min(S.maxCost or 8, S.points - (setCount() - startCount))
			if room <= 0 then break end
			local m0, e0 = val()
			if m0 <= 0 then m0 = 1 end
			if e0 <= 0 then e0 = 1 end
			local best, bestScore, bestCost
			for _, id in ipairs(cands) do
				local n = spec.nodes[tonumber(id)]
				if n and not n.alloc then
					local cost, m, e = trial(n)
					if cost > 0 and cost <= room then
						local score = ((m / m0 - 1) + w * (e / e0 - 1)) / cost
						if not bestScore or score > bestScore then best, bestScore, bestCost = n, score, cost end
					end
				end
			end
			if not best or bestScore <= 0 then break end
			commit(best)
			picks[#picks + 1] = string.format("%s (%d, %+.1f%%/pt)", best.dn, bestCost, bestScore * 100)
		end
		if S.fill ~= false then
			for _ = 1, 30 do
				if S.points - (setCount() - startCount) <= 0 then break end
				local m0, e0 = val()
				if m0 <= 0 then m0 = 1 end
				if e0 <= 0 then e0 = 1 end
				local best, bestScore
				for _, n in pairs(spec.nodes) do
					if not n.alloc and isPassive(n) and (n.type == "Normal" or n.type == "Notable") and n.linked then
						local adj = false
						for _, l in ipairs(n.linked) do
							if l.alloc and not l.ascendancyName and ((l.allocMode or 0) == 0 or l.allocMode == S.set) then adj = true break end
						end
						if adj then
							local cost, m, e = trial(n)
							if cost == 1 then
								local score = (m / m0 - 1) + w * (e / e0 - 1)
								if not bestScore or score > bestScore then best, bestScore = n, score end
							end
						end
					end
				end
				if not best then break end
				commit(best)
				picks[#picks + 1] = "+" .. best.dn
			end
		end
		local m1, e1 = val()
		return { values = { set = S.set, added = setCount() - startCount, picks = picks,
			before = { metric = m00, ehp = e00 }, after = { metric = m1, ehp = e1 } } }
	end

	if mode == "dumpalloc" then
		-- Allocated passive nodes of the active loadout: id | name | type | #dependents | stats | allocated neighbours (S.out file).
		local lines = {}
		for id, n in pairs(build.spec.allocNodes) do
			if isPassive(n) then
				local nb = {}
				for _, l in ipairs(n.linked or {}) do
					if l.alloc and not l.ascendancyName then nb[#nb + 1] = tostring(l.id) end
				end
				local nd = 0
				for _ in pairs(n.depends or {}) do nd = nd + 1 end
				lines[#lines + 1] = string.format("%s | %s | %s | ws=%s | dep=%d | %s | nb=%s", tostring(id), tostring(n.dn), tostring(n.type), tostring(n.allocMode or 0), nd, table.concat(n.sd or {}, "; "), table.concat(nb, ","))
			end
		end
		table.sort(lines)
		local fh = assert(io.open(S.out, "w"))
		fh:write(table.concat(lines, "\n"))
		fh:close()
		return { values = { written = #lines } }
	end

	if mode == "ws" then
		-- Weapon set edits on the ACTIVE loadout. S.convert = [{set, nodes[ids]}] turns allocated shared nodes into set-N-only nodes
		-- (set 0 = back to shared); S.alloc = [{set, nodes[ids]}] allocates (with path) in weapon set mode; S.dealloc = [ids];
		-- S.groups = [{label, sets=[1,2,3], enabled}] pins skill groups in the active skill set; S.itemSet = weaponSet (1-3) active.
		-- Returns point accounting per set.
		local spec = build.spec
		for _, c in ipairs(S.convert or {}) do
			for _, id in ipairs(c.nodes) do
				local n = spec.nodes[id]
				if n and n.alloc then n.allocMode = c.set else L("convert: node " .. id .. " not allocated") end
			end
		end
		spec:BuildAllDependsAndPaths()
		for _, a in ipairs(S.alloc or {}) do
			spec.allocMode = a.set
			for _, id in ipairs(a.nodes) do
				local n = spec.nodes[id]
				if n and not n.alloc then spec:AllocNode(n) elseif n then L("alloc: already allocated " .. id) else L("alloc: no node " .. id) end
			end
			spec.allocMode = 0
		end
		if S.probe then
			-- S.probe = {set=N, nodes=[ids]}: cost (extra nodes) of allocating each node alone in set N, then undone.
			for _, id in ipairs(S.probe.nodes) do
				local n = spec.nodes[id]
				if n and not n.alloc then
					local before = {}
					for k in pairs(spec.allocNodes) do before[k] = true end
					spec.allocMode = S.probe.set
					spec:AllocNode(n)
					spec.allocMode = 0
					local added, names = 0, {}
					for k, nn in pairs(spec.allocNodes) do
						if not before[k] then added = added + 1; names[#names + 1] = tostring(nn.dn) .. "/" .. tostring(nn.allocMode) end
					end
					L(string.format("probe %s %s: +%d (%s)", id, tostring(n.dn), added, table.concat(names, ",")))
					for k, nn in pairs(spec.allocNodes) do
						if not before[k] then spec.allocNodes[k] = nil; nn.alloc = false; nn.allocMode = 0 end
					end
					spec:BuildAllDependsAndPaths()
				else L("probe skip " .. tostring(id)) end
			end
		end
		if S.prune then
			-- S.prune = {set=N, keep=[ids]}: deallocate every set-N node not in keep.
			local keep = {}
			for _, id in ipairs(S.prune.keep or {}) do keep[id] = true end
			local drop = {}
			for id, n in pairs(spec.allocNodes) do
				if (n.allocMode or 0) == S.prune.set and not keep[id] then drop[#drop + 1] = n end
			end
			for _, n in ipairs(drop) do spec:DeallocSingleNode(n) end
			spec:BuildAllDependsAndPaths()
			L("pruned " .. #drop)
		end
		for _, id in ipairs(S.dealloc or {}) do
			local n = spec.nodes[id]
			if n and n.alloc then spec:DeallocNode(n) else L("dealloc: not allocated " .. tostring(id)) end
		end
		for _, g in ipairs(S.groups or {}) do
			local hit = false
			for gi, grp in ipairs(build.skillsTab.socketGroupList) do
				if (g.label and grp.label == g.label) or (g.index and gi == g.index) then
					hit = true
					local want = {}
					for _, s in ipairs(g.sets) do want[s] = true end
					for s = 1, 3 do grp["set" .. s] = want[s] and true or false end
					if g.enabled ~= nil then grp.enabled = g.enabled end
					build.skillsTab:ProcessSocketGroup(grp)
				end
			end
			if not hit then L("group not found: " .. tostring(g.label or g.index)) end
		end
		if S.itemSet then build.itemsTab.activeItemSet.weaponSet = S.itemSet end
		if S.copyWeapon then
			-- S.copyWeapon = {from="Weapon 1", to="Weapon 1 Set 3"} (to="" clears the target slot)
			local iset = build.itemsTab.activeItemSet
			local src = iset[S.copyWeapon.from] and build.itemsTab.items[iset[S.copyWeapon.from].selItemId]
			if S.copyWeapon.clear then
				build.itemsTab.slots[S.copyWeapon.to]:SetSelItemId(0)
			elseif src then
				local newItem = new("Item"):Item(src:BuildRaw())
				build.itemsTab:AddItem(newItem, true)
				build.itemsTab.slots[S.copyWeapon.to]:SetSelItemId(newItem.id)
				L("copied " .. tostring(src.name) .. " to " .. S.copyWeapon.to)
			end
			build.itemsTab:PopulateSlots()
		end
		build.buildFlag = true
		recalcNow(build)
		build:EstimatePlayerProgress()
		recalcNow(build)
		local used, _, _, _, w1, w2, w3 = spec:CountAllocNodes()
		local o = outputOf(build)
		-- Connectivity check: from the class start, over shared nodes (+ own-set nodes), which allocated passives are unreachable?
		local broken = {}
		for set = 1, 3 do
			local seen, q = {}, {}
			for id, n in pairs(spec.allocNodes) do
				if n.type == "ClassStart" then seen[id] = true; q[#q + 1] = n end
			end
			local qi = 1
			while qi <= #q do
				local n = q[qi]; qi = qi + 1
				for _, l in ipairs(n.linked or {}) do
					if l.alloc and not seen[l.id] and ((l.allocMode or 0) == 0 or l.allocMode == set) then
						seen[l.id] = true; q[#q + 1] = l
					end
				end
			end
			for id, n in pairs(spec.allocNodes) do
				if isPassive(n) and not seen[id] and ((n.allocMode or 0) == 0 or n.allocMode == set) then
					broken[#broken + 1] = "set" .. set .. ":" .. tostring(n.dn) .. "(" .. id .. ")"
				end
			end
		end
		return { values = { log = log, broken = broken, used = used, ws1 = w1, ws2 = w2, ws3 = w3, level = build.characterLevel,
			TotalDPS = o.TotalDPS, CombinedDPS = o.CombinedDPS, TotalEHP = o.TotalEHP, Life = o.Life,
			activeSet = build.itemsTab.activeItemSet.weaponSet } }
	end

	if mode == "nbrs" then
		-- S.ids: nodes; list each one's neighbours (id, name, alloc/ws, stats) within S.depth hops (default 1), S.out file.
		local lines, seen = {}, {}
		local function walk(n, d, depth)
			for _, l in ipairs(n.linked or {}) do
				if not l.ascendancyName and l.type ~= "ClassStart" and not seen[l.id] then
					seen[l.id] = true
					lines[#lines + 1] = string.format("%s%s | %s | %s | alloc=%s ws=%s | %s", string.rep("  ", d), tostring(l.id), tostring(l.dn), tostring(l.type), tostring(l.alloc), tostring(l.allocMode or 0), table.concat(l.sd or {}, "; "))
					if d < depth then walk(l, d + 1, depth) end
				end
			end
		end
		for _, id in ipairs(S.ids) do
			local n = build.spec.nodes[id]
			seen[id] = true
			lines[#lines + 1] = "== " .. id .. " " .. tostring(n and n.dn)
			if n then walk(n, 1, S.depth or 1) end
		end
		local fh = assert(io.open(S.out, "w")); fh:write(table.concat(lines, "\n")); fh:close()
		return { values = { written = #lines } }
	end

	if mode == "simlist" then
		-- S.list = [{name, addNodes, removeNodes, equip, slots, config, level, act, toggle}]: run build_simulate on each and
		-- report S.stats (default DPS/EHP/life/max hits) as "after (pct)" lines. The build is unchanged.
		-- S.removeEach = true: also try removing every allocated passive with at most S.maxDep (default 6) dependants.
		-- S.addEach = {maxPath, match = [lua patterns on stat text], types = {Notable = true}}: try every reachable node.
		local stats = S.stats or { "CombinedDPS", "TotalEHP", "Life", "PhysicalMaximumHitTaken", "FireMaximumHitTaken", "ColdMaximumHitTaken", "LightningMaximumHitTaken", "ChaosMaximumHitTaken" }
		local list = S.list or {}
		if S.removeEach then
			for id, n in pairs(build.spec.allocNodes) do
				local nd = 0
				for _, d in ipairs(n.depends or {}) do if isPassive(d) then nd = nd + 1 end end
				if isPassive(n) and nd <= (S.maxDep or 6) then
					list[#list + 1] = { name = string.format("- %s %d ws%s dep%d", n.dn, id, tostring(n.allocMode or 0), nd), removeNodes = { tostring(id) } }
				end
			end
		end
		if S.addEach then
			local A = S.addEach
			for id, n in pairs(build.spec.nodes) do
				if isPassive(n) and not n.alloc and n.path and #n.path <= A.maxPath and (not A.types or A.types[n.type]) then
					local txt, hit = table.concat(n.sd or {}, "; "), not A.match
					for _, p in ipairs(A.match or {}) do if txt:match(p) then hit = true end end
					if hit then list[#list + 1] = { name = string.format("+ %s %d pts%d [%s]", n.dn, id, #n.path, txt), addNodes = { tostring(id) } } end
				end
			end
		end
		local lines = {}
		for _, e in ipairs(list) do
			local name = e.name
			e.name, e.stats = nil, stats
			local ok, r = pcall(api.build_simulate, e)
			local t = {}
			if ok then
				for _, k in ipairs(stats) do
					local v = r.stats[k] or {}
					t[#t + 1] = string.format("%s=%s(%+.1f%%)", k, type(v.after) == "number" and string.format("%.0f", v.after) or tostring(v.after), type(v.pct) == "number" and v.pct or 0)
				end
				if r.unsupportedLines then t[#t + 1] = "UNSUPPORTED " .. dkjson.encode(r.unsupportedLines) end
			else
				t[1] = "ERR " .. (type(r) == "table" and dkjson.encode(r) or tostring(r))
			end
			lines[#lines + 1] = tostring(name) .. " | " .. table.concat(t, " ")
		end
		if not S.out then return { values = { lines = lines } } end
		local fh = assert(io.open(S.out, "w")); fh:write(table.concat(lines, "\n")); fh:close()
		return { values = { written = #lines } }
	end

	if mode == "mainall" then
		-- S.list = [{name, group, statSet}] (default: all loadouts, group 1): activate each, set its main skill, report stats.
		-- Token-saving defaults: S.list omitted = every loadout (main group 1, or e.group); S.out omitted = the lines come
		-- back inline in values.lines (one call, no file to read back). Active loadout is restored at the end.
		local lines = {}
		build:SyncLoadouts()
		local list = S.list
		if not list then
			list = {}
			for _, sp in ipairs(build.treeTab.specList) do list[#list + 1] = { name = sp.title or "Default", group = S.group or 1 } end
		end
		local startSpec = build.spec and build.spec.title
		for _, e in ipairs(list) do
			e.group = e.group or S.group or 1
			build:SyncLoadouts()
			build:SetActiveLoadout(build:GetLoadoutByName(e.name))
			build.characterLevelAutoMode = true
			recalcNow(build)
			build:EstimatePlayerProgress()
			recalcNow(build)
			local ok, err = pcall(api.main_skill_set, { group = e.group, statSet = e.statSet })
			recalcNow(build)
			local o = outputOf(build)
			if e.config then pcall(api.config_set, { values = e.config, reveal = false }); recalcNow(build); o = outputOf(build) end
			lines[#lines + 1] = string.format("%s | main=%d ok=%s | lvl=%s DPS=%.0f dot=%.0f comb=%.0f life=%.0f EHP=%.0f spirit=%s/%s | res %s/%s/%s/%s | Str %s/%s Dex %s/%s Int %s/%s | mana/use %s", e.name, e.group, tostring(ok), tostring(build.characterLevel), o.TotalDPS or 0, o.TotalDotDPS or 0, o.CombinedDPS or 0, o.Life or 0, o.TotalEHP or 0, tostring(o.SpiritUnreserved), tostring(o.Spirit), tostring(o.FireResist), tostring(o.ColdResist), tostring(o.LightningResist), tostring(o.ChaosResist), tostring(o.Str), tostring(o.ReqStr), tostring(o.Dex), tostring(o.ReqDex), tostring(o.Int), tostring(o.ReqInt), tostring(o.ManaCost))
		end
		if startSpec and startSpec ~= (build.spec and build.spec.title) then
			pcall(function() build:SetActiveLoadout(build:GetLoadoutByName(startSpec)); recalcNow(build) end)
		end
		if not S.out then return { values = { lines = lines } } end
		local fh = assert(io.open(S.out, "w"))
		fh:write(table.concat(lines, "\n"))
		fh:close()
		return { values = { written = #lines } }
	end

	if mode == "audit" then
		-- S.list = [loadout names] (default: all). Dump tree (notables + set), items, skill groups (gems, levels, pins,
		-- enabled), ascendancy, key stats per loadout to S.out.
		build:SyncLoadouts()
		local names = S.list
		if not names then
			names = {}
			for _, sp in ipairs(build.treeTab.specList) do names[#names + 1] = sp.title or "Default" end
		end
		local L2 = {}
		local function W(s) L2[#L2 + 1] = s end
		for _, nm in ipairs(names) do
			build:SetActiveLoadout(build:GetLoadoutByName(nm))
			build.characterLevelAutoMode = true
			recalcNow(build)
			build:EstimatePlayerProgress()
			recalcNow(build)
			local spec = build.spec
			local used, _, _, _, w1, w2, w3 = spec:CountAllocNodes()
			W("=================== " .. nm .. " | lvl " .. tostring(build.characterLevel) .. " | used " .. tostring(used) .. " ws " .. tostring(w1) .. "/" .. tostring(w2) .. "/" .. tostring(w3))
			local nt = {}
			local smalls = { [0] = {}, {}, {}, {} }
			for id, n in pairs(spec.allocNodes) do
				if isPassive(n) then
					local m = n.allocMode or 0
					if n.type == "Notable" or n.type == "Keystone" or n.isJewelSocket then
						nt[#nt + 1] = string.format("[%s] %s (%d): %s", m == 0 and "S" or ("W" .. m), n.dn, id, table.concat(n.sd or {}, "; "))
					else
						smalls[m][n.dn] = (smalls[m][n.dn] or 0) + 1
					end
				end
			end
			table.sort(nt)
			for _, s in ipairs(nt) do W("  " .. s) end
			for m = 0, 3 do
				local t = {}
				for k, v in pairs(smalls[m]) do t[#t + 1] = k .. " x" .. v end
				table.sort(t)
				W("  smalls " .. (m == 0 and "shared" or ("set" .. m)) .. ": " .. table.concat(t, ", "))
			end
			local asc = {}
			for _, n in pairs(spec.allocNodes) do
				if n.ascendancyName and n.type ~= "AscendClassStart" then asc[#asc + 1] = n.dn end
			end
			table.sort(asc)
			W("  ASC: " .. table.concat(asc, ", "))
			local iset = build.itemsTab.activeItemSet
			W("  ITEMS (" .. tostring(iset and iset.title) .. ", weaponSet " .. tostring(iset and iset.weaponSet) .. "):")
			for _, slotName in ipairs(build.itemsTab.orderedSlots and (function() local t = {} for _, s in ipairs(build.itemsTab.orderedSlots) do t[#t + 1] = s.slotName end return t end)() or {}) do
				local sl = iset and iset[slotName]
				local item = sl and sl.selItemId and build.itemsTab.items[sl.selItemId]
				if item then
					local mods = {}
					for _, ml in ipairs(item.explicitModLines or {}) do mods[#mods + 1] = ml.line end
					local imp = {}
					for _, ml in ipairs(item.implicitModLines or {}) do imp[#imp + 1] = ml.line end
					W(string.format("    %s: %s [%s] req L%s | imp: %s | %s", slotName, tostring(item.name), tostring(item.baseName), tostring(item.requirements and item.requirements.level), table.concat(imp, "; "), table.concat(mods, "; ")))
				end
			end
			local ss = build.skillsTab.skillSets[build.skillsTab.activeSkillSetId]
			W("  SKILLS (" .. tostring(ss and ss.title) .. "), main group " .. tostring(build.mainSocketGroup) .. ":")
			for gi, grp in ipairs(build.skillsTab.socketGroupList) do
				local gems = {}
				for _, g in ipairs(grp.gemList) do
					gems[#gems + 1] = string.format("%s%s L%s", g.enabled == false and "-" or "", tostring(g.nameSpec), tostring(g.level))
				end
				local pins = {}
				for s = 1, 3 do if grp["set" .. s] then pins[#pins + 1] = s end end
				W(string.format("    #%d %s%s sets[%s]: %s", gi, grp.enabled == false and "(off) " or "", tostring(grp.label), table.concat(pins, ","), table.concat(gems, ", ")))
			end
			local o = outputOf(build)
			local ks = { "CombinedDPS", "TotalDPS", "TotalDotDPS", "TotalEHP", "Life", "Mana", "FireResist", "ColdResist", "LightningResist", "ChaosResist", "Str", "Dex", "Int", "ReqStr", "ReqDex", "ReqInt", "Spirit", "SpiritUnreserved", "Armour", "Evasion", "EffectiveBlockChance", "ManaPerSecondCost", "ManaRegenRecovery", "Speed" }
			local t = {}
			for _, k in ipairs(ks) do
				local v = o[k]
				t[#t + 1] = k .. "=" .. (type(v) == "number" and string.format("%.0f", v) or tostring(v))
			end
			W("  STATS: " .. table.concat(t, " "))
			local cfg = build.configTab.configSets[build.configTab.activeConfigSetId]
			W("  CONFIG: " .. tostring(cfg and cfg.title))
		end
		local fh = assert(io.open(S.out, "w")); fh:write(table.concat(L2, "\n")); fh:close()
		return { values = { written = #L2 } }
	end

	if mode == "activate" or mode == "deleteDefault" then
		build:SyncLoadouts()
		if mode == "deleteDefault" then
			build:DeleteLoadout("Default", S.name)
			build:SyncLoadouts()
		end
		build:SetActiveLoadout(build:GetLoadoutByName(S.name))
		build.characterLevelAutoMode = true
		recalcNow(build)
		build:EstimatePlayerProgress()
		recalcNow(build)
		local o = outputOf(build)
		local main = build.calcsTab.mainEnv and build.calcsTab.mainEnv.player.mainSkill
		local names = { "CombinedDPS", "TotalDPS", "TotalDotDPS", "TotalEHP", "Life", "FireResist", "ColdResist",
			"LightningResist", "ChaosResist", "Str", "Dex", "Int", "ReqStr", "ReqDex", "ReqInt", "Spirit", "SpiritUnreserved",
			"Armour", "Evasion", "EffectiveBlockChance", "ManaPerSecondCost", "ManaRegenRecovery" }
		local st = {}
		for _, n in ipairs(names) do st[n] = o[n] end
		local notables = {}
		for nm in pairs(notableNames(build.spec)) do notables[#notables + 1] = nm end
		table.sort(notables)
		return { values = { active = build.spec.title, level = build.characterLevel, points = usedPts(),
			mainSkill = main and main.activeEffect and main.activeEffect.grantedEffect.name or "?",
			notables = notables, stats = st,
			specs = #build.treeTab.specList } }
	end

	local metric = S.metric or "CombinedDPS"
	local w = S.w or 2
	local srcNotables = {}

	if mode ~= "tree" then
		if findSpec(S.name) then Fail("BAD_ARGS", "loadout exists: " .. S.name) end
		local src = S.copyTreeFrom and findSpec(S.copyTreeFrom)
		if S.copyTreeFrom and not src then Fail("BAD_ARGS", "no tree named " .. S.copyTreeFrom) end
		if src then srcNotables = notableNames(build.treeTab.specList[src]) end
		build:CustomLoadout(src or -1, -1, -1, -1, S.name)
		build:SyncLoadouts()
		build:SetActiveLoadout(build:GetLoadoutByName(S.name))
		if not src then
			local ok, e = pcall(api.build_set, { class = "Duelist", ascendancy = "Master at Arms" })
			if not ok then L("build_set: " .. tostring(e)) end
		end
		for i, it in ipairs(S.items or {}) do
			local ok, e = pcall(api.item_add, { text = it.text, slots = it.slots })
			if not ok then L("item " .. i .. ": " .. tostring(type(e) == "table" and (e.message or e.code) or e)) end
		end
		for i, g in ipairs(S.skills or {}) do
			local ok, e = pcall(api.skill_group_add, { gems = g.gems, label = g.label, makeMain = g.main and true or false })
			if not ok then L("skill " .. i .. ": " .. tostring(type(e) == "table" and (e.message or e.code) or e)) end
		end
		if S.config then
			local ok, e = pcall(api.config_set, { values = S.config })
			if not ok then L("config: " .. tostring(type(e) == "table" and (e.message or e.code) or e)) end
		end
	end

	-- Level is per build; set it for this stage while the tree is computed.
	if S.level then
		build.characterLevel = S.level
		build.characterLevelAutoMode = false
		build.controls.characterLevel:SetText(build.characterLevel)
	end

	local spec = build.spec
	for _, id in ipairs(S.ascRefund or {}) do
		local n = spec.nodes[tonumber(id)]
		if n and n.alloc then spec:DeallocNode(n) end
	end
	local refunded = {}
	for _, id in ipairs(S.refund or {}) do
		local n = spec.nodes[tonumber(id)]
		if n and n.alloc then refunded[#refunded + 1] = n.dn; spec:DeallocNode(n) end
	end
	if S.asc and #S.asc > 0 then
		local ok, e = pcall(api.tree_allocate, { nodes = S.asc })
		if not ok then L("asc: " .. tostring(type(e) == "table" and (e.message or e.code) or e)) end
	end
	for k, v in pairs(S.variants or {}) do
		if not spec:SwitchVariantNode(tonumber(k), tonumber(v)) then L("variant fail " .. k) end
	end
	spec:BuildAllDependsAndPaths()
	if S.main then
		recalcNow(build)
		local ok, e = pcall(api.main_skill_set, S.main)
		if not ok then L("main: " .. tostring(type(e) == "table" and (e.message or e.code) or e)) end
	end
	recalcNow(build)

	local cands = {}
	if S.candFile then
		local cf = assert(io.open(S.candFile, "r"))
		cands = dkjson.decode(cf:read("*a"))
		cf:close()
	end
	local keep = {}
	for _, id in ipairs(S.keep or {}) do keep[tonumber(id)] = true end

	local function pctOf(s, k)
		return s[k] and s[k].before and s[k].before ~= 0 and (s[k].after / s[k].before - 1) * 100 or 0
	end
	local function greedy(budget, maxPts)
		local picks = {}
		for _ = 1, 200 do
			local room = math.min(maxPts, budget - usedPts())
			if room <= 0 then break end
			local best, bestScore, bestPts
			for _, id in ipairs(cands) do
				local node = build.spec.nodes[tonumber(id)]
				if node and not node.alloc then
					local ok, r = pcall(api.build_simulate, { addNodes = { id }, stats = { metric, "TotalEHP" } })
					if ok and r.applied and r.applied.pointsAdded and r.applied.pointsAdded > 0 and r.applied.pointsAdded <= room then
						local score = (pctOf(r.stats, metric) + w * pctOf(r.stats, "TotalEHP")) / r.applied.pointsAdded
						if not bestScore or score > bestScore then best, bestScore, bestPts = id, score, r.applied.pointsAdded end
					end
				end
			end
			if not best or bestScore <= 0 then break end
			api.tree_allocate({ nodes = { best } })
			recalcNow(build)
			picks[#picks + 1] = build.spec.nodes[tonumber(best)].dn .. " (" .. bestPts .. ")"
		end
		-- Spend leftover points on the best single frontier nodes.
		for _ = 1, 60 do
			if budget - usedPts() <= 0 then break end
			local best, bestScore
			for id, node in pairs(build.spec.nodes) do
				if not node.alloc and isPassive(node) and (node.type == "Normal" or node.type == "Notable") and node.linked then
					local adj = false
					for _, l in ipairs(node.linked) do
						if l.alloc and not l.ascendancyName then adj = true break end
					end
					if adj then
						local ok, r = pcall(api.build_simulate, { addNodes = { tostring(id) }, stats = { metric, "TotalEHP" } })
						if ok and r.applied and r.applied.pointsAdded == 1 then
							local score = pctOf(r.stats, metric) + w * pctOf(r.stats, "TotalEHP")
							if not bestScore or score > bestScore then best, bestScore = id, score end
						end
					end
				end
			end
			if not best then break end
			api.tree_allocate({ nodes = { tostring(best) } })
			recalcNow(build)
			picks[#picks + 1] = "+" .. build.spec.nodes[best].dn
		end
		return picks
	end

	local function cur()
		local o = outputOf(build)
		return o[metric] or 0, o.TotalEHP or 0
	end

	local picks = {}
	if S.budget then
		picks = greedy(S.budget, S.maxPts or 8)
	end

	-- Local search: refund the leaf notable branch that is worth least per point, refill greedily, keep if better.
	local swaps = {}
	if S.improve and S.improve > 0 and S.budget then
		recalcNow(build)
		local m0, e0 = cur()
		if m0 <= 0 then m0 = 1 end
		if e0 <= 0 then e0 = 1 end
		local function obj() local m, e = cur(); return m / m0 + w * e / e0 end
		local function allocNb(n, excl)
			local t = {}
			for _, l in ipairs(n.linked) do
				if l.alloc and not l.ascendancyName and l ~= excl then t[#t + 1] = l end
			end
			return t
		end
		local function branchIds(node)
			if #allocNb(node) ~= 1 then return nil end
			local ids, prev, c = { node.id }, nil, node
			while true do
				local nb = allocNb(c, prev)
				if #nb ~= 1 then break end
				local nx = nb[1]
				if nx.type ~= "Normal" or #allocNb(nx) ~= 2 then break end
				ids[#ids + 1] = nx.id
				prev, c = c, nx
			end
			return ids
		end
		local function dealloc(ids)
			for _, id in ipairs(ids) do
				local n = build.spec.nodes[id]
				if n and n.alloc then build.spec:DeallocNode(n) end
			end
		end
		for _ = 1, S.improve do
			local baseObj = obj()
			local ids = {}
			for id, n in pairs(build.spec.allocNodes) do
				if isPassive(n) and (n.type == "Notable" or n.type == "Keystone") and not keep[id] then ids[#ids + 1] = id end
			end
			local bestIds, bestLoss
			for _, id in ipairs(ids) do
				local br = branchIds(build.spec.nodes[id])
				if br then
					local st = build.spec:CreateUndoState()
					dealloc(br)
					recalcNow(build)
					local loss = (baseObj - obj()) / #br
					build.spec:RestoreUndoState(st)
					if not bestLoss or loss < bestLoss then bestIds, bestLoss = br, loss end
				end
			end
			recalcNow(build)
			if not bestIds then break end
			local st = build.spec:CreateUndoState()
			local name = build.spec.nodes[bestIds[1]].dn
			dealloc(bestIds)
			recalcNow(build)
			local added = greedy(S.budget, S.maxPts or 8)
			recalcNow(build)
			local newObj = obj()
			if newObj > baseObj + 1e-4 then
				swaps[#swaps + 1] = { refund = name .. " (" .. #bestIds .. " pts)", add = added, gain = math.floor((newObj - baseObj) * 1000) / 10 }
			else
				build.spec:RestoreUndoState(st)
				recalcNow(build)
				break
			end
		end
	end

	build.characterLevelAutoMode = true
	build.controls.levelScalingButton.label = "Auto"
	recalcNow(build)

	local now = notableNames(build.spec)
	local added, removed = {}, {}
	for k in pairs(now) do if not srcNotables[k] then added[#added + 1] = k end end
	for k in pairs(srcNotables) do if not now[k] then removed[#removed + 1] = k end end
	table.sort(added) table.sort(removed)
	local asc = {}
	for _, n in pairs(build.spec.allocNodes) do
		if n.ascendancyName and n.type ~= "AscendClassStart" then asc[#asc + 1] = n.dn end
	end
	table.sort(asc)
	local o = outputOf(build)
	local stats = {}
	for _, k in ipairs(S.stats or { "CombinedDPS", "TotalDPS", "TotalDotDPS", "TotalEHP", "Life", "FireResist", "ColdResist", "LightningResist", "ChaosResist", "Str", "Dex", "Int", "ReqStr", "ReqDex", "ReqInt", "Spirit", "SpiritUnreserved", "Mana", "ManaPerSecondCost", "ManaRegenRecovery", "Armour", "Evasion", "EffectiveBlockChance", "DeflectChance" }) do
		local v = o[k]
		stats[k] = type(v) == "number" and math.floor(v * 10 + 0.5) / 10 or v
	end
	return { values = {
		loadout = build.spec.title, items = build.itemsTab.activeItemSet and build.itemsTab.activeItemSet.title,
		skills = build.skillsTab.skillSets[build.skillsTab.activeSkillSetId].title,
		config = build.configTab.configSets[build.configTab.activeConfigSetId].title,
		level = build.characterLevel, points = usedPts(), stats = stats,
		notablesAdded = added, notablesRemoved = removed, refunded = refunded, picks = picks, swaps = swaps,
		ascendancy = asc, log = log,
	} }
end
