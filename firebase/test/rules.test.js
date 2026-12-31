import { readFileSync } from 'node:fs';
import { after, before, beforeEach, describe, test } from 'node:test';
import { assertFails, assertSucceeds, initializeTestEnvironment } from '@firebase/rules-unit-testing';
import {
  collection, collectionGroup, deleteDoc, doc, getDoc, getDocs, increment, limit, orderBy, query,
  serverTimestamp, setDoc, setLogLevel, Timestamp, updateDoc, where, writeBatch,
} from 'firebase/firestore';

setLogLevel('silent');

const [host, port] = (process.env.FIRESTORE_EMULATOR_HOST ?? '127.0.0.1:8471').split(':');
let env;

const codes = { ann: 'AAAAAAA2', bob: 'BBBBBBB2', cat: 'CCCCCCC2', dan: 'DDDDDDD2' };
const G = 'g'.repeat(20);
const GC = 'GGGGGGG2';
const now = serverTimestamp;
const mid = (n) => `m${n}`.padEnd(20, 'x');
const pair = (a, b) => (a < b ? `${a}_${b}` : `${b}_${a}`);
const today = (shift) => new Date(Date.now() + shift * 864e5).toISOString().slice(0, 10);
const wait = (ms) => new Promise((r) => setTimeout(r, ms));

const as = (uid, provider = 'google.com') =>
  env.authenticatedContext(uid, { firebase: { sign_in_provider: provider } }).firestore();
const nobody = () => env.unauthenticatedContext().firestore();
const god = (work) => env.withSecurityRulesDisabled((c) => work(c.firestore()));

function joinBatch(uid, { db = as(uid), code = codes[uid], name = uid, priv = {}, user = {}, card = {} } = {}) {
  const b = writeBatch(db);
  b.set(doc(db, 'private', uid), { code, groups: [], age13: true, rules: 1, made: now(), ...priv });
  b.set(doc(db, 'users', uid), { name, color: 1, updated: now(), ...user });
  b.set(doc(db, 'codes', code), { uid, name, color: 1, ...card });
  return b.commit();
}

function ask(from, to, extra = {}, id = pair(from, to), db = as(from)) {
  return setDoc(doc(db, 'links', id), {
    users: [from, to].sort(), by: from, state: 'asked', code: codes[to], fromName: from, fromColor: 1, made: now(),
    n0: 0, n1: 0, ...extra,
  });
}

const accept = (who, other, extra = {}) =>
  updateDoc(doc(as(who), 'links', pair(who, other)), { state: 'on', since: now(), ...extra });

async function friends(a, b) {
  await ask(a, b);
  await accept(b, a);
}

function say(from, to, n, { text = 'hi', kind = 'text', msg = {}, link = {}, mark = mid(n), skipLink = false } = {}) {
  const db = as(from);
  const id = pair(from, to);
  const i = id.startsWith(`${from}_`) ? 0 : 1;
  const b = writeBatch(db);
  b.set(doc(db, 'links', id, 'messages', mid(n)), { from, text, kind, at: now(), ...msg });
  if (!skipLink) b.update(doc(db, 'links', id), { [`n${i}`]: increment(1), [`t${i}`]: now(), [`m${i}`]: mark, ...link });
  return b.commit();
}

function open(uid, { gid = G, code = GC, group = {}, member = {} } = {}) {
  const db = as(uid);
  const b = writeBatch(db);
  b.update(doc(db, 'private', uid), { groups: [gid] });
  b.set(doc(db, 'groups', gid), {
    owner: uid, state: 'on', name: 'Crew', code, count: 1, n: 0, made: now(), challenge: null, ...group,
  });
  b.set(doc(db, 'gcodes', code), { gid, name: 'Crew' });
  b.set(doc(db, 'groups', gid, 'members', uid), { name: uid, color: 1, code, joined: now(), updated: now(), ...member });
  return b.commit();
}

function enter(uid, { gid = G, code = GC, by = 1, groups = [gid], as: who = uid, member = {} } = {}) {
  const db = as(uid);
  const b = writeBatch(db);
  b.update(doc(db, 'private', uid), { groups });
  b.set(doc(db, 'groups', gid, 'members', who), { name: uid, color: 1, code, joined: now(), updated: now(), ...member });
  if (by) b.update(doc(db, 'groups', gid), { count: increment(by) });
  return b.commit();
}

function shout(uid, n, { msg = {}, member = {}, group = {}, skipMember = false, skipGroup = false } = {}) {
  const db = as(uid);
  const b = writeBatch(db);
  b.set(doc(db, 'groups', G, 'messages', mid(n)), { from: uid, text: 'go', kind: 'text', at: now(), ...msg });
  if (!skipMember) b.update(doc(db, 'groups', G, 'members', uid), { mid: mid(n), mt: now(), ...member });
  if (!skipGroup) b.update(doc(db, 'groups', G), { n: increment(1), t: now(), ...group });
  return b.commit();
}

function leave(uid, { who = uid, by = -1, gone = who, group = {}, extra } = {}) {
  const db = as(uid);
  const b = writeBatch(db);
  b.delete(doc(db, 'groups', G, 'members', who));
  if (by) b.update(doc(db, 'groups', G), { count: increment(by), gone, ...group });
  extra?.(b, db);
  return b.commit();
}

function block(uid, who, { end = false, drop = false, data = {} } = {}) {
  const db = as(uid);
  const b = writeBatch(db);
  if (end) b.update(doc(db, 'links', pair(uid, who)), { state: 'off' });
  if (drop) b.delete(doc(db, 'links', pair(uid, who)));
  b.set(doc(db, 'blocks', `${uid}_${who}`), { by: uid, who, name: who, at: now(), ...data });
  return b.commit();
}

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-stridelift',
    firestore: { host, port: Number(port), rules: readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8') },
  });
});

after(() => env.cleanup());

beforeEach(async () => {
  await env.clearFirestore();
  for (const uid of ['ann', 'bob', 'cat']) await joinBatch(uid);
});

