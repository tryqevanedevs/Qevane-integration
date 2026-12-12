import assert from 'node:assert/strict';import {client,tick} from '../.sources/Qevane-node/src/worker.js';
const base='http://127.0.0.1:18787';let ready=false;
for(let i=0;i<60;i++){try{if((await fetch(base+'/v1/blocks/latest',{signal:AbortSignal.timeout(1000)})).ok){ready=true;break}}catch{}await new Promise(r=>setTimeout(r,250))}
assert.ok(ready,'API and fixture did not start');
const result=await fetch(base+'/v1/capsules/42');assert.equal(result.status,200);const j=await result.json();assert.equal(j.verification.integrityValid,true);assert.equal(j.verification.chainAuthenticated,false);
assert.equal((await fetch(base+'/v1/capsules/42',{method:'POST'})).status,401);
const api=client(base,'local-fixture-only');const stored=await api.archive(42);const retrieved=await (await fetch(base+'/v1/objects/'+stored.objectId)).json();assert.deepEqual(retrieved.capsule,stored.capsule);
const checkpoints=[];const s=await tick({api,checkpoint:{next:43},confirmations:12,max:2,persist:async x=>checkpoints.push(x)});assert.equal(s.next,45);assert.equal(checkpoints.length,2);
assert.equal((await fetch(base+'/v1/blocks/10000')).status,502);
console.log('Synthetic RPC → API → SDK → Go Archive → Node worker: integration assertions passed');
