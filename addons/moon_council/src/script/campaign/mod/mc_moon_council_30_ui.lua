-- Presentation only. All authoritative commands use synchronized UITrigger events.
mc_moon_council_ui={}
local U=mc_moon_council_ui
local D=mc_moon_council_data
local M=mc_moon_council_model
local A=mc_moon_council_campaign
local prefix='mc_moon_council_ui_'
local panel,launcher
local widgets={};local handlers={};local visible=false;local page='board'
local selected_rep='F02';local draft={policy=1,targets={}};local province_page=1;local history_page=1;local pledge_target=1
local ui_epoch=0;local start_pending=false;local started=false;local click_registered=false
local PANEL='ui/templates/panel_frame.twui.xml'
local BUTTON='ui/templates/square_medium_text_button.twui.xml'
local function ui_ready() return cm.game_is_running==true and core:is_ui_created() end
local function label(c,x,y,w,h,value)
    local l=find_uicomponent(c,'button_txt')
    if not l then error('Native square_medium_text_button has no button_txt') end
    l:SetDockingPoint(0);l:SetCanResizeWidth(true);l:SetCanResizeHeight(true);l:Resize(math.max(1,w-12),math.max(1,h-4));l:MoveTo(x+6,y+2)
    l:SetInteractive(false);l:SetStateText(value,value);l:SetVisible(true)
    local flame=find_uicomponent(c,'button_flame');if flame then flame:SetVisible(false) end