describe('joining', () => {
  test('a new person can join', () => assertSucceeds(joinBatch('dan')));
  test('signed out or signed in another way is refused', async () => {
    await assertFails(getDoc(doc(nobody(), 'codes', codes.ann)));
    await assertFails(joinBatch('dan', { db: as('dan', 'password') }));
    await assertFails(joinBatch('dan', { db: as('dan', 'anonymous') }));
  });
  test('age and rules have to be accepted', async () => {
    await assertFails(joinBatch('dan', { priv: { age13: false } }));
    await assertFails(joinBatch('dan', { priv: { rules: 0 } }));
  });
  test('the profile needs the private part and the code', async () => {
    const db = as('dan');
    await assertFails(setDoc(doc(db, 'users', 'dan'), { name: 'dan', color: 1, updated: now() }));
    await assertFails(setDoc(doc(db, 'codes', codes.dan), { uid: 'dan', name: 'dan', color: 1 }));
    await assertFails(setDoc(doc(db, 'private', 'dan'), { code: codes.dan, groups: [], age13: true, rules: 1, made: now() }));
  });
  test('nobody can take the code of someone else', () => assertFails(joinBatch('dan', { code: codes.ann })));
  test('nobody can join as someone else', () => assertFails(joinBatch('dan', { db: as('ann') })));
  test('names and colours are checked', async () => {
    for (const name of ['', ' dan', 'x'.repeat(25), 'a\nb', 'a\u0007b']) await assertFails(joinBatch('dan', { name }));
    await assertFails(joinBatch('dan', { user: { color: 9 } }));
    await assertFails(joinBatch('dan', { card: { name: 'Someone Else' } }));
  });
  test('codes that are easy to misread are refused', () => assertFails(joinBatch('dan', { code: 'AAAAAAO0' })));
  test('unknown fields such as weight or email are refused', async () => {
    await assertFails(joinBatch('dan', { user: { weight: 80 } }));
    await assertFails(joinBatch('dan', { user: { email: 'dan@example.com' } }));
    await assertFails(joinBatch('dan', { priv: { admin: true } }));
  });
});

describe('profiles', () => {
  const stats = { name: 'ann', color: 1, week: '2026-W52', workouts: 3, minutes: 120, km: 12.4, streak: 9, medals: 4, updated: now() };
  test('the owner writes and reads stats', async () => {
    await assertSucceeds(setDoc(doc(as('ann'), 'users', 'ann'), stats));
    await assertSucceeds(getDoc(doc(as('ann'), 'users', 'ann')));
  });
  test('strangers cannot read or write them', async () => {
    await assertFails(getDoc(doc(as('bob'), 'users', 'ann')));
    await assertFails(setDoc(doc(as('bob'), 'users', 'ann'), stats));
    await assertFails(deleteDoc(doc(as('bob'), 'users', 'ann')));
  });
  test('a friend can read only after accepting', async () => {
    await ask('ann', 'bob');
    await assertFails(getDoc(doc(as('ann'), 'users', 'bob')));
    await assertFails(getDoc(doc(as('bob'), 'users', 'ann')));
    await accept('bob', 'ann');
    await assertSucceeds(getDoc(doc(as('ann'), 'users', 'bob')));
    await assertSucceeds(getDoc(doc(as('bob'), 'users', 'ann')));
    await assertFails(getDoc(doc(as('cat'), 'users', 'ann')));
    await assertFails(updateDoc(doc(as('ann'), 'users', 'bob'), { workouts: 0, updated: now() }));
  });
  test('ending the friendship ends access', async () => {
    await friends('ann', 'bob');
    await updateDoc(doc(as('bob'), 'links', 'ann_bob'), { state: 'off' });
    await assertFails(getDoc(doc(as('ann'), 'users', 'bob')));
  });
  test('impossible numbers and own timestamps are refused', async () => {
    for (const bad of [{ workouts: -1 }, { workouts: 1e6 }, { workouts: 'many' }, { workouts: 1.5 }, { km: NaN }, { km: Infinity },
      { minutes: 99999 }, { streak: -2 }, { week: 'now' }, { updated: Timestamp.fromMillis(0) }]) {
      await assertFails(setDoc(doc(as('ann'), 'users', 'ann'), { ...stats, ...bad }));
    }
  });
  test('users, codes, private data and everything else cannot be listed', async () => {
    const db = as('ann');
    for (const c of ['users', 'codes', 'private', 'links', 'blocks', 'groups', 'gcodes', 'reports', 'other']) {
      await assertFails(getDocs(query(collection(db, c), limit(1))));
    }
    await assertFails(getDocs(query(collectionGroup(db, 'members'), limit(1))));
    await assertFails(getDocs(query(collectionGroup(db, 'messages'), limit(1))));
    await assertFails(getDocs(query(collectionGroup(db, 'messages'), where('from', '==', 'ann'), limit(1))));
    await assertFails(getDoc(doc(db, 'private', 'bob')));
    await assertFails(setDoc(doc(db, 'other', 'x'), { a: 1 }));
  });
});

describe('codes', () => {
  test('a code opens one name, to signed-in people only', async () => {
    await assertSucceeds(getDoc(doc(as('ann'), 'codes', codes.bob)));
    await assertFails(getDoc(doc(nobody(), 'codes', codes.bob)));
  });
  test('a code cannot be pointed at someone else or removed by others', async () => {
    await assertFails(updateDoc(doc(as('ann'), 'codes', codes.ann), { uid: 'bob' }));
    await assertFails(updateDoc(doc(as('ann'), 'codes', codes.bob), { uid: 'ann' }));
    await assertFails(deleteDoc(doc(as('ann'), 'codes', codes.bob)));
  });
  const swap = (keep) => {
    const db = as('ann');
    const b = writeBatch(db);
    b.update(doc(db, 'private', 'ann'), { code: 'ZZZZZZZ2' });
    b.set(doc(db, 'codes', 'ZZZZZZZ2'), { uid: 'ann', name: 'ann', color: 1 });
    if (!keep) b.delete(doc(db, 'codes', codes.ann));
    return b.commit();
  };
  test('a code can be replaced', () => assertSucceeds(swap(false)));
  test('nobody can collect codes', async () => {
    await assertFails(swap(true));
    await assertFails(setDoc(doc(as('ann'), 'codes', 'ZZZZZZZ2'), { uid: 'ann', name: 'ann', color: 1 }));
  });
});

