local M=mc_moon_council_model
local D=mc_moon_council_data
local tests=0
local function eq(a,b,msg) tests=tests+1;assert(a==b,(msg or '')..' expected '..tostring(b)..', got '..tostring(a)) end
local function yes(a,msg) eq(not not a,true,msg) end
local function no(a,msg) eq(not not a,false,msg) end
local function fixture(n)
    local s=M.new(1)
    local w={valid=true,membership_valid=true,turn=1,arrived=true,cores={},in_war=true,provinces={}}
    for i=1,6 do w.cores['C0'..i]=1 end
    for _,key in ipairs({'a','b','c','d'}) do
        w.provinces[key]={key=key,owned=true,data_valid=true,cores={C01=key=='a',C02=key=='b',C04=key=='c'},control=key=='a' and -30 or key=='b' and 10 or -5,capital_tier=2,farm=true,faith=true,port=true,military=true,military2=true,corruption=25,enemy_near=false,recent_threat=false,port_besieged=false,defending=false,farm_buildable=true,damaged={{slot='damaged',key='farm'}},buildings={damaged={key='farm',health=50}},constructing={}}
    end
    M.refresh(s,w)
    if n and n<11 then
        w.arrived=false
        for i=1,6 do w.cores['C0'..i]=(i<=n-4) and 1 or 0 end
        M.refresh(s,w)
    end
    return s,w
end
eq(M.round(9.5),10);eq(M.round(-9.5),-10)
for n=4,11 do local s,w=fixture(n);eq(M.members(s),n);eq(M.limit(s),n<8 and 1 or n<11 and 2 or 3) end
do local s,w=fixture(11)
    local v=M.vote(s,w,{id=-1,policy=1,targets={'a','b','c'}})
    eq(v.yes,7,'GDD three-province example');eq(v.required,6);eq(v.N,11)
    local s5,w5=fixture(5);local v5=M.vote(s5,w5,{id=-1,policy=1,targets={'a'}});eq(v5.yes,5);eq(v5.required,3)
    local s8,w8=fixture(8);local v8=M.vote(s8,w8,{id=-1,policy=1,targets={'a','b'}});eq(v8.yes,6);eq(v8.required,5)
