'use strict';
const fs=require('node:fs'), vm=require('node:vm'), path=require('node:path');
const [coreArg, settingArg, outputArg, turnArg = '0'] = process.argv.slice(2);
if (!coreArg || !settingArg || !outputArg) throw Error(
  'Usage: node trace.cjs AUTHORIZED_LEGACY_JS COLOR.model.json NEW_TRACE.json [HEAD_TURN]');
const setting=fs.realpathSync(settingArg), root=path.dirname(path.dirname(setting));
const turn=Number(turnArg);
if (!Number.isFinite(turn) || Math.abs(turn)>30) throw Error('Expected head-turn control within ±30');
function input(p,max){
  const st=fs.statSync(p);
  if (!st.isFile() || st.size<1 || st.size>max) throw Error('Unsupported local input size');
  return fs.readFileSync(p);
}
function bound(ref, expected, suffix, dir){
  if (typeof ref!=='string' || !expected.test(ref)) throw Error('Unexpected declared asset name');
  const p=fs.realpathSync(path.resolve(path.dirname(setting),ref));
  if (!p.startsWith(dir+path.sep) || !p.endsWith(suffix)) throw Error('Asset leaves the selected outfit');
  return p;
}
const cmds=[], constants={
 ARRAY_BUFFER:34962,ELEMENT_ARRAY_BUFFER:34963,STATIC_DRAW:35044,DYNAMIC_DRAW:35048,STREAM_DRAW:35040,
 FRAGMENT_SHADER:35632,VERTEX_SHADER:35633,COMPILE_STATUS:35713,LINK_STATUS:35714,
 BLEND:3042,STENCIL_TEST:2960,SCISSOR_TEST:3089,DEPTH_TEST:2929,CULL_FACE:2884,CW:2304,CCW:2305,
 FRAMEBUFFER:36160,FRAMEBUFFER_BINDING:36006,COLOR_ATTACHMENT0:36064,FRAMEBUFFER_COMPLETE:36053, RENDERBUFFER:36161, RGBA4:32854,
 RGBA:6408,UNSIGNED_BYTE:5121,UNSIGNED_SHORT:5123,FLOAT:5126,TRIANGLES:4,
 ONE:1,ZERO:0,SRC_ALPHA:770,ONE_MINUS_SRC_ALPHA:771,DST_COLOR:774,ONE_MINUS_DST_COLOR:775,
 SRC_COLOR:768,ONE_MINUS_SRC_COLOR:769,DST_ALPHA:772,ONE_MINUS_DST_ALPHA:773,FUNC_ADD:32774,
 TEXTURE_2D:3553,TEXTURE0:33984,TEXTURE1:33985,TEXTURE2:33986,
 TEXTURE_WRAP_S:10242,TEXTURE_WRAP_T:10243,TEXTURE_MAG_FILTER:10240,TEXTURE_MIN_FILTER:10241,
 CLAMP_TO_EDGE:33071,LINEAR:9729,NEAREST:9728,COLOR_BUFFER_BIT:16384,
 DEPTH_BUFFER_BIT:256,VIEWPORT:2978,NO_ERROR:0,
};
const width=640,height=900;let serial=0, fbo=null;
function serializable(a){if(ArrayBuffer.isView(a))return {view:a.constructor.name, data:Array.from(a)};return a;}
const gl=new Proxy({canvas:{width,height}},{
 get(target,key){
  if (key in target) return target[key];
  if (key in constants) return constants[key];
  if (/^[A-Z_0-9]+$/.test(String(key))) throw Error('Unknown GL enum '+key);
  return (...a)=>{
   if (key==='getExtension')return null;
   if (key==='getParameter') {
    if(a[0]===constants.FRAMEBUFFER_BINDING)return fbo;
    if(a[0]===constants.VIEWPORT)return new Int32Array([0,0,width,height]);
    throw Error('Unexpected queried parameter '+a[0]);
   }
   if (key==='getShaderInfoLog'||key==='getProgramInfoLog')return '';
   if (key==='getShaderParameter'||key==='getProgramParameter')return true;
   if (key==='getError')return 0;
   if (key==='checkFramebufferStatus')return constants.FRAMEBUFFER_COMPLETE;
   const result=/^(create| get| getAttribLocation| getUniformLocation)/.test(key.replace(/^get/,' get'))?{object:++serial}:null;
   if (key==='bindFramebuffer')fbo=a[1];
   cmds.push([key, a.map(serializable), result]);
   return result;
  };
 }
});
const win={}, sdkConsole={...console,log(...args){ if(args.some(v=>String(v).includes('dump exception')))throw Error('Legacy SDK reported '+args.join(' ')); console.log(...args); }}, ctx=vm.createContext({window:win,navigator:{userAgent:'node isolated software replay'},console:sdkConsole,
 ArrayBuffer,DataView,Float32Array,Float64Array,Uint8Array,Uint16Array,Uint32Array,Int32Array,Int16Array,Int8Array,
 setTimeout,clearTimeout},{codeGeneration:{strings:false,wasm:false}});
vm.runInContext(input(coreArg,2*1024*1024).toString('utf8'),ctx,{filename:'reviewed-local-legacy-core.js'});
const sdk=win.Live2D, mclass=win.Live2DModelWebGL;
if(!sdk||!mclass||win.Live2DCubismCore)throw Error('Legacy Cubism core missing');
sdk.init();
sdk.setGL(gl);
const j=JSON.parse(input(setting,1024*1024).toString('utf8'));
const file=input(bound(j.model,/^\.\.\/[a-zA-Z0-9_-]+\.moc$/,'.moc',root),8*1024*1024);
if (!file.subarray(0,3).equals(Buffer.from('moc'))) throw Error('Expected loose legacy MOC');
const m=mclass.loadModel(file.buffer.slice(file.byteOffset,file.byteOffset+file.byteLength));
const w=m.getCanvasWidth(), h=m.getCanvasHeight();
if (!(w>0&&h>0&&w<=4096&&h<=4096)) throw Error('Model canvas did not load');
if (!Array.isArray(j.textures)||j.textures.length<1||j.textures.length>16) throw Error('Unsupported texture slots');
const textureRoot=path.join(path.dirname(setting),'textures');
for(const [slot,ref] of j.textures.entries()){
 const file=bound(ref,/^textures\/[a-zA-Z0-9_-]+\.png$/,'.png',textureRoot);
 const texture=gl.createTexture();
 cmds.push(['uploadAtlas',[texture,file],null]);
 m.setTexture(slot,texture);
}
const q=.90*Math.min(width/w,height/h), mx=2*q/width,my=-2*q/height;
m.setMatrix(new Float32Array([mx,0,0,0,0,my,0,0,0,0,1,0,-mx*w/2,-my*h/2,0,1]));
// Optional test-only parameter change, not a recorded or original MTN motion.
if(turn!==0) m.setParamFloat('PARAM_ANGLE_X',turn);
m.update();m.draw();
const draws=cmds.filter(c=>c[0]==='drawElements'), buffers=cmds.filter(c=>c[0]==='bufferData');
if(!draws.length||!buffers.length)throw Error('Legacy SDK emitted no mesh');
fs.writeFileSync(outputArg,JSON.stringify({cmds,width,height,expectedAtlases:j.textures.length}),{mode:0o600,flag:'wx'});
const sdkVersion=typeof sdk.getVersion==='function'?sdk.getVersion():null;
console.log(JSON.stringify({canvas:[w,h],sdkVersion,draws:draws.length,buffers:buffers.length,testParameter:turn}));