describe('friend requests', () => {
  test('ask, see, accept', async () => {
    await assertSucceeds(ask('ann', 'bob'));
    const mine = (uid) => getDocs(query(collection(as(uid), 'links'), where('users', 'array-contains', uid), limit(100)));
    await assertSucceeds(mine('bob'));
    await assertSucceeds(accept('bob', 'ann'));
  });
  test('works in both directions of the alphabet', async () => {
    await assertSucceeds(ask('cat', 'ann'));
    await assertSucceeds(accept('ann', 'cat'));
  });
  test('the right code is needed', async () => {
    await assertFails(ask('ann', 'bob', { code: codes.cat }));
    await assertFails(ask('ann', 'bob', { code: 'QQQQQQQ2' }));
  });
  test('nobody can ask in the name of someone else', async () => {
    await assertFails(ask('ann', 'bob', { by: 'bob' }));
    await assertFails(ask('ann', 'bob', { fromName: 'cat' }));
    await assertFails(ask('bob', 'cat', { by: 'ann' }, 'bob_cat', as('ann')));
    await assertFails(ask('ann', 'bob', {}, 'bob_ann'));
    await assertFails(ask('ann', 'bob', { users: ['ann', 'cat'] }));
  });
  test('a request cannot start as accepted or be accepted by the sender', async () => {
    await assertFails(ask('ann', 'bob', { state: 'on' }));
    await ask('ann', 'bob');
    await assertFails(accept('ann', 'bob'));
    await assertFails(accept('cat', 'bob'));
    await assertFails(updateDoc(doc(as('cat'), 'links', 'ann_bob'), { state: 'on', since: now() }));
  });
  test('accepting changes nothing else', async () => {
    await ask('ann', 'bob');
    await assertFails(accept('bob', 'ann', { n0: 9 }));
    await assertFails(accept('bob', 'ann', { users: ['ann', 'cat'] }));
    await assertFails(accept('bob', 'ann', { by: 'bob' }));
  });
  test('outsiders cannot read, list or delete a link', async () => {
    await friends('ann', 'bob');
    await assertFails(getDoc(doc(as('cat'), 'links', 'ann_bob')));
    await assertFails(getDocs(query(collection(as('cat'), 'links'), where('users', 'array-contains', 'ann'), limit(100))));
    await assertFails(getDocs(query(collection(as('ann'), 'links'), where('users', 'array-contains', 'ann'))));
    await assertFails(deleteDoc(doc(as('cat'), 'links', 'ann_bob')));
  });
  test('decline or take back, and end before deleting', async () => {
    await ask('ann', 'bob');
    await assertSucceeds(deleteDoc(doc(as('bob'), 'links', 'ann_bob')));
    await friends('ann', 'bob');
    await assertFails(deleteDoc(doc(as('ann'), 'links', 'ann_bob')));
    await assertSucceeds(updateDoc(doc(as('ann'), 'links', 'ann_bob'), { state: 'off' }));
    await assertFails(updateDoc(doc(as('ann'), 'links', 'ann_bob'), { state: 'on' }));
    await assertFails(accept('ann', 'bob'));
    await assertSucceeds(deleteDoc(doc(as('bob'), 'links', 'ann_bob')));
  });
});

describe('direct chat', () => {
  const box = (uid, id = 'ann_bob') => collection(as(uid), 'links', id, 'messages');
  beforeEach(() => friends('ann', 'bob'));

  test('friends write and read', async () => {
    await assertSucceeds(say('ann', 'bob', 1));
    await assertSucceeds(say('bob', 'ann', 2, { kind: 'cheer', text: 'x'.repeat(500) }));
    await assertSucceeds(getDocs(query(box('bob'), orderBy('at', 'desc'), limit(30))));
    await assertSucceeds(getDocs(query(box('bob'), where('at', '>=', Timestamp.fromMillis(0)), orderBy('at'), limit(50))));
    await assertSucceeds(getDocs(query(box('ann'), where('from', '==', 'ann'), limit(50))));
  });
  test('outsiders see and write nothing', async () => {
    await say('ann', 'bob', 1);
    await assertFails(getDocs(query(box('cat'), limit(5))));
    await assertFails(getDoc(doc(as('cat'), 'links', 'ann_bob', 'messages', mid(1))));
    await assertFails(setDoc(doc(as('cat'), 'links', 'ann_bob', 'messages', mid(2)), { from: 'cat', text: 'x', kind: 'text', at: now() }));
    await assertFails(getDocs(query(box('ann'), limit(500))));
  });
  test('the sender and the time cannot be faked', async () => {
    await assertFails(say('ann', 'bob', 1, { msg: { from: 'bob' } }));
    await assertFails(say('ann', 'bob', 1, { msg: { at: Timestamp.fromMillis(1) } }));
    await assertFails(say('ann', 'bob', 1, { msg: { at: Timestamp.fromMillis(Date.now() + 9e6) } }));
    await assertFails(say('ann', 'bob', 1, { link: { t0: Timestamp.fromMillis(1) } }));
  });
  test('text is limited and plain', async () => {
    await assertFails(say('ann', 'bob', 1, { text: '' }));
    await assertFails(say('ann', 'bob', 1, { text: '   ' }));
    await assertFails(say('ann', 'bob', 1, { text: 'x'.repeat(501) }));
    await assertFails(say('ann', 'bob', 1, { text: 5 }));
    await assertFails(say('ann', 'bob', 1, { kind: 'admin' }));
    await assertFails(say('ann', 'bob', 1, { msg: { photo: 'x' } }));
  });
  test('every message is counted once, one per second', async () => {
    await assertFails(say('ann', 'bob', 1, { skipLink: true }));
    await assertFails(say('ann', 'bob', 1, { mark: mid(9) }));
    await assertFails(say('ann', 'bob', 1, { link: { n0: increment(5) } }));
    await assertFails(say('ann', 'bob', 1, { link: { n1: 7 } }));
    await assertFails(updateDoc(doc(as('ann'), 'links', 'ann_bob'), { n0: increment(1), t0: now(), m0: mid(1) }));
    await assertSucceeds(say('ann', 'bob', 1));
    await assertFails(say('ann', 'bob', 2));
    await wait(1100);
    await assertSucceeds(say('ann', 'bob', 2));
    await wait(1100);
    await assertFails(say('ann', 'bob', 2));
  });
  test('a batch cannot smuggle a second message', async () => {
    const db = as('ann');
    const b = writeBatch(db);
    for (const n of [1, 2]) b.set(doc(db, 'links', 'ann_bob', 'messages', mid(n)), { from: 'ann', text: 'x', kind: 'text', at: now() });
    b.update(doc(db, 'links', 'ann_bob'), { n0: increment(1), t0: now(), m0: mid(1) });
    await assertFails(b.commit());
  });
  test('only the sender deletes, nobody edits', async () => {
    await say('ann', 'bob', 1);
    const at = (uid) => doc(as(uid), 'links', 'ann_bob', 'messages', mid(1));
    await assertFails(deleteDoc(at('bob')));
    await assertFails(updateDoc(at('ann'), { text: 'other' }));
    await assertSucceeds(deleteDoc(at('ann')));
  });
  test('no messages before accepting or after the end', async () => {
    await ask('ann', 'cat');
    await assertFails(say('ann', 'cat', 1));
    await say('ann', 'bob', 1);
    await updateDoc(doc(as('ann'), 'links', 'ann_bob'), { state: 'off' });
    await assertFails(say('bob', 'ann', 2));
    await assertSucceeds(deleteDoc(doc(as('bob'), 'links', 'ann_bob', 'messages', mid(1))));
  });
});