end
for n=1,3 do local s,w=fixture(11);local t={} for i=1,n do t[i]=({'a','b','c'})[i] end
    yes(M.submit(s,w,1,t));eq(s.cp,40-5*n);local fee=s.motion.submission_fee_paid
    for turn=2,3 do w.turn=turn;yes(M.tick(s,w)) end
    eq(s.cp,44-5*n);eq(s.motion,nil);eq(s.motions[1].submission_fee_paid,fee);eq(#s.policies,1)
    local cp=s.cp;M.tick(s,w);eq(s.cp,cp);eq(#s.policies,1,'reload must not resolve twice')
end
do local s,w=fixture(11)
    yes(M.submit(s,w,1,{'a'}));yes(M.amend(s,w,{'a','b','c'}));eq(s.cp,25);eq(s.motion.submission_fee_paid,15);no(M.amend(s,w,{'a'}))
end
do local s,w=fixture(11);yes(M.submit(s,w,1,{'a','b','c'}));yes(M.amend(s,w,{'a'}));eq(s.cp,25);eq(s.motion.submission_fee_paid,15) end
do local s,w=fixture(11);yes(M.submit(s,w,1,{'a'}));s.cp=1;no(M.amend(s,w,{'a','b','c'}));eq(s.cp,1);eq(s.motion.amend_count,0);eq(#s.motion.targets,1) end
do local s,w=fixture(11);no(M.submit(s,w,1,{'a','a'}));eq(s.cp,40);no(M.submit(s,w,1,{}));eq(s.next_submit_turn,1) end
do local s,w=fixture(11);yes(M.command(s,w,{seq=1,op='submit',policy=1,targets={'a'}}));local cp=s.cp
    no(M.command(s,w,{seq=1,op='submit',policy=1,targets={'a'}}));eq(s.cp,cp);eq(s.command_seq,1)
    no(M.command(s,w,{seq=5,op='withdraw'}));yes(M.command(s,w,{seq=2,op='withdraw'}));eq(s.cp,cp);eq(s.next_submit_turn,7)
end
do local s,w=fixture(11);s.cp=100;yes(M.lobby(s,'F02',true));yes(M.lobby(s,'C01',false));eq(s.seats.F02.T,25);eq(s.cp,66)
    no(M.lobby(s,'F03',false));no(M.lobby(s,'F02',true));w.cores.C01=0;M.refresh(s,w);no(M.lobby(s,'F03',false),'vacant lobby still occupies capacity')
    w.turn=6;M.refresh(s,w);eq(s.seats.F02.T,0);no(M.lobby(s,'F02',false));w.turn=9;M.refresh(s,w);yes(M.lobby(s,'F02',false))
end
do local s,w=fixture(11);s.seats.F01.R=45;s.seats.F01.T=25;s.seats.F01.expiry=5
    local v=M.vote(s,w,{id=-1,policy=4,targets={'a'}});eq(v.members[1].L,50);eq(v.members[1].vote,'no');yes(v.members[1].veto,'hard redline cannot be bought')
    w.provinces.a.control=10;w.provinces.b.control=10
    local v2=M.vote(s,w,{id=-1,policy=1,targets={'a','b'}});eq(v2.members[6].I,-5,'abs tie picks lower interest')
    w.provinces.a.data_valid=false;local v3=M.vote(s,w,{id=-1,policy=1,targets={'a'}});eq(v3.members[2].vote,'abstain');eq(v3.N,11)
end
do local s,w=fixture(11);yes(M.submit(s,w,1,{'a','b','c'}));w.arrived=false;w.turn=3;M.tick(s,w);eq(s.motions[1].status,'cancelled');eq(s.cp,27);eq(#s.policies,0) end
do local s,w=fixture(11);yes(M.submit(s,w,1,{'a'}));w.provinces.a.owned=false;w.turn=3;M.tick(s,w);eq(s.motions[1].status,'cancelled');eq(s.cp,37) end
do local s,w=fixture(11);yes(M.submit(s,w,1,{'a'}));w.turn=3;M.tick(s,w);local ends=s.policies[1].ends;eq(ends,11)
    w.turn=9;M.tick(s,w);yes(M.submit(s,w,1,{'a'}),'planned renewal allowed two turns early');w.turn=11;M.tick(s,w);eq(#s.policies,1);eq(s.policies[1].starts,11);eq(s.policies[1].ends,19)
end
do local s,w=fixture(11);s.cp=98;eq(M.reward(s,5),2);s.cp=50;eq(M.reward(s,10),8);eq(M.reward(s,5),0);w.turn=7;M.refresh(s,w);eq(M.reward(s,5),5) end
do local s,w=fixture(11);yes(M.defence(s,w,'battle1','a'));eq(s.cp,45);eq(s.seats.F02.R,14);eq(s.seats.C02.R,0);no(M.defence(s,w,'battle1','a'));eq(s.cp,45) end
do local s,w=fixture(11);yes(M.submit(s,w,2,{'a'}));yes(M.pledge(s,w,'F02',1,'a'));no(M.pledge(s,w,'F02',3,'a'));yes(M.pledge(s,w,'F03',3,'a'));no(M.pledge(s,w,'F04',2,'a'));eq(s.cp,35)
    w.turn=3;M.tick(s,w);eq(s.pledges[1].status,'active');w.provinces.a.defending=true
    for turn=4,6 do w.turn=turn;M.tick(s,w) end
    eq(s.pledges[1].status,'completed');eq(s.seats.F02.R,15);eq(s.cp,48);eq(s.pledge_cd['F02:1'],18)
end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',1,'a');w.turn=3;M.tick(s,w)
    for turn=4,9 do w.turn=turn;w.provinces.a.defending=turn>=7;M.tick(s,w) end
    eq(s.pledges[1].status,'completed','success evaluated before deadline failure')
end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',1,'a');w.turn=3;M.tick(s,w);w.turn=9;M.tick(s,w);eq(s.pledges[1].status,'failed');eq(s.seats.F02.R,0);eq(s.seats.F03.R,-2) end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'C01',1,'a');w.turn=3;M.tick(s,w);local cp=s.cp;w.cores.C01=0;w.turn=4;M.tick(s,w);eq(s.pledges[1].status,'external');eq(s.seats.C01.R,-3);eq(s.cp,cp+2) end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',3,'a');w.turn=3;M.tick(s,w);w.provinces.a.buildings.damaged.health=100
    w.turn=4;M.tick(s,w);eq(s.pledges[1].status,'active');w.turn=5;M.tick(s,w);eq(s.pledges[1].status,'completed')
end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',3,'a');w.turn=3;M.tick(s,w);w.provinces.a.buildings.damaged=nil;w.turn=4;M.tick(s,w);eq(s.pledges[1].status,'external') end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',3,'a');w.turn=3;M.tick(s,w);w.provinces.a.buildings.damaged=nil;w.provinces.a.self_changes={damaged=3};w.turn=4;M.tick(s,w);eq(s.pledges[1].status,'failed','self-demolition must not escape failure as external cancellation') end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',1,'a');M.withdraw(s);eq(s.seats.F02.R,10);eq(s.pledge_cd['F02:1'],13);eq(s.cp,35) end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F02',3,'a');w.provinces.a.buildings.damaged.health=100;w.turn=3;M.tick(s,w);eq(s.pledges[1].status,'cancelled','already repaired before approval gives no free vote or completion reward');eq(s.seats.F02.R,10) end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F04',2,'a');s.build_sequence=4;w.turn=3;M.tick(s,w)
    s.build_events={{province='a',farm=true,tier=2,slot='farm',started=3,start_seq=4,turn=4}};w.turn=4;M.tick(s,w);eq(s.pledges[1].status,'active','construction started before approval not counted')
    s.build_events[2]={province='a',farm=true,tier=2,slot='farm',started=4,start_seq=5,turn=5};w.turn=5;M.tick(s,w);eq(s.pledges[1].status,'completed')
end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});yes(M.pledge(s,w,'F02',4,'a'));w.provinces.a.enemy_near=true;local v=M.vote(s,w,s.motion);yes(v.members[2].veto);yes(v.members[3].veto);no(v.members[7].veto,'regional redline applies only within jurisdiction') end
do local s,w=fixture(11);M.submit(s,w,1,{'a'});no(M.pledge(s,w,'F05',5,'a'),'tax relief cannot stack with relief policy') end
do local s,w=fixture(11);M.submit(s,w,2,{'a'});M.pledge(s,w,'F05',5,'a');w.turn=3;M.tick(s,w);yes(M.tax_pledge(s,'a'));no(M.valid_targets(s,w,1,{'a'},false));w.turn=9;M.tick(s,w);eq(s.pledges[1].status,'completed');eq(s.seats.F05.R,0) end
do local s,w=fixture(11);s.cp=100;local plan=M.ai_plan(s,w);yes(plan~=nil);yes(plan.cost+10<=s.cp);yes(M.submit(s,w,plan.policy,plan.targets));for _,a in ipairs(plan.actions) do M.lobby(s,a.rep,a.strong) end;for _,p in ipairs(plan.pledges) do M.pledge(s,w,p.rep,p.kind,p.target) end;yes(M.vote(s,w,s.motion).passed);yes(s.cp>=10) end
TEST_COUNT=tests
