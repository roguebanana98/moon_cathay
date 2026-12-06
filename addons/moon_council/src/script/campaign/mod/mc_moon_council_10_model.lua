-- Deterministic controller. No engine/UI calls, interfaces, clocks or RNG.
mc_moon_council_model = {}
local M=mc_moon_council_model
local D=mc_moon_council_data
local P=D.params
local function clamp(x,a,b) return math.max(a,math.min(b,x)) end
local function round(x) if x<0 then return -math.floor(-x+0.5) end return math.floor(x+0.5) end
local function copy(x) if type(x)~='table' then return x end local r={} for k,v in pairs(x) do r[k]=copy(v) end return r end
local function count(t) local n=0 for _ in pairs(t) do n=n+1 end return n end
local function contains(t,v) for _,x in ipairs(t) do if x==v then return true end end return false end
local function log(s,kind,text) s.events[#s.events+1]={turn=s.turn,kind=kind,text=text};while #s.events>50 do table.remove(s.events,1) end end
M.copy=copy;M.round=round
function M.new(turn)
    local s={schema_version=D.schema,cp=P.CP_INITIAL,turn=turn,init_turn=turn,last_income_turn=turn,next_submit_turn=turn,sequence=0,command_seq=0,seats={},policies={},pledges={},pledge_cd={},motions={},events={},bonus={},repeat_muster={},recent_threat={},battle_ids={},arrived_once=false}
    for _,r in ipairs(D.reps) do s.seats[r.id]={R=r.initial_r,T=0,expiry=0,lobby_cd=0,occupied=false} end
    return s
end
function M.refresh(s,w)
    if not w.valid or not w.membership_valid then return false end
    s.turn=w.turn;s.arrived_once=s.arrived_once or w.arrived
    for i,r in ipairs(D.reps) do
        s.seats[r.id].occupied=(i==1 and w.arrived==true) or (i>1 and i<=5) or (i>5 and (w.cores[r.id] or 0)>0)
        local seat=s.seats[r.id];if seat.expiry<=s.turn then seat.T=0 end
    end
    return true
end
function M.members(s) local n=0 for _,r in ipairs(D.reps) do if s.seats[r.id].occupied then n=n+1 end end return n end
function M.limit(s) return math.min(3,1+math.floor(math.max(0,M.members(s)-5)/3)) end
function M.authority(rep,p) return rep.id:sub(1,1)=='F' or p.cores[rep.id]==true end
function M.waiver(s,key) for _,p in ipairs(s.pledges) do if p.status=='active' and p.type==4 and p.target==key then return true end end return false end
function M.tax_pledge(s,key) for _,p in ipairs(s.pledges) do if (p.status=='active' or p.status=='pending') and p.type==5 and p.target==key then return true end end return false end
function M.interest(rep,policy,p,w)
    if not p or not p.data_valid then return nil end
    local direct=M.authority(rep,p);local v=0
    if policy==1 then v=direct and (5+(p.control<0 and 10 or 0)+(p.control<=P.CRISIS_CONTROL and 10 or 0)) or -5
    elseif policy==2 then if p.capital_tier==nil then return nil end;v=direct and (12+(p.capital_tier<=2 and 5 or 0)) or 0
    elseif policy==3 then v=direct and (-10+(p.recent_threat and 15 or 0)) or 0
    elseif policy==4 then v=direct and (-15+(p.enemy_near and 15 or 0)-(p.control<0 and 10 or 0)) or (w.in_war and 5 or 0)
    elseif policy==5 then v=direct and (5+(p.enemy_near and 15 or 0)) or 0
    elseif policy==6 then if p.corruption==nil then return nil end;v=direct and (5+(p.corruption>=P.CORRUPTION and 10 or 0)) or 0 end
    return clamp(v,P.I_MIN,P.I_MAX)
end
function M.vote(s,w,motion)
    local results={N=M.members(s),yes=0,no=0,abstain=0,members={}};results.required=math.floor(results.N/2)+1
    for _,r in ipairs(D.reps) do
        local seat=s.seats[r.id];local item={id=r.id,name=r.name,occupied=seat.occupied,R=seat.R,T=seat.T,expiry=seat.expiry,details={},P=0,C=0,veto=false,missing=#motion.targets==0}
        for k,v in ipairs(r.weights) do item.P=item.P+v*D.policies[motion.policy].vector[k] end
        item.P=round(item.P);item.L=clamp(seat.R+seat.T,P.L_MIN,P.L_MAX)
        local best=nil
        for _,key in ipairs(motion.targets) do
            local p=w.provinces[key];local interest=M.interest(r,motion.policy,p,w)
            item.details[#item.details+1]={target=key,I=interest,direct=p and M.authority(r,p) or false}
            if interest==nil then item.missing=true
            elseif best==nil or math.abs(interest)>math.abs(best) or (math.abs(interest)==math.abs(best) and interest<best) then best=interest;item.decisive=key end
            if p and M.authority(r,p) then
                if r.redline=='civilian' and motion.policy==4 and p.control<=P.CRISIS_CONTROL then item.veto=true;item.reason='Khủng hoảng dân sinh';item.veto_target=key end
                if r.redline=='port' and motion.policy==3 and p.port_besieged then item.veto=true;item.reason='Cảng đang bị vây';item.veto_target=key end
                if r.redline=='defence' and p.enemy_near then
                    for _,promise in ipairs(s.pledges) do
                        if promise.motion==motion.id and promise.type==4 and promise.target==key and promise.status=='pending' then item.veto=true;item.reason='Miễn huy động khi có địch gần';item.veto_target=key end
                    end
                end
            end
        end
        for _,promise in ipairs(s.pledges) do if promise.status=='pending' and promise.motion==motion.id and promise.recipient==r.id then item.C=D.pledges[promise.type].vote end end
        item.I=best;item.S=round(item.P+(best or 0)+P.REL_WEIGHT*item.L+item.C)
        if not seat.occupied then item.vote='vacant'
        elseif item.missing then item.vote='abstain';results.abstain=results.abstain+1
        elseif item.veto or item.S<=P.NO then item.vote='no';results.no=results.no+1
        elseif item.S>=P.YES then item.vote='yes';results.yes=results.yes+1
        else item.vote='abstain';results.abstain=results.abstain+1 end
        results.members[#results.members+1]=item
    end
    results.passed=results.yes>=results.required
    return results
end
function M.valid_targets(s,w,policy,targets,resolving)
    if not w.valid or not w.membership_valid then return false,'Chưa đọc được dữ liệu chiến dịch' end
    if not D.policies[policy] then return false,'Chính sách không hợp lệ' end
    if #targets<1 or #targets>M.limit(s) then return false,'Vượt số tỉnh theo số ghế hiện tại' end
    local seen={};local decision=resolving and s.turn or s.turn+P.NEGOTIATE_TURNS
    local surviving=0
    for _,a in ipairs(s.policies) do if a.ends>decision then surviving=surviving+1 end end
    if surviving>=P.POLICY_CAP then return false,'Đã hết suất chính sách' end
    for _,key in ipairs(targets) do
        if seen[key] then return false,'Trùng tỉnh mục tiêu' end;seen[key]=true
        local p=w.provinces[key]
        if not p or not p.owned or not p.data_valid then return false,'Tỉnh không còn hợp lệ hoặc thiếu dữ liệu' end
        if policy==2 and (not p.farm or p.capital_tier==nil) then return false,'Cần nhà nông nghiệp và dữ liệu thủ phủ' end
        if policy==3 and not p.port then return false,'Cần cảng đang hoạt động' end
        if policy==4 and (not w.in_war or not p.military or M.waiver(s,key)) then return false,'Cần chiến tranh, nhà tuyển; không được đang miễn huy động' end
        if policy==6 and (not p.faith or p.corruption==nil) then return false,'Cần nhà tín ngưỡng và dữ liệu corruption' end
        if (policy==1 or policy==5 or policy==6) and M.tax_pledge(s,key) then return false,'Xung đột Nhượng thuế' end
        for _,a in ipairs(s.policies) do
            if contains(a.targets,key) then
                if resolving or a.policy~=policy or s.turn<a.ends-P.POLICY_RETRY or decision<a.ends then return false,'Tỉnh đang có chính sách khác hoặc chưa đến hạn gia hạn' end
            end
        end
    end
    return true
end
local function rchange(s,id,delta) local seat=s.seats[id];seat.R=clamp(seat.R+delta,P.R_MIN,P.R_MAX) end
function M.reward(s,amount)
    local total=0;local keep={}
    for _,b in ipairs(s.bonus) do if b.turn>s.turn-P.BONUS_WINDOW then keep[#keep+1]=b;total=total+b.amount end end
    s.bonus=keep;local granted=math.max(0,math.min(amount,P.BONUS_CAP-total,P.CP_MAX-s.cp))
    if granted>0 then s.cp=s.cp+granted;s.bonus[#s.bonus+1]={turn=s.turn,amount=granted} end
    return granted
end
function M.finish_pledge(s,p,status)
    if p.status~='pending' and p.status~='active' then return end
    local active=p.status=='active';p.status=status;p.resolved_turn=s.turn
    s.pledge_cd[p.recipient..':'..p.type]=s.turn+P.PLEDGE_PAIR_CD
    if active then
        if status=='completed' then rchange(s,p.recipient,P.PLEDGE_R);if p.type<=3 then M.reward(s,P.ACTION_CP) end
        elseif status=='failed' then
            rchange(s,p.recipient,P.FAIL_R);s.cp=math.max(0,s.cp+P.FAIL_CP)
            for _,r in ipairs(D.reps) do if r.id~=p.recipient and s.seats[r.id].occupied then rchange(s,r.id,P.FAIL_OTHER_R) end end
        elseif status=='external' then rchange(s,p.recipient,P.EXTERNAL_R) end
    end
    log(s,'pledge',D.pledges[p.type].name..' — '..status)
end
function M.submit(s,w,policy,targets)
    if s.motion then return false,'Đang có phiên thương lượng' end
    if s.turn<s.next_submit_turn then return false,'Phiên kế tiếp ở lượt '..s.next_submit_turn end
    local ok,reason=M.valid_targets(s,w,policy,targets,false);if not ok then return false,reason end
    local fee=P.AGENDA_COST_PER_PROVINCE*#targets;if s.cp<fee then return false,'Không đủ Uy tín' end
    s.sequence=s.sequence+1;s.cp=s.cp-fee;s.next_submit_turn=s.turn+P.SESSION_GAP
    s.motion={id=s.sequence,policy=policy,targets=copy(targets),submit_turn=s.turn,deadline=s.turn+P.NEGOTIATE_TURNS,amend_count=0,target_count_at_submit=#targets,submission_fee_paid=fee,fee_transactions={{turn=s.turn,amount=fee,command=s.command_seq}},lobby_paid=0}
    log(s,'submit',D.policies[policy].name..': '..#targets..' tỉnh, '..fee..' Uy tín')
    return true
end
function M.amend(s,w,targets)
    local m=s.motion;if not m or s.turn>=m.deadline or m.amend_count>=P.AMEND_MAX then return false,'Không còn quyền sửa' end
    local ok,reason=M.valid_targets(s,w,m.policy,targets,false);if not ok then return false,reason end
    for _,p in ipairs(s.pledges) do if p.motion==m.id and p.status=='pending' and not contains(targets,p.target) then return false,'Bỏ tỉnh đang gắn cam kết; hãy hủy cam kết trước' end end
    local fee=math.max(0,P.AGENDA_COST_PER_PROVINCE*#targets-m.submission_fee_paid)
    if s.cp<fee then return false,'Không đủ Uy tín trả bù' end
    s.cp=s.cp-fee;m.submission_fee_paid=m.submission_fee_paid+fee;m.targets=copy(targets);m.amend_count=m.amend_count+1
    m.fee_transactions[#m.fee_transactions+1]={turn=s.turn,amount=fee,command=s.command_seq}
    log(s,'amend','Sửa phạm vi; trả bù '..fee..' Uy tín');return true
end
function M.lobby(s,id,strong)
    local seat=s.seats[id];if not seat or not seat.occupied then return false,'Ghế trống' end
    if s.turn<seat.lobby_cd or seat.T>0 then return false,'Đang có vận động hoặc chờ hồi' end
    local active=0;for _,r in pairs(s.seats) do if r.expiry>s.turn and r.T>0 then active=active+1 end end
    if active>=P.LOBBY_CAP then return false,'Đã vận động hai người' end
    local cost=strong and P.STRONG_COST or P.LIGHT_COST;if s.cp<cost then return false,'Không đủ Uy tín' end
    s.cp=s.cp-cost;seat.T=strong and P.STRONG_GAIN or P.LIGHT_GAIN;seat.expiry=s.turn+P.LOBBY_DURATION;seat.lobby_cd=s.turn+P.LOBBY_COOLDOWN
    if s.motion then s.motion.lobby_paid=s.motion.lobby_paid+cost end
    log(s,'lobby',id..': '..cost..' Uy tín');return true
end
function M.can_pledge(s,w,id,kind,target)
    local m=s.motion;local p=w.provinces[target];local seat=s.seats[id]
    if not m or s.turn>=m.deadline or not contains(m.targets,target) then return false,'Cần tỉnh của phiên đang thương lượng' end
    if not seat or not seat.occupied or not D.pledges[kind] then return false,'Người nhận hoặc cam kết không hợp lệ' end
    if not p or not p.owned or not p.data_valid then return false,'Không đủ dữ liệu tỉnh' end
    local rep;for _,r in ipairs(D.reps) do if r.id==id then rep=r end end
    if not M.authority(rep,p) then return false,'Người nhận không có thẩm quyền tại tỉnh' end
    local n=0
    for _,x in ipairs(s.pledges) do
        if x.status=='pending' or x.status=='active' then
            n=n+1;if x.recipient==id then return false,'Người nhận đã có cam kết' end
            if x.target==target and (x.type==kind or (x.type==5 and (m.policy==1 or m.policy==5 or m.policy==6))) then return false,'Cam kết trùng hoặc xung đột' end
        end
    end
    if n>=P.PLEDGE_CAP or (s.pledge_cd[id..':'..kind] or 0)>s.turn then return false,'Hết suất hoặc chưa hết thời gian chờ' end
    if kind==2 and not p.farm_buildable then return false,'Không có slot/nâng cấp farm tier II hợp lệ' end
    if kind==3 and #p.damaged==0 then return false,'Không có nhà hư hại để cam kết sửa' end
    if kind==4 then
        if not w.in_war or not p.military2 or m.policy==4 then return false,'Miễn huy động cần chiến tranh, nhà quân sự II và không phải đề xuất quân dịch' end
        for _,a in ipairs(s.policies) do if a.policy==4 and contains(a.targets,target) then return false,'Quân dịch còn hiệu lực' end end
    end
    if kind==5 then
        if m.policy==1 or m.policy==5 or m.policy==6 or M.tax_pledge(s,target) then return false,'Chồng giảm thuế' end
        for _,a in ipairs(s.policies) do if (a.policy==1 or a.policy==5 or a.policy==6) and contains(a.targets,target) then return false,'Chồng giảm thuế' end end
    end
    return true
end
function M.pledge(s,w,id,kind,target)
    local ok,why=M.can_pledge(s,w,id,kind,target);if not ok then return false,why end
    s.sequence=s.sequence+1;local p=w.provinces[target]
    s.pledges[#s.pledges+1]={id=s.sequence,motion=s.motion.id,recipient=id,type=kind,target=target,status='pending',created=s.turn,damaged=copy(p.damaged),construction_before=copy(p.constructing),streak=0,last_check=-1}
    log(s,'pledge','Cam kết '..D.pledges[kind].name..' với '..id);return true
end
function M.withdraw(s)
    if not s.motion then return false,'Không có phiên' end
    for _,p in ipairs(s.pledges) do if p.status=='pending' and p.motion==s.motion.id then M.finish_pledge(s,p,'withdrawn') end end
    s.motion.status='withdrawn';s.motions[#s.motions+1]=s.motion;s.motion=nil;return true
end
function M.resolve(s,w)
    local m=s.motion;if not m or s.turn<m.deadline then return end
    local ok,why=M.valid_targets(s,w,m.policy,m.targets,true)
    -- Pending promises cannot purchase a vote after their underlying task became invalid.
    for _,p in ipairs(s.pledges) do if p.motion==m.id and p.status=='pending' then
        local province=w.provinces[p.target];local invalid=not province or not province.owned or not s.seats[p.recipient].occupied
        if not invalid and p.type==2 then invalid=not province.farm_buildable end
        if not invalid and p.type==3 then
            local damaged={}
            for _,b in ipairs(p.damaged) do local now=province.buildings[b.slot];if now and now.key==b.key and now.health<100 then damaged[#damaged+1]=b end end
            p.damaged=damaged;invalid=#damaged==0
        end
        if not invalid and p.type==4 then invalid=not w.in_war or not province.military2 end
        if invalid then M.finish_pledge(s,p,'cancelled') end
    end end
    if ok then
        m.resolution_snapshot=M.vote(s,w,m);m.status=m.resolution_snapshot.passed and 'passed' or 'rejected'
    else m.status='cancelled';m.reason=why end
    if m.status=='passed' then
        s.policies[#s.policies+1]={id=m.id,policy=m.policy,targets=copy(m.targets),starts=s.turn,ends=s.turn+D.policies[m.policy].duration,approval=copy(m.resolution_snapshot.members)}
        for _,p in ipairs(s.pledges) do if p.motion==m.id and p.status=='pending' then p.status='active';p.activated=s.turn;p.activation_event_seq=s.build_sequence or 0;p.deadline=s.turn+D.pledges[p.type].duration;p.last_check=s.turn end end
        if m.policy==4 then
            for _,key in ipairs(m.targets) do
                local old=s.repeat_muster[key] or {};local ledger={}
                for _,v in ipairs(old) do if v.turn>s.turn-P.REPEAT_WINDOW then ledger[#ledger+1]=v end end
                if #ledger==1 or #ledger==2 then
                    for _,r in ipairs(D.reps) do if s.seats[r.id].occupied and M.authority(r,w.provinces[key]) then rchange(s,r.id,P.REPEAT_R) end end
                end
                ledger[#ledger+1]={turn=s.turn,motion=m.id};s.repeat_muster[key]=ledger
            end
        end
    else
        for _,p in ipairs(s.pledges) do if p.motion==m.id and p.status=='pending' then M.finish_pledge(s,p,m.status) end end
    end
    m.resolved_turn=s.turn;s.motions[#s.motions+1]=m;while #s.motions>20 do table.remove(s.motions,1) end
    log(s,'resolve',D.policies[m.policy].name..' — '..m.status);s.motion=nil
end
function M.tick(s,w)
    if not M.refresh(s,w) then return false,'Thiếu dữ liệu ghế; khóa cơ chế' end
    -- Expiry before votes and before income. Deleted targets are never restored by conquest.
    local active={}
    for _,a in ipairs(s.policies) do
        local owned={};for _,key in ipairs(a.targets) do if w.provinces[key] and w.provinces[key].owned then owned[#owned+1]=key end end
        if #owned==0 then log(s,'policy','Hủy do mất toàn bộ địa bàn')
        elseif s.turn>=a.ends then
            for _,v in ipairs(a.approval) do if v.occupied and (v.I or 0)>0 and s.seats[v.id].occupied then rchange(s,v.id,P.SERVICE_R) end end
            log(s,'policy',D.policies[a.policy].name..' hoàn tất')
        else a.targets=owned;active[#active+1]=a end
    end
    s.policies=active
    for _,p in ipairs(s.pledges) do
        if p.status=='active' or p.status=='pending' then
            local province=w.provinces[p.target]
            if not s.seats[p.recipient].occupied or not province or not province.owned then M.finish_pledge(s,p,'external')
            elseif p.status=='active' and p.last_check<s.turn then
                local success=false;local external=false;local self_failure=false
                if p.type==1 then p.streak=province.defending and (p.last_check==s.turn-1 and p.streak+1 or 1) or 0;success=p.streak>=3
                elseif p.type==2 then
                    for _,e in ipairs(s.build_events or {}) do if e.province==p.target and e.farm and e.tier>=2 and e.started>=p.activated and (e.start_seq or 0)>(p.activation_event_seq or 0) and e.turn>=p.activated then success=true end end
                elseif p.type==3 then
                    local repaired=true
                    for _,b in ipairs(p.damaged) do
                        local now=province.buildings[b.slot]
                        if not now or now.key~=b.key then
                            if province.self_changes and (province.self_changes[b.slot] or -1)>=p.activated then self_failure=true else external=true end
                        elseif now.health<100 then repaired=false end
                    end
                    p.streak=repaired and (p.last_check==s.turn-1 and p.streak+1 or 1) or 0;success=p.streak>=2 and not external
                elseif p.type==4 or p.type==5 then success=s.turn>=p.deadline end
                p.last_check=s.turn
                if self_failure then M.finish_pledge(s,p,'failed') elseif external then M.finish_pledge(s,p,'external') elseif success then M.finish_pledge(s,p,'completed') elseif s.turn>=p.deadline then M.finish_pledge(s,p,'failed') end
            end
        end
    end
    if s.turn>s.last_income_turn then s.cp=math.min(P.CP_MAX,s.cp+P.CP_INCOME);s.last_income_turn=s.turn end
    M.resolve(s,w)
    local pledges={};for _,p in ipairs(s.pledges) do if not p.resolved_turn or p.resolved_turn>s.turn-24 then pledges[#pledges+1]=p end end;s.pledges=pledges
    local builds={};for _,e in ipairs(s.build_events or {}) do if e.turn>s.turn-10 then builds[#builds+1]=e end end;s.build_events=builds
    for key,t in pairs(s.recent_threat) do if t<=s.turn-P.RECENT_WINDOW then s.recent_threat[key]=nil end end
    for key,t in pairs(s.battle_ids) do if t<=s.turn-12 then s.battle_ids[key]=nil end end
    for key,t in pairs(s.pledge_cd) do if t<=s.turn then s.pledge_cd[key]=nil end end
    return true
end
function M.defence(s,w,event_id,key)
    local numeric=tonumber(event_id)
    if numeric and numeric<=(s.last_defence_sequence or 0) then return false end
    if s.battle_ids[event_id] then return false end
    local p=w.provinces[key];if not p or not p.owned then return false end
    s.battle_ids[event_id]=s.turn;if numeric then s.last_defence_sequence=numeric end
    M.reward(s,P.DEFENCE_CP);s.recent_threat[key]=s.turn
    for _,r in ipairs(D.reps) do if s.seats[r.id].occupied and M.authority(r,p) then rchange(s,r.id,P.DEFENCE_R) end end
    log(s,'defence','Bảo vệ '..key);return true
end
function M.command(s,w,c)
    if type(c)~='table' or type(c.seq)~='number' or c.seq~=s.command_seq+1 then return false,'Lệnh trùng hoặc sai thứ tự' end
    if not M.refresh(s,w) then return false,'Thiếu dữ liệu chiến dịch' end
    s.command_seq=c.seq
    if c.op=='submit' then return M.submit(s,w,c.policy,c.targets)
    elseif c.op=='amend' then return M.amend(s,w,c.targets)
    elseif c.op=='withdraw' then return M.withdraw(s)
    elseif c.op=='lobby' then return M.lobby(s,c.rep,c.strong)
    elseif c.op=='pledge' then return M.pledge(s,w,c.rep,c.kind,c.target)
    elseif c.op=='cancel_pledge' then
        for _,p in ipairs(s.pledges) do if p.id==c.id and p.status=='pending' then M.finish_pledge(s,p,'withdrawn');return true end end
        return false,'Chỉ hủy cam kết đang chờ'
    end
    return false,'Lệnh không hợp lệ'
end
-- Enumerate province sets; deterministic and bounded by actual owned provinces.
function M.ai_plan(s,w)
    if s.motion or s.turn<s.next_submit_turn then return nil end
    local keys={};for k,p in pairs(w.provinces) do if p.owned and p.data_valid then keys[#keys+1]=k end end;table.sort(keys)
    local best=nil
    local function consider(policy,targets)
        if not M.valid_targets(s,w,policy,targets,false) then return end
        local utility=0
        for _,key in ipairs(targets) do
            local p=w.provinces[key]
            if policy==1 then utility=utility+(p.control<0 and 25 or -10)
            elseif policy==2 then utility=utility+((p.capital_tier or 5)<=2 and 20 or 5)
            elseif policy==3 then utility=utility+(p.recent_threat and 20 or -15)
            elseif policy==4 then utility=utility+(p.enemy_near and 20 or -15)
            elseif policy==5 then utility=utility+(p.enemy_near and 25 or -5)
            elseif policy==6 then utility=utility+((p.corruption or 0)>=20 and 20 or -5) end
        end
        if utility<=0 or (best and utility<best.utility) then return end
        local fee=5*#targets;local m={id=-1,policy=policy,targets=targets,deadline=s.turn+P.NEGOTIATE_TURNS}
        if s.cp<fee+P.AI_RESERVE then return end
        local tie=string.format('%02d',policy)..table.concat(targets,',')
        if M.vote(s,w,m).passed then
            local candidate={policy=policy,targets=copy(targets),utility=utility,cost=fee,actions={},pledges={},tie=tie}
            if not best or utility>best.utility or (utility==best.utility and (fee<best.cost or (fee==best.cost and tie<best.tie))) then best=candidate end
            return
        end
        local choices={{cost=0,actions={}}};local opts={};local occupied_lobbies=0
        for _,r in pairs(s.seats) do if r.T>0 and r.expiry>s.turn then occupied_lobbies=occupied_lobbies+1 end end
        for _,r in ipairs(D.reps) do local seat=s.seats[r.id]
            if seat.occupied and seat.T==0 and s.turn>=seat.lobby_cd then
                opts[#opts+1]={rep=r.id,strong=false,cost=12};opts[#opts+1]={rep=r.id,strong=true,cost=22}
            end
        end
        if occupied_lobbies<2 then for _,o in ipairs(opts) do choices[#choices+1]={cost=o.cost,actions={o}} end end
        if occupied_lobbies==0 then for i=1,#opts do for j=i+1,#opts do if opts[i].rep~=opts[j].rep then choices[#choices+1]={cost=opts[i].cost+opts[j].cost,actions={opts[i],opts[j]}} end end end end
        for _,c in ipairs(choices) do
            c.tie='';for _,a in ipairs(c.actions) do c.tie=c.tie..a.rep..(a.strong and 'S' or 'L') end
        end
        table.sort(choices,function(a,b) if a.cost~=b.cost then return a.cost<b.cost end return a.tie<b.tie end)
        -- Compute a base ballot once per promise set; lobbying can change only its recipient's score.
        local pledge_options={};local temp=setmetatable({motion=m,pledges=copy(s.pledges)},{__index=s})
        for _,r in ipairs(D.reps) do if s.seats[r.id].occupied then for _,key in ipairs(targets) do for _,kind in ipairs({4,5}) do
            if M.can_pledge(temp,w,r.id,kind,key) then pledge_options[#pledge_options+1]={rep=r.id,kind=kind,target=key} end
        end end end end
        local promise_sets={{}}
        for _,p in ipairs(pledge_options) do promise_sets[#promise_sets+1]={p} end
        for i=1,#pledge_options do for j=i+1,#pledge_options do
            local a,b=pledge_options[i],pledge_options[j]
            local t=setmetatable({motion=m,pledges=copy(s.pledges)},{__index=s})
            t.pledges[#t.pledges+1]={recipient=a.rep,type=a.kind,target=a.target,status='pending',motion=-1}
            if M.can_pledge(t,w,b.rep,b.kind,b.target) then promise_sets[#promise_sets+1]={a,b} end
        end end
        local ballots={}
        local function ballot(i)
            if ballots[i] then return ballots[i] end
            local t=setmetatable({pledges=copy(s.pledges)},{__index=s})
            for _,a in ipairs(promise_sets[i]) do t.pledges[#t.pledges+1]={recipient=a.rep,type=a.kind,target=a.target,status='pending',motion=-1} end
            ballots[i]=M.vote(t,w,m);return ballots[i]
        end
        for _,choice in ipairs(choices) do if s.cp>=fee+choice.cost+P.AI_RESERVE then
            for i,promises in ipairs(promise_sets) do
                local v=ballot(i);local yes_votes=v.yes
                for _,action in ipairs(choice.actions) do
                    for _,member in ipairs(v.members) do if member.id==action.rep and member.occupied and not member.missing and not member.veto then
                        local L=clamp(member.R+(action.strong and 25 or 15),P.L_MIN,P.L_MAX)
                        local newscore=round(member.P+member.I+P.REL_WEIGHT*L+member.C)
                        if member.vote~='yes' and newscore>=P.YES then yes_votes=yes_votes+1 end
                    end end
                end
                if yes_votes>=v.required then
                    local tie=string.format('%02d',policy)..table.concat(targets,',')
                    local candidate={policy=policy,targets=copy(targets),utility=utility,cost=fee+choice.cost,actions=copy(choice.actions),pledges=copy(promises),tie=tie}
                    if not best or utility>best.utility or (utility==best.utility and (candidate.cost<best.cost or (candidate.cost==best.cost and tie<best.tie))) then best=candidate end
                    return -- choices are ordered by cost; remaining choices cannot improve this set
                end
            end
        end end
    end
    local function subsets(start,chosen)
        if #chosen>0 then for policy=1,6 do consider(policy,chosen) end end
        if #chosen==M.limit(s) then return end
        for i=start,#keys do chosen[#chosen+1]=keys[i];subsets(i+1,chosen);table.remove(chosen) end
    end
    subsets(1,{})
    return best
end