describe('blocking', () => {
  test('blocking ends the friendship at once', async () => {
    await friends('ann', 'bob');
    await assertFails(block('ann', 'bob'));
    await assertSucceeds(block('ann', 'bob', { end: true }));
    await assertFails(say('bob', 'ann', 1));
    await assertFails(getDoc(doc(as('bob'), 'users', 'ann')));
  });
  test('blocked people cannot ask again, in either direction', async () => {
    await ask('bob', 'ann');
    await assertSucceeds(block('ann', 'bob', { drop: true }));
    await assertFails(ask('bob', 'ann'));
    await assertFails(ask('ann', 'bob'));
    await assertSucceeds(deleteDoc(doc(as('ann'), 'blocks', 'ann_bob')));
    await assertSucceeds(ask('bob', 'ann'));
  });
  test('the blocked person cannot see, make or lift the block', async () => {
    await block('ann', 'bob');
    await assertFails(getDoc(doc(as('bob'), 'blocks', 'ann_bob')));
    await assertFails(deleteDoc(doc(as('bob'), 'blocks', 'ann_bob')));
    await assertFails(getDocs(query(collection(as('bob'), 'blocks'), where('who', '==', 'bob'), limit(9))));
    await assertFails(block('bob', 'cat', { data: { by: 'ann' } }));
    await assertFails(setDoc(doc(as('bob'), 'blocks', 'ann_cat'), { by: 'ann', who: 'cat', name: 'cat', at: now() }));
    await assertSucceeds(getDocs(query(collection(as('ann'), 'blocks'), where('by', '==', 'ann'), limit(100))));
  });
  test('a blocked person cannot join a group of the blocker', async () => {
    await open('ann');
    await block('ann', 'bob');
    await assertFails(enter('bob'));
  });
});

describe('groups', () => {
  test('open and join with the code', async () => {
    await assertSucceeds(open('ann'));
    await assertSucceeds(getDoc(doc(as('bob'), 'gcodes', GC)));
    await assertFails(getDoc(doc(as('bob'), 'groups', G)));
    await assertSucceeds(enter('bob'));
    await assertSucceeds(getDoc(doc(as('bob'), 'groups', G)));
    await assertSucceeds(getDocs(query(collection(as('bob'), 'groups', G, 'members'), limit(50))));
  });
  test('outsiders see nothing', async () => {
    await open('ann');
    await assertFails(getDocs(query(collection(as('cat'), 'groups', G, 'members'), limit(50))));
    await assertFails(getDoc(doc(as('cat'), 'groups', G, 'members', 'ann')));
    await assertSucceeds(getDoc(doc(as('cat'), 'groups', G, 'members', 'cat')));
    await assertFails(getDocs(query(collection(as('cat'), 'groups', G, 'messages'), limit(5))));
  });
  test('opening is checked', async () => {
    await assertFails(open('ann', { group: { owner: 'bob' } }));
    await assertFails(open('ann', { group: { count: 0 } }));
    await assertFails(open('ann', { group: { name: 'x'.repeat(31) } }));
    await assertFails(open('ann', { group: { challenge: { any: 1 } } }));
    await open('bob');
    await assertFails(open('ann', { gid: 'h'.repeat(20) }));
    await assertFails(open('ann', { code: 'HHHHHHH2' }));
  });
  test('joining needs the code, the count and yourself', async () => {
    await open('ann');
    await assertFails(enter('bob', { code: 'HHHHHHH2' }));
    await assertFails(enter('bob', { by: 0 }));
    await assertFails(enter('bob', { by: 2 }));
    await assertFails(enter('bob', { by: -1 }));
    await assertFails(enter('bob', { as: 'cat' }));
    await assertFails(enter('ann', { as: 'cat' }));
    await assertFails(enter('bob', { groups: [] }));
    await assertFails(enter('bob', { member: { score: 99 } }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G), { count: increment(1) }));
  });
  test('twenty members at most, five groups at most', async () => {
    await open('ann');
    await god((db) => updateDoc(doc(db, 'groups', G), { count: 20 }));
    await assertFails(enter('bob'));
    await god((db) => updateDoc(doc(db, 'groups', G), { count: 19 }));
    const more = ['a', 'b', 'c', 'd', 'e'].map((c) => c.repeat(20));
    await assertFails(enter('bob', { groups: [...more, G] }));
    await assertSucceeds(enter('bob', { groups: [...more.slice(1), G] }));
  });
  test('members change only their own card', async () => {
    await open('ann');
    await enter('bob');
    const card = { week: '2026-W52', workouts: 2, updated: now() };
    await assertSucceeds(updateDoc(doc(as('bob'), 'groups', G, 'members', 'bob'), card));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G, 'members', 'ann'), card));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G, 'members', 'bob'), card));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G, 'members', 'bob'), { ...card, joined: now() }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G, 'members', 'bob'), { ...card, workouts: 900 }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G, 'members', 'bob'), { ...card, weight: 70 }));
  });
  test('only the owner renames, sets a challenge or closes', async () => {
    await open('ann');
    await enter('bob');
    const challenge = { id: 'c'.repeat(20), metric: 'km', kind: 'target', target: 20, start: today(0), end: today(13) };
    const rename = (uid) => {
      const db = as(uid);
      const b = writeBatch(db);
      b.update(doc(db, 'groups', G), { name: 'New' });
      b.update(doc(db, 'gcodes', GC), { name: 'New' });
      return b.commit();
    };
    await assertFails(rename('bob'));
    await assertSucceeds(rename('ann'));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G), { challenge }));
    await assertSucceeds(updateDoc(doc(as('ann'), 'groups', G), { challenge }));
    for (const bad of [{ end: today(-1) }, { metric: 'weight' }, { target: 0 }, { target: -4 }, { start: 'soon' }, { extra: 1 }]) {
      await assertFails(updateDoc(doc(as('ann'), 'groups', G), { challenge: { ...challenge, ...bad } }));
    }
    await assertSucceeds(updateDoc(doc(as('ann'), 'groups', G), { challenge: null }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G), { state: 'off' }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G), { owner: 'bob' }));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G), { count: 3 }));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G), { n: 3 }));
  });
  test('leaving', async () => {
    await open('ann');
    await enter('bob');
    await assertFails(leave('bob', { by: 0 }));
    await assertFails(leave('bob', { by: -2 }));
    await assertFails(leave('bob', { who: 'ann' }));
    await assertFails(leave('ann'));
    await assertSucceeds(leave('bob'));
    await assertFails(getDoc(doc(as('bob'), 'groups', G)));
  });
  test('the owner removes a member and the old code stops working', async () => {
    await open('ann');
    await enter('bob');
    await enter('cat');
    await assertFails(leave('bob', { who: 'cat' }));
    await assertSucceeds(leave('ann', {
      who: 'bob',
      group: { code: 'HHHHHHH2' },
      extra: (b, db) => {
        b.set(doc(db, 'gcodes', 'HHHHHHH2'), { gid: G, name: 'Crew' });
        b.delete(doc(db, 'gcodes', GC));
      },
    }));
    await assertFails(enter('bob'));
    await assertFails(getDocs(query(collection(as('bob'), 'groups', G, 'messages'), limit(5))));
    await assertSucceeds(enter('bob', { code: 'HHHHHHH2' }));
  });
  test('handing over needs a member', async () => {
    await open('ann');
    await enter('bob');
    await assertFails(updateDoc(doc(as('ann'), 'groups', G), { owner: 'cat' }));
    await assertSucceeds(updateDoc(doc(as('ann'), 'groups', G), { owner: 'bob' }));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G), { owner: 'ann' }));
    await assertSucceeds(leave('ann'));
  });
  test('group codes belong to the owner', async () => {
    await open('ann');
    await enter('bob');
    await assertFails(deleteDoc(doc(as('bob'), 'gcodes', GC)));
    await assertFails(setDoc(doc(as('bob'), 'gcodes', 'HHHHHHH2'), { gid: G, name: 'Crew' }));
    await assertFails(updateDoc(doc(as('bob'), 'gcodes', GC), { name: 'Bad' }));
  });
  test('closing removes everything in order', async () => {
    await open('ann');
    await enter('bob');
    await shout('bob', 1);
    await assertFails(deleteDoc(doc(as('ann'), 'groups', G)));
    await assertSucceeds(updateDoc(doc(as('ann'), 'groups', G), { state: 'off' }));
    await assertFails(shout('ann', 2));
    await assertFails(enter('cat'));
    await assertSucceeds(deleteDoc(doc(as('ann'), 'groups', G, 'messages', mid(1))));
    await assertSucceeds(deleteDoc(doc(as('ann'), 'groups', G, 'members', 'bob')));
    const db = as('ann');
    const b = writeBatch(db);
    b.delete(doc(db, 'groups', G, 'members', 'ann'));
    b.delete(doc(db, 'gcodes', GC));
    b.delete(doc(db, 'groups', G));
    await assertSucceeds(b.commit());
  });
});

