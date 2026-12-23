/* Diagnostic transaction gate for STEP DRIVE B. No scheduler control. */
const stages = ['read','select','acquire','test','save','readback'];
const basePath = 'research/coordination/source-collection/phase01-B/';
const sha = s => typeof s === 'string' && /^[a-f0-9]{40}$/.test(s);
const requireThat = (ok, message) => { if (!ok) throw new Error(message); };
const errorText = e => e instanceof Error ? e.message : typeof e === 'string' ? e : JSON.stringify(e);
const artifacts = v => Array.isArray(v) ? v : [];
const fileMap = list => new Map(artifacts(list).map(a => [a.path,a.sha]));
const validPath = p => typeof p === 'string' && p.startsWith(basePath) && !p.includes('..') && /^(assets|sources|fixtures|rules|evidence)\//.test(p.slice(basePath.length));

/** Every handler must return verified evidence, not a narrative or an intention. */
function validate(stage, v, data) {
  requireThat(v && typeof v === 'object', `${stage}: missing actual result`);
  if (stage === 'read') {
    for (const key of ['head','roadmap_sha','requirements_sha','state_sha']) requireThat(sha(v[key]), `read: missing ${key}`);
    requireThat(v.queue_read === true && v.inventory_read === true, 'read: B state not read');
  } else if (stage === 'select') {
    requireThat(typeof v.feature === 'string' && v.feature.length && sha(v.upstream_commit), 'select: missing fixed upstream version or feature');
    requireThat(v.license_verified === true && v.license_evidence && v.source_url, 'select: redistribution rights not verified');
  } else if (stage === 'acquire') {
    const list = artifacts(v.artifacts);
    requireThat(list.length > 0, 'acquire: search-only / zero acquired files');
    requireThat(new Set(list.map(a=>a.path)).size === list.length, 'acquire: duplicate destination');
    for (const a of list) {
      requireThat(validPath(a.path), `acquire: path out of B scope: ${a.path}`);
      requireThat(sha(a.sha) && Number.isInteger(a.bytes) && a.bytes > 0 && a.actual_bytes_verified === true && a.new_file === true, `acquire: missing verified new bytes/SHA: ${a.path}`);
    }
  } else if (stage === 'test') {
    requireThat(Array.isArray(v.results) && v.results.length > 0, 'test: no tests executed');
    requireThat(v.results.every(t => t.executed === true && typeof t.id === 'string' && t.evidence && typeof t.passed === 'boolean'), 'test: unexecuted or unproven test');
    requireThat(v.results.some(t=>t.passed) && !v.results.some(t=>!t.passed), 'test: failed; preserve failure evidence, never claim PASS');
  } else if (stage === 'save') {
    requireThat(sha(v.commit) && v.update_ref_confirmed === true && v.force === false, 'save: main update not confirmed');
    const m = fileMap(v.files);
    for (const a of data.acquire.artifacts) requireThat(m.get(a.path) === a.sha, `save: missing acquired file or incorrect blob ${a.path}`);
    requireThat(Array.isArray(v.files) && v.files.every(a=>sha(a.sha) && (validPath(a.path) || a.path===basePath+'collection-state.json' || a.path===basePath.slice(0,-1)+'.md')), 'save: unexpected changed path');
    requireThat(m.has(basePath+'collection-state.json') && m.has(basePath.slice(0,-1)+'.md'), 'save: inventory/ledger absent');
  } else if (stage === 'readback') {
    requireThat(sha(v.head) && v.retrieved_from_main === true, 'readback: main not retrieved');
    const m = fileMap(v.files);
    for (const a of data.save.files) requireThat(m.get(a.path) === a.sha, `readback: blob mismatch ${a.path}`);
    requireThat(v.body_checks_passed === true, 'readback: body checks absent or failed');
  }
}

/**
 * A single awaited call drives all mandatory stages. A stage result is not a pass
 * until validated and durably checkpointed. `checkpoint` must persist and verify
 * its input via GitHub; it must return {match:true, sha:<blob>}. The gate cannot
 * prevent a platform-level cancellation or force the model to call this runner.
 */
export async function runBExecutionGate({handlers, checkpoint, clock=()=>new Date().toISOString()}) {
  const state={schema:1,status:'running',started_at:clock(),stage_order:[...stages],events:[],results:{},last_success:null,stage:null,termination_reason:null};
  let durable;
  const save = async () => {
    const snap = JSON.parse(JSON.stringify(state));
    const receipt = await checkpoint(snap);
    requireThat(receipt?.match===true && sha(receipt.sha), 'checkpoint: save/readback not verified');
    durable=receipt.sha;
  };
  try {
    requireThat(typeof checkpoint === 'function','checkpoint missing');
    await save();
    for (const stage of stages) {
      state.stage=stage;
      const event={stage,status:'started',at:clock()}; state.events.push(event);
      await save(); // do not invoke next stage until its start is persisted
      requireThat(typeof handlers?.[stage]==='function', `${stage}: handler not executed`);
      const data=await handlers[stage](state.results);
      validate(stage,data,state.results);
      state.results[stage]=data; event.status='passed'; event.completed_at=clock();
      state.last_success=stage;
      await save();
    }
    state.status='passed'; state.termination_reason='All six required stages executed, verified and read back'; state.ended_at=clock();
    await save();
  } catch (error) {
    const prior=state.events.at(-1);
    if (prior?.status==='started') {prior.status='failed';prior.error=errorText(error);prior.completed_at=clock();}
    state.status='blocked'; state.termination_reason=errorText(error);state.ended_at=clock();
    state.unexecuted=stages.filter(s=>!Object.hasOwn(state.results,s));
    try { await save(); } catch (e) { state.checkpoint_error=errorText(e); }
  }
  return {...state,last_verified_checkpoint:durable??null};
}
