import {runBExecutionGate} from './phase01-b-execution-gate.mjs';
import assert from 'node:assert/strict';
const H = n => n.toString(16).padStart(40,'0');
const base='research/coordination/source-collection/phase01-B/';
const file={path:base+'sources/test/input.py',sha:H(8),bytes:100,actual_bytes_verified:true,new_file:true};
const saved=[file,{path:base+'collection-state.json',sha:H(9)},{path:base.slice(0,-1)+'.md',sha:H(10)}];
const normal={read:{head:H(1),roadmap_sha:H(2),requirements_sha:H(3),state_sha:H(4),queue_read:true,inventory_read:true},select:{feature:'test input',upstream_commit:H(5),license_verified:true,license_evidence:'MIT at fixed commit',source_url:'fixture'},acquire:{artifacts:[file]},test:{results:[{id:'sha',executed:true,passed:true,evidence:'fixture'}]},save:{commit:H(6),update_ref_confirmed:true,force:false,files:saved},readback:{head:H(6),retrieved_from_main:true,files:saved,body_checks_passed:true}};
const report=[];
async function execute(name, changes={}, verifier, checkpointFailureAt=0){
  const called=[], snapshots=[]; let cp=0;
  const handlers=Object.fromEntries(Object.entries({...normal,...changes}).filter(([,v])=>v!==undefined).map(([k,v])=>[k,async()=>{called.push(k);if(v instanceof Error)throw v;return structuredClone(v)}]));
  const result=await runBExecutionGate({handlers,checkpoint:async s=>{cp++;if(cp===checkpointFailureAt)return {match:false,sha:H(cp)};snapshots.push(s);return {match:true,sha:H(cp)}}});
  verifier(result,called,snapshots);report.push({name,passed:true,called,checkpoint_count:cp,status:result.status,termination_reason:result.termination_reason,last_success:result.last_success});
}
const blocked=(stage,re)=> (r,c)=>{assert.equal(r.status,'blocked');assert.equal(r.stage,stage);assert.match(r.termination_reason,re);assert.ok(!c.includes('save')||['save','readback'].includes(stage));};
await execute('all-six-stages-pass',{},(r,c,s)=>{assert.equal(r.status,'passed');assert.deepEqual(c,['read','select','acquire','test','save','readback']);assert.equal(s.at(-1).status,'passed');for(const stage of c)assert.ok(s.some(x=>x.stage===stage&&x.events.at(-1).status==='started'));});
await execute('search-only-zero-files',{acquire:{artifacts:[]}},blocked('acquire',/search-only/));
await execute('missing-handler',{acquire:undefined},blocked('acquire',/not executed/));
await execute('upstream-error-original',{acquire:new Error('GitHub API error 404: Not Found')},blocked('acquire',/GitHub API error 404: Not Found/));
await execute('unlicensed-source',{select:{...normal.select,license_verified:false}},blocked('select',/rights not verified/));
await execute('already-existing-source',{acquire:{artifacts:[{...file,new_file:false}]}},blocked('acquire',/missing verified new/));
await execute('test-failed',{test:{results:[{id:'verify',executed:true,passed:false,evidence:'fixture failed'}]}},blocked('test',/test: failed/));
await execute('no-main-update',{save:{...normal.save,update_ref_confirmed:false}},blocked('save',/main update not confirmed/));
await execute('readback-mismatch',{readback:{...normal.readback,files:[{...file,sha:H(99)},...saved.slice(1)]}},blocked('readback',/blob mismatch/));
await execute('outside-B-path',{acquire:{artifacts:[{...file,path:'ROADMAP.md'}]}},blocked('acquire',/out of B scope/));
await execute('checkpoint-start-failed',{},(r,c)=>{assert.equal(r.status,'blocked');assert.deepEqual(c,[]);assert.match(r.termination_reason,/checkpoint/);},2);
await execute('terminal-checkpoint-failed',{},(r,c)=>{assert.equal(r.status,'blocked');assert.equal(c.length,6);assert.match(r.termination_reason,/checkpoint/);},14);
console.log(JSON.stringify({type:'local_control_flow_tests_with_mocked_stage_evidence_and_checkpoint',total:report.length,passed:report.length,failed:0,tests:report},null,2));