describe('group chat', () => {
  beforeEach(async () => {
    await open('ann');
    await enter('bob');
  });
  test('members write and read', async () => {
    await assertSucceeds(shout('bob', 1));
    await assertSucceeds(shout('ann', 2));
    await assertSucceeds(getDocs(query(collection(as('ann'), 'groups', G, 'messages'), orderBy('at', 'desc'), limit(30))));
  });
  test('outsiders and fakes are refused', async () => {
    await assertFails(shout('cat', 1));
    await assertFails(shout('cat', 1, { skipMember: true }));
    await assertFails(shout('bob', 1, { msg: { from: 'ann' } }));
    await assertFails(shout('bob', 1, { msg: { at: Timestamp.fromMillis(1) } }));
    await assertFails(shout('bob', 1, { msg: { text: 'x'.repeat(501) } }));
    await assertFails(shout('bob', 1, { skipMember: true }));
    await assertFails(shout('bob', 1, { skipGroup: true }));
    await assertFails(shout('bob', 1, { member: { mid: mid(3) } }));
    await assertFails(shout('bob', 1, { group: { n: 50 } }));
    await assertFails(shout('bob', 1, { group: { name: 'Mine' } }));
    await assertFails(updateDoc(doc(as('bob'), 'groups', G), { n: increment(1), t: now() }));
  });
  test('a batch cannot smuggle a second message', async () => {
    const db = as('bob');
    const b = writeBatch(db);
    for (const n of [1, 2]) b.set(doc(db, 'groups', G, 'messages', mid(n)), { from: 'bob', text: 'x', kind: 'text', at: now() });
    b.update(doc(db, 'groups', G, 'members', 'bob'), { mid: mid(1), mt: now() });
    b.update(doc(db, 'groups', G), { n: increment(1), t: now() });
    await assertFails(b.commit());
  });
  test('one message per second', async () => {
    await shout('bob', 1);
    await assertFails(shout('bob', 2));
    await wait(1100);
    await assertSucceeds(shout('bob', 2));
  });
  test('own messages and moderation by the owner', async () => {
    await shout('ann', 1);
    await shout('bob', 2);
    await assertFails(deleteDoc(doc(as('bob'), 'groups', G, 'messages', mid(1))));
    await assertSucceeds(deleteDoc(doc(as('ann'), 'groups', G, 'messages', mid(2))));
    await assertSucceeds(deleteDoc(doc(as('ann'), 'groups', G, 'messages', mid(1))));
  });
  test('people who left cannot write or read', async () => {
    await leave('bob');
    await assertFails(shout('bob', 1));
    await assertFails(getDocs(query(collection(as('bob'), 'groups', G, 'messages'), limit(5))));
  });
});

describe('reports', () => {
  const send = (uid, data = {}, id = `${uid}_bob_mean`) => setDoc(doc(as(uid), 'reports', id),
    { by: uid, who: 'bob', reason: 'mean', place: 'links/ann_bob', text: 'words', at: now(), ...data });
  test('can be sent once and never read, changed or removed', async () => {
    await assertSucceeds(send('ann'));
    await assertFails(send('ann', { text: 'other' }));
    await assertFails(getDoc(doc(as('ann'), 'reports', 'ann_bob_mean')));
    await assertFails(getDoc(doc(as('bob'), 'reports', 'ann_bob_mean')));
    await assertFails(deleteDoc(doc(as('ann'), 'reports', 'ann_bob_mean')));
  });
  test('are checked', async () => {
    await assertFails(send('ann', { by: 'cat' }));
    await assertFails(send('ann', { reason: 'boring' }));
    await assertFails(send('ann', { text: 'x'.repeat(501) }));
    await assertFails(send('ann', { who: 'ghost' }, 'ann_ghost_mean'));
    await assertFails(send('bob'));
    await assertFails(send('ann', {}, 'free'));
  });
});

