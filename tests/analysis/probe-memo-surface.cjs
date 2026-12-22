'use strict';
const test = require('node:test'), assert=require('node:assert/strict');
const fs=require('node:fs'),crypto=require('node:crypto'), vm=require('node:vm');
const path=require('node:path'),root=path.resolve(__dirname,'../..');
const js=path.join(root,'app/src/memoPreview/assets/m252/app.js');
const {pack,unpack,paint,snapshot}=require(js);
class El {
    constructor(name,doc){this.tagName=name.toUpperCase();this.ownerDocument=doc;this.nodeType=1;this.childNodes=[];this.dataset={};this.style={};this.attrs={};this.listeners={};}
    appendChild(n){this.childNodes.push(n);return n;}
    replaceChildren(fragment){this.childNodes=fragment.childNodes;}
    getAttribute(n){return this.attrs[n];}
    addEventListener(n,f){this.listeners[n]=f;}
}
function dom(){
    const d={createElement(n){return new El(n,this);},createTextNode(data){return {nodeType:3,data};},
        createDocumentFragment(){return this.createElement('fragment');},addEventListener(){}};
    const e=d.createElement('div');d.getElementById=()=>e;return [d,e];
}
test('archived shell is the pinned editorial surface; donor JS is not a build input',()=>{
    for(const [name,expected] of Object.entries({'index.html':'6ca4867b89f981231c3ee611e3f3c2550ccc14231ace4b55e70456ff166223e1',
        'app.css':'7ec207cc87d455922c77d8c526a90bfef230abccf7fb17eafb2123c77411be97'})){
        const b=fs.readFileSync(path.join(root,'archived/decoded/assets/note_edit/',name));
        assert.equal(crypto.createHash('sha256').update(b).digest('hex'),expected);
    }
});
test('actual renderer and reverse projection round trip all styles, newline metadata, literal markup and empty rows',()=>{
    const cases=[['',[],[0]],['\n\n',[20,9],[0,1,2]],['abc\n😀\n',[3,4,53,19,18,18,38],[2,1,0]],
        ['x'.repeat(54),Array.from({length:54},(_,i)=>i),[1]],
        ['<script> & "<b>"',Array(15).fill(2),[2]],['a'.repeat(65536),Array(65536).fill(0),[0]]];
    cases[4][1]=Array(cases[4][0].length).fill(2);
    for(const [text,styles,blocks] of cases){const [,e]=dom(), input=pack(text,styles,blocks);
        paint(e,unpack(input));assert.equal(snapshot(e),input);}
});
test('browser paragraph split/join and exact typed formatting on new/emitted nodes',()=>{
    const [d,e]=dom(); e.appendChild(d.createTextNode('one'));
    const p=e.appendChild(d.createElement('div'));p.style.textAlign='right';
    const font=p.appendChild(d.createElement('font'));font.attrs.color='#d33931'; font.attrs.size='6';
    font.appendChild(d.createTextNode('猫')); const empty=e.appendChild(d.createElement('div'));empty.appendChild(d.createElement('br'));
    assert.deepEqual(unpack(snapshot(e)),{text:'one\n猫\n',styles:[0,0,0,0,38,0],blocks:[0,2,0]});
    e.childNodes=[d.createTextNode('one猫')];assert.equal(unpack(snapshot(e)).text,'one猫');
});
test('reject corrupt UTF-16, split formatting, bad metadata, overlong or executable DOM',()=>{
    for(const args of [['😀',[0,1],[0]],['\u0000',[0],[0]],['x',[54],[0]],['x',[0],[3]],['\n',[0],[1]],['x'.repeat(65537),[],[0]]])
        assert.throws(()=>pack(...args));
    const [d,e]=dom();e.appendChild(d.createElement('img'));assert.throws(()=>snapshot(e));
});
test('real adapter boot, failed persistence keeps editable draft, IME, durable finish and cold reopen',()=>{
    let stored=pack('',[],[0]), reject=true,writes=0;
    function boot() {
        const [d,e]=dom();let win={prompt(k,value){if(k==='memo:load')return stored;if(k==='memo:finish'&&!reject){stored=value;writes++;return 'ok';}return '';}};
        vm.runInNewContext(fs.readFileSync(js,'utf8'),{window:win,document:d,btoa,atob});
        return [win,e,d];
    }
    let [w,e,d]=boot();assert.equal(e.contentEditable,'true');
    e.childNodes=[d.createTextNode('<plain>')];assert.equal(w.memoFinish(),false);assert.equal(e.contentEditable,'true');
    e.listeners.compositionstart();reject=false;assert.equal(w.memoFinish(),false);assert.equal(writes,0);
    e.listeners.compositionend();assert.equal(w.memoFinish(),true);assert.equal(writes,1);
    assert.equal(w.memoFinish(),false);assert.equal(unpack(stored).text,'<plain>');
    [,e]=boot();assert.equal(snapshot(e),stored);
});
