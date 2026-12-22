// Private reconstruction adapter for the archived note_edit/index.html + app.css.
// The document is inert UTF-16 text and numeric style metadata, never serialized HTML.
(() => {
    "use strict";
    const palette = ["666666","313737","d33931","f63f3b","f7657c","ff7547","ff883a","ffc40e","cbeb26",
        "68c917","14c895","389ee9","5179f2","7a67ff","af71ec","e571ec","f99db4","fe76c8"];
    const aligns = ["left","center","right"], MAX = 65536;
    const fail = () => { throw Error("Invalid note"); };
    const number = (n, upper) => { if (!Number.isInteger(n) || n < 0 || n >= upper) fail(); return n; };
    function check(text, styles, blocks) {
        if (text.length > MAX || text.length !== styles.length || blocks.length !== text.split("\n").length) fail();
        for (const n of blocks) number(n,3);
        for (let i=0; i<text.length; i++) {
            const c=text.charCodeAt(i); number(styles[i],54);
            if (!c || (c>=0xd800 && c<=0xdbff && !(text.charCodeAt(i+1)>=0xdc00 && text.charCodeAt(i+1)<=0xdfff))
                || (c>=0xdc00 && c<=0xdfff && !(text.charCodeAt(i-1)>=0xd800 && text.charCodeAt(i-1)<=0xdbff && styles[i]===styles[i-1]))) fail();
        }
        return {text,styles,blocks};
    }
    const bin = a => btoa(Array.from(a, n=>String.fromCharCode(n)).join(""));
    const nums = s => Array.from(atob(s),c=>c.charCodeAt(0));
    function unpack(s) {
        if (typeof s!=="string" || s.length>4*MAX || !s.startsWith("v1\n")) fail();
        const a=s.indexOf("\n",3), b=s.indexOf("\n",a+1); if (a<0 || b<0) fail();
        return check(s.slice(b+1),nums(s.slice(3,a)),nums(s.slice(a+1,b)));
    }
    function pack(text, styles, blocks) { check(text,styles,blocks); return "v1\n"+bin(styles)+"\n"+bin(blocks)+"\n"+text; }
    function paint(editor, model) {
        const doc=editor.ownerDocument, fragment=doc.createDocumentFragment();
        let offset=0;
        model.text.split("\n").forEach((line,i) => {
            const p=doc.createElement("div"); p.style.textAlign=aligns[model.blocks[i]];
            p.style.whiteSpace="pre-wrap";
            for(let j=0;j<line.length;) {
                const start=j, style=model.styles[offset+j++];
                while(j<line.length && model.styles[offset+j]===style) j++;
                const span=doc.createElement("span");
                span.style.color="#"+palette[style%18]; span.style.fontSize=["18px","24px","32px"][Math.floor(style/18)];
                span.appendChild(doc.createTextNode(line.slice(start,j))); p.appendChild(span);
            }
            if (!line.length) p.appendChild(doc.createElement("br"));
            offset+=line.length;
            if(i+1<model.blocks.length) p.dataset.newlineStyle=String(model.styles[offset++]);
            fragment.appendChild(p);
        });
        editor.replaceChildren(fragment);
    }
    function color(s) {
        if (s.startsWith("rgb(")) {
            const m=/^rgb\(\s*(\d+),\s*(\d+),\s*(\d+)\s*\)$/.exec(s);
            if (!m) fail(); s=m.slice(1).map(n=>Number(n).toString(16).padStart(2,"0")).join("");
        } else s=s.replace(/^#/,"").toLowerCase();
        return number(palette.indexOf(s),18);
    }
    // Accept only the DOM vocabulary emitted by the shell and the three original formatting commands.
    // Unknown markup is rejected, not silently stripped. Only text nodes enter private storage.
    function snapshot(editor) {
        const text=[], styles=[], blocks=[]; let count=0, nodes=0;
        function append(s,k) { if (count+s.length>MAX) fail(); count+=s.length; text.push(s);
            for(let i=0;i<s.length;i++) styles.push(k); }
        function read(n,k,depth) {
            if (++nodes>3*MAX+4 || depth>48) fail();
            if(n.nodeType===3) { if(n.data.includes("\n")) fail(); append(n.data,k); return; }
            if(n.nodeType!==1 || !["SPAN","FONT"].includes(n.tagName)) fail();
            let c=k%18, z=Math.floor(k/18);
            if(n.style.color || n.getAttribute("color")) c=color(n.style.color || n.getAttribute("color"));
            if(n.getAttribute("size")) z=number(Number(n.getAttribute("size"))-4,3);
            if(n.style.fontSize) z=number(["18px","24px","32px","large","x-large","xx-large"].indexOf(n.style.fontSize),6)%3;
            for(const child of n.childNodes) read(child,z*18+c,depth+1);
        }
        if(!editor.childNodes.length) return pack("",[],[0]);
        if(editor.childNodes.length>MAX+1) fail();
        const children=Array.from(editor.childNodes);
        const paragraph=n=>n.nodeType===1 && (n.tagName==="DIV" || n.tagName==="P");
        const lines=[]; let inline=[];
        function flush(){if(inline.length){lines.push([null,inline]);inline=[];}}
        for(const n of children){if(paragraph(n)){flush();lines.push([n,Array.from(n.childNodes)]);}else inline.push(n);}
        flush();
        lines.forEach(([p,ns],i)=>{
            blocks.push(number(aligns.indexOf(p && p.style.textAlign || "left"),3));
            if(!(ns.length===1 && ns[0].nodeType===1 && ns[0].tagName==="BR"))
                for(const child of ns) read(child,0,1);
            if(i+1<lines.length) append("\n", number(Number(p && p.dataset.newlineStyle || 0),54));
        });
        return pack(text.join(""),styles,blocks);
    }
    if (typeof module!=="undefined" && module.exports) { module.exports={pack,unpack,paint,snapshot};return; }
    const editor=document.getElementById("editor"), ask=(name,value="")=>window.prompt("memo:"+name,value);
    editor.contentEditable="false";
    let composing=false, remembered=null;
    // Taking the snapshot and asking Android to persist it happen within one renderer event.
    // "ok" is a durable current-visit write acknowledgment, not an input-change acknowledgment.
    window.memoFinish=()=>{
        if(composing || editor.contentEditable!=="true") return false;
        try {
            if(ask("finish",snapshot(editor))!=="ok") return false;
            editor.contentEditable="false"; return true;
        } catch (_) {return false;}
    };
    const inside = r => r && editor.contains(r.commonAncestorContainer);
    document.addEventListener("selectionchange",()=>{
        const s=getSelection(); if(s.rangeCount && inside(s.getRangeAt(0))) remembered=s.getRangeAt(0).cloneRange();
    });
    editor.addEventListener("beforeinput", e=>{
        if (["insertFromDrop","insertHTML","insertLink","insertOrderedList","insertUnorderedList","formatBold","formatItalic","formatUnderline"].includes(e.inputType)) { e.preventDefault();return; }
    });
    editor.addEventListener("compositionstart",()=>{composing=true;});
    editor.addEventListener("compositionend",()=>{composing=false;});
    editor.addEventListener("paste",e=>{e.preventDefault(); const t=e.clipboardData && e.clipboardData.getData("text/plain");
        if (t && t.length<=MAX) document.execCommand("insertText",false,t);});
    document.addEventListener("drop",e=>e.preventDefault());
    editor.addEventListener("click",e=>{if(e.target.closest && e.target.closest("a")) e.preventDefault();});
    window.memoFormat=(kind,value)=>{
        if (!inside(remembered) || composing) return;
        editor.focus(); const s=getSelection(); s.removeAllRanges();s.addRange(remembered);
        if (kind==="align") {const ancestor=remembered.startContainer;
            const el=ancestor.nodeType===1?ancestor:ancestor.parentElement;
            const p=el.closest("div[style],p"); const next=(Math.max(0,aligns.indexOf(p && p.style.textAlign))+1)%3;
            document.execCommand(["justifyLeft","justifyCenter","justifyRight"][next],false,null);
        } else if(kind==="size") document.execCommand("fontSize",false,4+number(value-4,3));
        else if(kind==="color") document.execCommand("foreColor",false,"#"+palette[number(value,18)]);
    };
    try {paint(editor,unpack(ask("load"))); editor.contentEditable="true";} catch (_) {editor.contentEditable="false";}
})();