function share(uid, n, { post = {}, photo, user = {}, skipUser = false, db = as(uid), to = uid } = {}) {
  const b = writeBatch(db);
  const at = doc(db, 'users', to, 'posts', mid(n));
  b.set(at, { kind: 'lift', text: 'Leg day', title: 'Legs', min: 45, sets: 12, kg: 4200, muscles: ['quads', 'glutes'],
    photo: photo !== undefined, at: now(), claps: [], ...post });
  if (photo !== undefined) b.set(doc(at, 'photo', 'p'), { b: photo });
  if (!skipUser) b.update(doc(db, 'users', uid), { updated: now(), posted: now(), post: mid(n), pd: day(), pn: 1, ...user });
  return b.commit();
}

const day = () => Math.floor(Date.now() / 864e5);
const calm = (uid) => god((db) => updateDoc(doc(db, 'users', uid), { posted: Timestamp.fromMillis(Date.now() - 60000) }));
const postsOf = (uid, who, most = 20) =>
  getDocs(query(collection(as(who), 'users', uid, 'posts'), where('at', '>=', new Date(Date.now() - 30 * 864e5)),
    orderBy('at', 'desc'), limit(most)));
const clap = (who, uid, claps, n = 1) => updateDoc(doc(as(who), 'users', uid, 'posts', mid(n)), { claps });

describe('posts', () => {
  beforeEach(async () => {
    await friends('ann', 'bob');
  });

  test('friends see a post with its photo, nobody else does', async () => {
    await assertSucceeds(share('ann', 1, { photo: 'abc' }));
    await assertSucceeds(postsOf('ann', 'bob'));
    await assertSucceeds(postsOf('ann', 'ann'));
    await assertSucceeds(getDoc(doc(as('bob'), 'users', 'ann', 'posts', mid(1), 'photo', 'p')));
    await assertFails(postsOf('ann', 'cat'));
    await assertFails(getDoc(doc(as('cat'), 'users', 'ann', 'posts', mid(1))));
    await assertFails(getDoc(doc(as('cat'), 'users', 'ann', 'posts', mid(1), 'photo', 'p')));
    await assertFails(getDocs(query(collection(nobody(), 'users', 'ann', 'posts'), limit(5))));
    await assertFails(getDocs(query(collectionGroup(as('bob'), 'posts'), limit(5))));
    await assertFails(postsOf('ann', 'bob', 50));
  });

  test('a request is not enough, and the end of a friendship closes the feed', async () => {
    await share('ann', 1);
    await ask('cat', 'ann');
    await assertFails(postsOf('ann', 'cat'));
    await updateDoc(doc(as('ann'), 'links', pair('ann', 'bob')), { state: 'off' });
    await assertFails(postsOf('ann', 'bob'));
    await assertFails(clap('bob', 'ann', ['bob']));
  });

  test('nobody posts for others or with made up data', async () => {
    await assertFails(share('bob', 1, { to: 'ann' }));
    for (const post of [
      { text: 'x'.repeat(301) }, { title: 'x'.repeat(61) }, { title: 'a\nb' }, { kind: 'ad' }, { kg: 1e9 }, { km: -1 },
      { claps: ['bob'] }, { at: Timestamp.fromMillis(Date.now() + 864e5) }, { link: 'https://bad' }, { muscles: ['a_b'] },
      { muscles: 'quads' }, { ratio: 9 }, { kind: 'note', text: '  ' }, { photo: true },
    ]) await assertFails(share('ann', 1, { post }));
    await assertFails(share('ann', 1, { photo: 'x'.repeat(300001) }));
    await assertFails(share('ann', 1, { photo: 'abc', post: { photo: false } }));
    await assertFails(share('ann', 1, { skipUser: true }));
    await assertFails(share('ann', 1, { user: { posted: Timestamp.fromMillis(1) } }));
    await assertSucceeds(share('ann', 1, { post: { kind: 'note', text: 'Rest day', title: '' } }));
  });

  test('not twice in a moment, later again', async () => {
    await assertSucceeds(share('ann', 1));
    await assertFails(share('ann', 2));
    await calm('ann');
    await assertSucceeds(share('ann', 2, { user: { pn: 2 } }));
  });

  test('ten a day, one at a time, and the counter cannot be turned back', async () => {
    await assertFails(share('ann', 1, { user: { pn: 5 } }));
    await assertFails(share('ann', 1, { user: { pd: day() + 40 } }));
    await assertFails(share('ann', 1, { user: { post: mid(9) } }));
    await god((db) => updateDoc(doc(db, 'users', 'ann'), { pd: day(), pn: 9, posted: Timestamp.fromMillis(1), post: mid(7) }));
    await assertFails(share('ann', 2));
    await assertFails(share('ann', 2, { user: { pd: day() - 1, pn: 1 } }));
    const me = doc(as('ann'), 'users', 'ann');
    await assertFails(updateDoc(me, { pn: 0, updated: now() }));
    await assertFails(updateDoc(me, { pn: 0, posted: now(), updated: now() }));
    await assertFails(joinBatch('ann', { user: { pd: 1, pn: 1 } }));
    await assertSucceeds(share('ann', 2, { user: { pn: 10 } }));
    await calm('ann');
    await assertFails(share('ann', 3, { user: { pn: 11 } }));
    await assertSucceeds(share('ann', 3, { user: { pd: day() + 1, pn: 1 } }));
  });

  test('two posts in one step are refused', async () => {
    const db = as('ann');
    const b = writeBatch(db);
    for (const n of [1, 2]) {
      b.set(doc(db, 'users', 'ann', 'posts', mid(n)), { kind: 'note', text: 'x', title: '', photo: false, at: now(), claps: [] });
    }
    b.update(doc(db, 'users', 'ann'), { updated: now(), posted: now(), post: mid(1), pd: day(), pn: 1 });
    await assertFails(b.commit());
  });

  test('after a month only the owner reads a post', async () => {
    await god(async (db) => {
      const at = doc(db, 'users', 'ann', 'posts', mid(1));
      await setDoc(at, { kind: 'note', text: 'old', title: '', photo: true, claps: [], at: Timestamp.fromMillis(Date.now() - 32 * 864e5) });
      await setDoc(doc(at, 'photo', 'p'), { b: 'x' });
    });
    const at = (who) => doc(as(who), 'users', 'ann', 'posts', mid(1));
    await assertFails(getDoc(at('bob')));
    await assertFails(getDoc(doc(at('bob'), 'photo', 'p')));
    await assertFails(getDocs(query(collection(as('bob'), 'users', 'ann', 'posts'), orderBy('at', 'desc'), limit(10))));
    await assertSucceeds(getDoc(doc(at('ann'), 'photo', 'p')));
    await assertSucceeds(getDocs(query(collection(as('ann'), 'users', 'ann', 'posts'), orderBy('at'), limit(10))));
  });

  test('every post can be reported', async () => {
    const report = (id, place) => setDoc(doc(as('bob'), 'reports', id), {
      by: 'bob', who: 'ann', reason: 'mean', place, text: 'x', at: now(),
    });
    await assertSucceeds(report('bob_ann_mean', ''));
    await assertSucceeds(report(`bob_ann_mean_${mid(1)}`, `users/ann/posts/${mid(1)}`));
    await assertSucceeds(report(`bob_ann_mean_${mid(2)}`, `users/ann/posts/${mid(2)}`));
    await assertFails(report(`bob_ann_mean_${mid(3)}`, `users/ann/posts/${mid(4)}`));
    await assertFails(report('bob_ann_mean_more', 'links/x'));
  });

  test('numbers can still be sent after a post, the time of the post stays', async () => {
    await share('ann', 1);
    const me = doc(as('ann'), 'users', 'ann');
    await assertSucceeds(updateDoc(me, { workouts: 3, updated: now() }));
    await assertFails(updateDoc(me, { posted: Timestamp.fromMillis(5), updated: now() }));
  });

  test('a friend claps once and takes it back, for nobody else', async () => {
    await joinBatch('dan');
    await friends('ann', 'dan');
    await share('ann', 1);
    await assertFails(clap('ann', 'ann', ['ann']));
    await assertFails(clap('bob', 'ann', ['dan']));
    await assertFails(clap('bob', 'ann', ['bob', 'bob']));
    await assertFails(clap('bob', 'ann', ['bob', 'cat']));
    await assertSucceeds(clap('bob', 'ann', ['bob']));
    await assertFails(clap('dan', 'ann', ['dan']));
    await assertSucceeds(clap('dan', 'ann', ['bob', 'dan']));
    await assertSucceeds(clap('bob', 'ann', ['dan']));
    await assertFails(clap('cat', 'ann', ['dan', 'cat']));
    await assertFails(updateDoc(doc(as('bob'), 'users', 'ann', 'posts', mid(1)), { claps: ['dan', 'bob'], text: 'no' }));
    await assertFails(updateDoc(doc(as('ann'), 'users', 'ann', 'posts', mid(1)), { text: 'changed' }));
  });

  test('only the owner deletes, together with the photo', async () => {
    await share('ann', 1, { photo: 'abc' });
    const at = (who) => doc(as(who), 'users', 'ann', 'posts', mid(1));
    await assertFails(deleteDoc(at('bob')));
    await assertFails(deleteDoc(at('ann')));
    const db = as('ann');
    const b = writeBatch(db);
    b.delete(doc(db, 'users', 'ann', 'posts', mid(1), 'photo', 'p'));
    b.delete(doc(db, 'users', 'ann', 'posts', mid(1)));
    b.update(doc(db, 'users', 'ann'), { updated: now(), posted: now() });
    await assertSucceeds(b.commit());
  });

  test('a photo cannot be swapped or added later', async () => {
    await share('ann', 1);
    const db = as('ann');
    await assertFails(setDoc(doc(db, 'users', 'ann', 'posts', mid(1), 'photo', 'p'), { b: 'late' }));
    await calm('ann');
    await assertSucceeds(share('ann', 2, { photo: 'abc', user: { pn: 2 } }));
    await assertFails(setDoc(doc(db, 'users', 'ann', 'posts', mid(2), 'photo', 'p'), { b: 'other' }));
  });
});

