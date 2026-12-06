"""Actual Lua 5.1 execution plus independent GDD vote oracle."""
import json,math
from lupa.lua51 import LuaRuntime
from packlib import *
vm=LuaRuntime(unpack_returned_tuples=True)
check=vm.eval('function(s) local f,e=loadstring(s);assert(f,e) end')
scripts=sorted((ROOT/'src/script/campaign/mod').glob('*.lua'))
for p in scripts:check(p.read_text(encoding='utf-8'))
for suffix in ['00_data','01_effects','10_model']:
    vm.execute((ROOT/'src/script/campaign/mod'/('mc_moon_council_'+suffix+'.lua')).read_text(encoding='utf-8'))
vm.execute((ROOT/'tests/model.lua').read_text(encoding='utf-8'))
n=vm.globals().TEST_COUNT
data=json.loads((ROOT/'build/compiled-data.json').read_text(encoding='utf-8'))
def luatable(x):
    if isinstance(x,dict):return vm.table_from({k:luatable(v) for k,v in x.items()})
    if isinstance(x,list):return vm.table_from([luatable(v) for v in x])
    return x
def rnd(x):return math.floor(x+.5) if x>=0 else -math.floor(-x+.5)
oracle_checks=0
for policy in range(1,7):
    for control in [-30,-5,10]:
        s=vm.globals().mc_moon_council_model.new(1)
        world={'valid':True,'membership_valid':True,'turn':1,'arrived':True,'cores':{'C%02d'%i:1 for i in range(1,7)},'in_war':True,'provinces':{}}
        for key,core,po in [('a','C01',control),('b','C02',10),('c','C04',-5)]:
            world['provinces'][key]={'owned':True,'data_valid':True,'cores':{core:True},'control':po,'capital_tier':2,'corruption':25,'enemy_near':True,'recent_threat':True,'port_besieged':True}
        w=luatable(world);m=vm.globals().mc_moon_council_model;m.refresh(s,w)
        result=m.vote(s,w,luatable({'id':-1,'policy':policy,'targets':['a','b','c']}))
        for i,r in enumerate(data['reps'],1):
            P=rnd(sum(a*b for a,b in zip(r['weights'],data['policies'][policy-1]['vector'])))
            interests=[];veto=False
            for key,p in world['provinces'].items():
                direct=i<=5 or r['id'] in p['cores']
                if policy==1:I=5+10*(p['control']<0)+10*(p['control']<=-25) if direct else -5
                elif policy==2:I=17 if direct else 0
                elif policy==3:I=5 if direct else 0
                elif policy==4:I= -10*(p['control']<0) if direct else 5
                elif policy==5:I=20 if direct else 0
                else:I=15 if direct else 0
                interests.append(I)
                veto|=direct and ((policy==4 and p['control']<=-25 and r['redline']=='civilian') or (policy==3 and r['redline']=='port'))
            I=min(interests,key=lambda v:(-abs(v),v));score=rnd(P+I+.4*r['initial_r'])
            vote='no' if veto or score<=-10 else 'yes' if score>=10 else 'abstain'
            actual=result['members'][i]
            for field,expected in [('P',P),('I',I),('S',score),('vote',vote)]:
                assert actual[field]==expected,(policy,control,r['id'],field,actual[field],expected)
                oracle_checks+=1
report={'lua_runtime':'Lua 5.1','syntax_files':len(scripts),'model_assertions':n,'independent_oracle_checks':oracle_checks,'engine_runtime_tested':False}
fixture=LuaRuntime(unpack_returned_tuples=True)
for suffix in ['00_data','01_effects','10_model']:
    fixture.execute((ROOT/'src/script/campaign/mod'/('mc_moon_council_'+suffix+'.lua')).read_text(encoding='utf-8'))
fixture.execute((ROOT/'tests/campaign.lua').read_text(encoding='utf-8'))
fixture.globals().FIXTURE_LOAD((ROOT/'src/script/campaign/mod/mc_moon_council_20_campaign.lua').read_text(encoding='utf-8'),(ROOT/'src/script/campaign/mod/mc_moon_council_30_ui.lua').read_text(encoding='utf-8'))
report['campaign_ui_fixture_assertions']=fixture.globals().ENGINE_FIXTURE_ASSERTIONS
backend=LuaRuntime(unpack_returned_tuples=True)
for suffix in ['00_data','01_effects','10_model']:
    backend.execute((ROOT/'src/script/campaign/mod'/('mc_moon_council_'+suffix+'.lua')).read_text(encoding='utf-8'))
backend.execute((ROOT/'tests/campaign.lua').read_text(encoding='utf-8'))
backend.globals().FIXTURE_LOAD((ROOT/'src/script/campaign/mod/mc_moon_council_20_campaign.lua').read_text(encoding='utf-8'),'')
report['no_ui_backend_fixture_assertions']=backend.globals().ENGINE_FIXTURE_ASSERTIONS
(ROOT/'build/test-results.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report))
