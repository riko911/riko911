"use strict";
// Offline demonstration only: fictional test data; no real Gumroad or Airtable API calls.
const assert = require("node:assert/strict");
function normalizeSale(x) {
  if (!x || typeof x !== "object") throw Error("Sale object required");
  const saleId = String(x.sale_id || "").trim();
  if (!saleId) throw Error("Missing sale ID");
  const amountCents = Number(x.price);
  if (!Number.isInteger(amountCents) || amountCents < 0) throw Error("Invalid amount");
  const email = String(x.email || "").trim().toLowerCase();
  if (!email.includes("@")) throw Error("Invalid email");
  const productId = String(x.product_id || "").trim();
  if (!productId) throw Error("Missing product ID");
  return {saleId,email,productId,amountCents,refunded:Boolean(x.refunded),createdAt:String(x.created_at || "")};
}
class MockAirtable {
  constructor() { this.rows = new Map(); this.writes = 0; this.failNext = false; }
  async upsert(sale) {
    if (this.failNext) { this.failNext=false; const e=Error("Simulated HTTP 503");e.status=503;throw e; }
    const old=this.rows.get(sale.saleId);
    if (old && JSON.stringify(old)===JSON.stringify(sale)) return "unchanged";
    this.rows.set(sale.saleId,{...sale});this.writes++;
    return old?"updated":"created";
  }
}
async function sync(raw,db,maxAttempts=3) {
  const sale=normalizeSale(raw);
  for(let attempt=1;attempt<=maxAttempts;attempt++) {
    try{return await db.upsert(sale);}
    catch(e) {
      if (![429,502,503,504].includes(e.status)||attempt===maxAttempts) throw e;
      // Production: add exponential backoff, Retry-After, execution logs, DLQ.
    }
  }
}
async function demo() {
  const db=new MockAirtable();
  const s={sale_id:"DEMO-001",email:"fictional@example.test",product_id:"DEMO-PRODUCT",
     price:2999,refunded:false,created_at:"2026-12-03T09:00:00Z"};
  assert.equal(await sync(s,db),"created");
  assert.equal(await sync(s,db),"unchanged"); // replay must NOT duplicate
  assert.equal(db.rows.size,1);assert.equal(db.writes,1);
  assert.equal(await sync({...s,refunded:true},db),"updated");
  db.failNext=true;
  assert.equal(await sync({...s,refunded:false},db),"updated");
  assert.equal(db.rows.size,1);assert.equal(db.writes,3);
  await assert.rejects(sync({...s,email:"invalid"},db),/Invalid email/);
  await assert.rejects(sync({...s,sale_id:""},db),/Missing sale ID/);
  console.log("PASS: unique sale, replay dedupe, refund update, HTTP 503 retry, input validation");
  console.log("PASS: 1 unique record, 3 meaningful writes; 0 external API requests");
  console.log("DISCLOSURE: Mock adapter only, not live Gumroad/Airtable integration.");
}
if (require.main===module) demo().catch(e=>{console.error(e);process.exitCode=1;});
module.exports={normalizeSale,MockAirtable,sync};