describe('leaving for good', () => {
  test('all own documents can be deleted, only together', async () => {
    const db = as('ann');
    await assertFails(deleteDoc(doc(db, 'private', 'ann')));
    const b = writeBatch(db);
    for (const [c, id] of [['codes', codes.ann], ['users', 'ann'], ['private', 'ann']]) b.delete(doc(db, c, id));
    await assertSucceeds(b.commit());
    await assertFails(setDoc(doc(db, 'users', 'ann'), { name: 'ann', color: 1, updated: now() }));
  });
  test('nobody can delete the documents of others', async () => {
    for (const [c, id] of [['codes', codes.bob], ['users', 'bob'], ['private', 'bob']]) {
      await assertFails(deleteDoc(doc(as('ann'), c, id)));
    }
  });
});

describe('attacks', () => {
  const day = today;
  const contest = (extra = {}) =>
    ({ id: 'c'.repeat(20), metric: 'km', kind: 'most', target: 0, start: day(0), end: day(13), ...extra });
  const batch = (uid, fill) => {
    const db = as(uid);
    const b = writeBatch(db);
    fill(b, (...path) => doc(db, ...path));
    return b.commit();
  };
  const dropGroup = (uid) => batch(uid, (b, at) => {
    b.delete(at('groups', G, 'members', uid));
    b.delete(at('gcodes', GC));
    b.delete(at('groups', G));
  });

  test('a group deleted around a member does not trap that member', async () => {
    await open('ann');
    await enter('bob');
    await shout('bob', 1);
    await updateDoc(doc(as('ann'), 'groups', G), { state: 'off' });
    await dropGroup('ann');
    await assertFails(deleteDoc(doc(as('cat'), 'groups', G, 'members', 'bob')));
    await assertSucceeds(deleteDoc(doc(as('bob'), 'groups', G, 'members', 'bob')));
  });
  test('people who were removed can still find and delete their own words, nothing else', async () => {
    await open('ann');
    await enter('bob');
    await shout('bob', 1);
    await shout('ann', 2);
    await leave('ann', { who: 'bob' });
    const box = collection(as('bob'), 'groups', G, 'messages');
    await assertSucceeds(getDocs(query(box, where('from', '==', 'bob'), limit(50))));
    await assertFails(getDocs(query(box, where('from', '==', 'ann'), limit(50))));
    await assertFails(getDocs(query(box, limit(50))));
    await assertFails(deleteDoc(doc(box, mid(2))));
    await assertSucceeds(deleteDoc(doc(box, mid(1))));
  });
  test('a link deleted around the chat leaves the chat deletable by both, and only by them', async () => {
    await friends('ann', 'bob');
    await say('ann', 'bob', 1);
    await say('bob', 'ann', 2);
    await updateDoc(doc(as('bob'), 'links', 'ann_bob'), { state: 'off' });
    await deleteDoc(doc(as('bob'), 'links', 'ann_bob'));
    const box = (uid) => collection(as(uid), 'links', 'ann_bob', 'messages');
    await assertFails(getDocs(query(box('cat'), limit(50))));
    await assertFails(getDocs(query(box('cat'), where('from', '==', 'ann'), limit(50))));
    await assertFails(deleteDoc(doc(box('cat'), mid(1))));
    await assertSucceeds(getDocs(query(box('ann'), limit(50))));
    await assertSucceeds(deleteDoc(doc(box('ann'), mid(1))));
    await assertSucceeds(deleteDoc(doc(box('ann'), mid(2))));
    await assertFails(say('bob', 'ann', 3, { skipLink: true }));
  });
  test('an owner can hand over and leave in one step, so nobody can hand it back in between', async () => {
    await open('ann');
    await enter('bob');
    const go = (owner) => leave('ann', { group: { owner } });
    await assertFails(go('cat'));
    await assertFails(go('ann'));
    await assertFails(leave('bob', { group: { owner: 'bob' } }));
    await assertFails(leave('ann', { who: 'bob', group: { owner: 'bob' } }));
    await assertSucceeds(go('bob'));
    await assertFails(getDoc(doc(as('ann'), 'groups', G)));
    await assertSucceeds(updateDoc(doc(as('bob'), 'groups', G), { state: 'off' }));
  });
  test('a challenge cannot dig in the past or run for years', async () => {
    await open('ann');
    const set = (extra) => updateDoc(doc(as('ann'), 'groups', G), { challenge: contest(extra) });
    await assertFails(set({ start: day(-30), end: day(-30) }));
    await assertFails(set({ start: day(-3) }));
    await assertFails(set({ end: day(90) }));
    await assertFails(set({ end: '2099-12-31' }));
    await assertFails(set({ start: day(400), end: day(401) }));
    await assertFails(set({ end: '2026-19-39' }));
    await assertSucceeds(set({ start: day(-1) }));
    await assertSucceeds(set({ start: day(1), end: day(28) }));
  });
  test('an old challenge does not stop the owner from renaming or removing', async () => {
    await open('ann');
    await enter('bob');
    await god((db) => updateDoc(doc(db, 'groups', G), { challenge: contest({ start: '2026-01-01', end: '2026-01-14' }) }));
    await assertSucceeds(batch('ann', (b, at) => {
      b.update(at('groups', G), { name: 'New' });
      b.update(at('gcodes', GC), { name: 'New' });
    }));
    await assertSucceeds(leave('ann', { who: 'bob' }));
  });
  test('blocking works even when the other side has just removed the link', async () => {
    await assertSucceeds(block('ann', 'bob', { drop: true }));
    await assertFails(ask('bob', 'ann'));
  });
  test('two writes to one document in a commit do not get around the counters', async () => {
    await open('ann');
    await friends('ann', 'cat');
    await assertFails(batch('bob', (b, at) => {
      b.update(at('private', 'bob'), { groups: [G] });
      b.set(at('groups', G, 'members', 'bob'), { name: 'bob', color: 1, code: GC, joined: now(), updated: now() });
      b.update(at('groups', G), { count: increment(1) });
      b.update(at('groups', G), { count: increment(1) });
    }));
    await assertFails(batch('ann', (b, at) => {
      for (const n of [1, 2]) {
        b.set(at('links', 'ann_cat', 'messages', mid(n)), { from: 'ann', text: 'x', kind: 'text', at: now() });
        b.update(at('links', 'ann_cat'), { n0: increment(1), t0: now(), m0: mid(n) });
      }
    }));
    await assertFails(batch('ann', (b, at) => {
      b.set(at('links', 'ann_bob'), { users: ['ann', 'bob'], by: 'ann', state: 'asked', code: codes.bob, fromName: 'ann',
        fromColor: 1, made: now(), n0: 0, n1: 0 });
      b.update(at('links', 'ann_bob'), { state: 'on', since: now() });
    }));
  });
  test('leaving and joining in one commit changes nothing', async () => {
    await open('ann');
    await enter('bob');
    const card = { name: 'bob', color: 1, code: GC, joined: now(), updated: now() };
    await assertFails(batch('bob', (b, at) => {
      b.delete(at('groups', G, 'members', 'bob'));
      b.set(at('groups', G, 'members', 'bob'), card);
      b.update(at('groups', G), { count: increment(1) });
    }));
    await assertFails(batch('bob', (b, at) => {
      b.update(at('groups', G), { count: increment(-1), gone: 'bob' });
    }));
    await assertFails(batch('ann', (b, at) => {
      b.delete(at('groups', G, 'members', 'bob'));
      b.update(at('groups', G), { count: increment(-2), gone: 'bob' });
    }));
  });
  test('nobody opens a group over an existing one or takes its code', async () => {
    await open('ann');
    await assertFails(open('bob', { code: 'HHHHHHH2' }));
    await assertFails(open('bob', { gid: 'h'.repeat(20) }));
    await assertFails(batch('bob', (b, at) => b.set(at('codes', GC), { uid: 'bob', name: 'bob', color: 1 })));
  });
  test('odd types and huge values are refused everywhere', async () => {
    await friends('ann', 'bob');
    await open('ann');
    const big = 'x'.repeat(200000);
    for (const bad of [{ name: { a: 1 } }, { name: big }, { color: 1.5 }, { color: '1' }, { km: 1e300 }, { km: '5' },
      { streak: Number.MAX_SAFE_INTEGER }, { week: big }, { week: ['2026-W01'] }, { medals: null }]) {
      await assertFails(updateDoc(doc(as('ann'), 'users', 'ann'), { ...bad, updated: now() }));
      await assertFails(updateDoc(doc(as('ann'), 'groups', G, 'members', 'ann'), { ...bad, updated: now() }));
    }
    for (const text of [big, ['a'], { a: 1 }, null, 7]) await assertFails(say('ann', 'bob', 1, { text }));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G, 'members', 'ann'), { score: 1e300, updated: now() }));
    await assertFails(updateDoc(doc(as('ann'), 'groups', G, 'members', 'ann'), { chal: big, updated: now() }));
    await assertFails(batch('ann', (b, at) => b.update(at('private', 'ann'), { groups: [big] })));
  });
});