end
local function loc(key,fallback) local x=common.get_localised_string(key);if x and x~='' then return x end return fallback end
local function province_name(key) return loc('provinces_onscreen_'..key,key) end
local function selected(key) for _,v in ipairs(draft.targets) do if v==key then return true end end return false end
local function text(id,x,y,w,h,value,parent)
    local c=core:get_or_create_component(prefix..id,BUTTON,parent or panel)
    c:SetDockingPoint(0);c:SetCanResizeWidth(true);c:SetCanResizeHeight(true);c:Resize(w,h);c:MoveTo(x,y);c:SetInteractive(false);c:SetState('inactive');c:SetVisible(true);label(c,x,y,w,h,value)
    widgets[#widgets+1]=c;return c
end
local function button(id,x,y,w,h,value,callback,reason,parent)
    local c=core:get_or_create_component(prefix..id,BUTTON,parent or panel)
    c:SetDockingPoint(0);c:SetCanResizeWidth(true);c:SetCanResizeHeight(true);c:Resize(w,h);c:MoveTo(x,y);c:SetInteractive(true);c:SetVisible(true)
    c:SetState(reason and 'inactive' or 'active');label(c,x,y,w,h,value);c:SetTooltipText(reason or value,true)
    widgets[#widgets+1]=c;if not reason then handlers[c:Id()]=callback end
    return c
end
local function close() visible=false;if panel then panel:SetVisible(false) end end
local function preview(s,w)
    return M.vote(s,w,s.motion or {id=-1,policy=draft.policy,targets=draft.targets})
end
local function seat_by_id(s,w,id)
    for _,r in ipairs(preview(s,w).members) do if r.id==id then return r end end
end
local function vote_name(v) return ({yes='THUẬN',no='CHỐNG',abstain='TRẮNG',vacant='TRỐNG'})[v] or v end
local function send(op,a,b,c) A.send(op,a,b,c) end
local function targets_text(targets)
    local names={};for _,key in ipairs(targets) do names[#names+1]=province_name(key) end;return table.concat(names,', ')
end
local function render()
    if not ui_ready() or not panel or not visible then return end
    for _,c in ipairs(widgets) do c:SetVisible(false) end;widgets={};handlers={}
    local s=A.state();local w=A.world
    if not s or not w then close();return end
    local root=core:get_ui_root();local rw,rh=root:Width(),root:Height();local width=math.min(1152,rw-24);local height=math.min(672,rh-24)
    local left=math.floor((rw-width)/2);local top=math.floor((rh-height)/2);local gap=12
    panel:SetCanResizeWidth(true);panel:SetCanResizeHeight(true);panel:Resize(width,height);panel:MoveTo(left,top);panel:SetVisible(true)
    local x=left+24;local y=top+18;local inner=width-48;local small=height<600
    text('title',x,y,inner-130,28,'HỘI ĐỒNG MOON — '..(page=='board' and 'Moonlit Conclave' or ({compose='Soạn chính sách',member='Đại diện và vận động',pledges='Cam kết',history='Lịch sử'})[page]))
    button('close',left+width-110,y,86,28,'Đóng',close)
    if A.blocked then text('blocked',x,y+42,inner,height-100,'Cơ chế đã khóa do thiếu dữ liệu hoặc lỗi binding.\n'..tostring(A.last_error or '')..'\nKhông có giao dịch nào được chấp nhận.');return end
    local turn_reason=not cm:is_factions_turn_by_key(D.faction) and 'Chỉ ra quyết định trong lượt của Moon' or nil
    if page=='board' then
        local votes=preview(s,w);local cardh=small and 72 or 124;local fixedh=small and 82 or 132;local start=y+54
        for i,r in ipairs(D.reps) do
            local col,row,cw,ch,cy
            if i<=5 then col=i-1;cw=(inner-4*gap)/5;ch=fixedh;cy=start else col=(i-6)%3;row=math.floor((i-6)/3);cw=(inner-2*gap)/3;ch=cardh;cy=start+fixedh+16+row*(cardh+12) end
            local v=votes.members[i];local seat=s.seats[r.id]
            local reason=not seat.occupied and (i==1 and 'Chưa trở về / không còn tại Moon' or 'Cần ít nhất 1 thành thuộc core') or nil
            local info=seat.occupied and ('R '..seat.R..'  T '..seat.T..'  | '..vote_name(v.vote)) or reason
            if small and seat.occupied then info=vote_name(v.vote) end
            if i>5 then local total=0;for _,b in pairs(D.regions) do if b.core==r.id then total=total+1 end end;info=(w.cores[r.id] or 0)..'/'..total..' thành  | '..info end
            button('seat_'..r.id,x+col*(cw+gap),cy,cw,ch,r.name..'\n'..info,function() selected_rep=r.id;page='member';render() end,nil)
        end
        local status_y=start+fixedh+16+2*(cardh+12)
        local motion=s.motion
        text('status',x,status_y,inner,small and 44 or 48,'Uy tín '..s.cp..'/100 | '..votes.N..' ghế, cần '..votes.required..' thuận | '..votes.yes..' thuận / '..votes.no..' chống / '..votes.abstain..' trắng\n'..(motion and ('Chốt lượt '..motion.deadline..'; đã nộp '..motion.submission_fee_paid..', vận động '..motion.lobby_paid) or ('Phiên kế tiếp: lượt '..s.next_submit_turn..'; tối đa '..M.limit(s)..' tỉnh')))
        local by=top+height-67;local bw=(inner-3*gap)/4
        button('compose',x,by,bw,40,s.motion and 'Xem / sửa đề xuất' or 'Soạn chính sách',function() if s.motion then draft={policy=s.motion.policy,targets=M.copy(s.motion.targets)} end;page='compose';render() end)
        button('lobby',x+bw+gap,by,bw,40,'Vận động',function() page='member';render() end)
        button('promises',x+2*(bw+gap),by,bw,40,'Cam kết',function() page='pledges';render() end)
        button('history',x+3*(bw+gap),by,bw,40,'Lịch sử',function() page='history';render() end)
    elseif page=='compose' then
        local cy=y+48;local policy=D.policies[draft.policy];local half=(inner-24)/2
        button('prev_policy',x,cy,40,30,'<',function() draft.policy=(draft.policy+4)%6+1;render() end,s.motion and 'Không đổi chính sách trong phiên' or nil)
        button('next_policy',x+half-40,cy,40,30,'>',function() draft.policy=draft.policy%6+1;render() end,s.motion and 'Không đổi chính sách trong phiên' or nil)
        text('policy_name',x+46,cy,half-92,32,policy.name)
        text('policy_info',x,cy+40,half,small and 120 or 155,policy.benefit..'\nĐánh đổi: '..policy.cost..'\nThời hạn '..policy.duration..' lượt.\n'..policy.condition)
        local keys={};for key,p in pairs(w.provinces) do if p.owned then keys[#keys+1]=key end end;table.sort(keys)
        local size=small and 6 or 8;local pages=math.max(1,math.ceil(#keys/size));province_page=math.min(province_page,pages)
        for i=(province_page-1)*size+1,math.min(province_page*size,#keys) do
            local key=keys[i];local yy=cy+((i-1)%size)*34
            button('target_'..i,x+half+24,yy,half,30,(selected(key) and '[X] ' or '[ ] ')..province_name(key),function()
                if selected(key) then for j,v in ipairs(draft.targets) do if v==key then table.remove(draft.targets,j);break end end
                else draft.targets[#draft.targets+1]=key;table.sort(draft.targets) end;render()
            end)
        end
        button('province_prev',x+half+24,cy+size*34+4,60,28,'<',function() province_page=math.max(1,province_page-1);render() end)
        text('province_page',x+half+92,cy+size*34+4,half-150,28,'Tỉnh '..province_page..'/'..pages)
        button('province_next',x+inner-60,cy+size*34+4,60,28,'>',function() province_page=math.min(pages,province_page+1);render() end)
        local fee=5*#draft.targets;local topup=s.motion and math.max(0,fee-s.motion.submission_fee_paid) or fee
        local ok,reason=M.valid_targets(s,w,draft.policy,draft.targets,false)
        if s.motion and s.motion.amend_count>=1 then ok=false;reason='Đã dùng một lần sửa' end
        if not s.motion and s.turn<s.next_submit_turn then ok=false;reason='Chờ lượt '..s.next_submit_turn end
        if s.cp<topup then ok=false;reason='Không đủ Uy tín' end
        text('cost',x,cy+(small and 165 or 212),half,small and 88 or 120,#draft.targets..' tỉnh × 5 = '..fee..' Uy tín\n'..(s.motion and ('Đã nộp '..s.motion.submission_fee_paid..'; trả bù '..topup..'. Giảm phạm vi không hoàn phí.') or ('Sau nộp còn '..(s.cp-fee)..' Uy tín.'))..'\n'..(ok and 'Phạm vi hợp lệ; mở các ghế để xem phiếu.' or reason))
        local fy=top+height-115
        text('selected_targets',x,fy-38,inner,32,targets_text(draft.targets))
        button('confirm',x,fy,half,36,s.motion and ('Sửa — trả bù '..topup) or ('Nộp '..#draft.targets..' tỉnh — '..fee..' Uy tín'),function()
            if s.motion then send('amend',table.concat(draft.targets,',')) else send('submit',tostring(draft.policy),table.concat(draft.targets,',')) end
        end,turn_reason or (not ok and reason or nil))
        if s.motion then button('withdraw',x+half+24,fy,half,36,'Rút đề xuất — không hoàn phí',function() send('withdraw') end,turn_reason) end
    elseif page=='member' then
        local v=seat_by_id(s,w,selected_rep);local seat=s.seats[selected_rep];local half=(inner-24)/2
        text('member_info',x,y+50,half,height-175,v.name..'\n'..(seat.occupied and vote_name(v.vote) or 'Ghế trống')..'\nR '..v.R..'; T '..v.T..' đến trước lượt '..v.expiry..'; L '..v.L..'\nP '..v.P..' + I '..tostring(v.I)..' + 0,4 × L '..v.L..' + C '..v.C..' = S '..v.S..'\n'..(v.veto and ('Bắt buộc chống: '..v.reason..'\n'..province_name(v.veto_target)) or (v.missing and 'Thiếu dữ liệu: bỏ trắng' or 'Không chạm giới hạn bắt buộc chống')))
        local yy=y+50
        for _,entry in ipairs(v.details) do text('detail_'..yy,x+half+24,yy,half,54,province_name(entry.target)..'\n'..(entry.direct and 'Có thẩm quyền' or 'Ngoài thẩm quyền')..'; I = '..tostring(entry.I));yy=yy+58 end
        local lobby_count=0;for _,r in pairs(s.seats) do if r.T>0 and r.expiry>s.turn then lobby_count=lobby_count+1 end end
        local reason=turn_reason or (not seat.occupied and 'Ghế trống') or (seat.lobby_cd>s.turn and 'Chờ đến lượt '..seat.lobby_cd) or (lobby_count>=2 and 'Đã vận động hai người') or nil
        local by=top+height-114
        button('light',x,by,half,36,'Tham vấn: 12 Uy tín → T15 / 5 lượt',function() send('lobby',selected_rep,'light') end,reason or (s.cp<12 and 'Không đủ Uy tín') or nil)
        button('strong',x+half+24,by,half,36,'Vận động: 22 Uy tín → T25 / 5 lượt',function() send('lobby',selected_rep,'strong') end,reason or (s.cp<22 and 'Không đủ Uy tín') or nil)
    elseif page=='pledges' then
        local half=(inner-24)/2;local motion=s.motion
        text('promise_recipient',x,y+48,half,32,'Người nhận: '..(seat_by_id(s,w,selected_rep).name)..' (chọn bằng thẻ ghế)')
        local target=motion and motion.targets[math.min(pledge_target,#motion.targets)]
        if motion then button('pledge_target',x,y+86,half,32,'Tỉnh: '..province_name(target),function() pledge_target=pledge_target%#motion.targets+1;render() end) end
        for kind=1,5 do
            local def=D.pledges[kind];local ok,why=false,'Cần phiên đang thương lượng'
            if motion then ok,why=M.can_pledge(s,w,selected_rep,kind,target) end
            local k=kind
            button('pledge_'..kind,x,y+130+(kind-1)*43,half,38,def.name..' | C'..def.vote..', '..def.duration..' lượt',function() send('pledge',selected_rep,tostring(k),target) end,turn_reason or (not ok and why or nil))
        end
        local line=0
        for i=#s.pledges,1,-1 do local p=s.pledges[i]
            if line<6 then local yy=y+48+line*58
                text('pledge_status_'..line,x+half+24,yy,half,52,D.pledges[p.type].name..' — '..p.recipient..'\n'..p.status..'; hạn '..tostring(p.deadline or 'chờ duyệt')..'; chuỗi '..p.streak)
                if p.status=='pending' then button('cancel_promise_'..p.id,x+inner-60,yy,60,26,'Hủy',function() send('cancel_pledge',tostring(p.id)) end,turn_reason) end
                line=line+1
            end
        end
    elseif page=='history' then
        local entries={}
        for i=#s.motions,1,-1 do local m=s.motions[i];local v=m.resolution_snapshot;entries[#entries+1]=D.policies[m.policy].name..' — '..m.status..'; nộp '..m.submission_fee_paid..', vận động '..m.lobby_paid..'\n'..(v and (v.yes..' thuận / cần '..v.required..' ('..v.N..' ghế)') or (m.reason or ''))..' | '..targets_text(m.targets) end
        for i=#s.events,1,-1 do local e=s.events[i];entries[#entries+1]='Lượt '..e.turn..': '..e.text end
        local n=small and 5 or 7;local maxpage=math.max(1,math.ceil(#entries/n));history_page=math.min(history_page,maxpage)
        for j=(history_page-1)*n+1,math.min(history_page*n,#entries) do text('history_'..j,x,y+48+((j-1)%n)*(small and 58 or 66),inner,small and 54 or 62,entries[j]) end
        button('history_prev',x,top+height-114,80,32,'<',function() history_page=math.max(1,history_page-1);render() end)
        text('history_pagenum',x+90,top+height-114,inner-180,32,'Trang '..history_page..'/'..maxpage)
        button('history_next',x+inner-80,top+height-114,80,32,'>',function() history_page=math.min(maxpage,history_page+1);render() end)
    end
    if page~='board' then button('back',x,top+height-64,200,34,'← Hội đồng',function() page='board';render() end) end
    text('message',page=='board' and x or x+215,top+height-28,inner-(page=='board' and 0 or 215),24,A.message or 'Bản test addon riêng — chưa tích hợp vào Aulorians')
end
function U.refresh() if visible and ui_ready() then local ok,err=pcall(render);if not ok then out('[Moon Council UI] '..tostring(err)) end end end
function U.start()
    if started or not ui_ready() or cm:get_local_faction_name(true)~=D.faction then return end
    local root=core:get_ui_root()
    if root:Width()<=0 or root:Height()<=0 then return end
    launcher=core:get_or_create_component(prefix..'launcher',BUTTON,root)
    launcher:SetDockingPoint(0);launcher:SetCanResizeWidth(true);launcher:SetCanResizeHeight(true);launcher:Resize(175,32);launcher:MoveTo(360,55);launcher:SetState('active');label(launcher,360,55,175,32,'Hội đồng Moon');launcher:SetTooltipText('Mở Hội đồng Moon: chính sách, đại diện và biểu quyết.',true);launcher:SetVisible(true)
    started=true
    if not click_registered then
        click_registered=true
        core:add_listener(prefix..'click','ComponentLClickUp',function(ctx) return ui_ready() and type(ctx.string)=='string' and ctx.string:sub(1,#prefix)==prefix end,function(ctx)
            local ok,err=pcall(function()
                if ctx.string==prefix..'launcher' then
                    visible=not visible;page='board'
                    if visible then
                        if not panel then panel=core:get_or_create_component(prefix..'panel',PANEL,core:get_ui_root());panel:PropagatePriority(1000) end
                        render()
                    else close() end
                elseif visible and handlers[ctx.string] then handlers[ctx.string]() end
            end)
            if not ok then out('[Moon Council UI] '..tostring(err)) end
        end,true)
    end
end
function U.schedule_start()
    if start_pending or started or cm.game_is_running~=true then return end
    start_pending=true;local epoch=ui_epoch
    cm:callback(function()
        if epoch~=ui_epoch then return end
        start_pending=false
        if not ui_ready() then return end
        local ok,err=pcall(U.start);if not ok then out('[Moon Council UI] '..tostring(err)) end
    end,2)
end
core:add_ui_destroyed_callback(function()
    ui_epoch=ui_epoch+1;panel=nil;launcher=nil;widgets={};handlers={};visible=false;started=false;start_pending=false
end)
core:add_ui_created_callback(function() if cm.game_is_running==true then U.schedule_start() end end)
