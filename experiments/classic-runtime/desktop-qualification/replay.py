#!/usr/bin/env python3
"""Local qualification only: replay the exact inspected legacy SDK's GLES trace."""
import ctypes as C
import json
import sys
from pathlib import Path
from PIL import Image

ptr, I, U, F = C.c_void_p, C.c_int, C.c_uint, C.c_float
egl=C.CDLL('libEGL.so.1'); gl=C.CDLL('libGLESv2.so.2')

def fn(lib, name, restype, *argtypes):
    f=getattr(lib,name);f.restype=restype;f.argtypes=argtypes;return f
def attrs(*values): return (I*len(values))(*values)

if len(sys.argv)!=4:
    raise SystemExit('Usage: python3 replay.py OUTFIT_ROOT PRIVATE_TRACE.json NEW_FRAME.png')
outfit,trace_path,output_path=map(Path,sys.argv[1:])
outfit=outfit.resolve(strict=True)
if not outfit.is_dir() or not trace_path.is_file() or trace_path.stat().st_size>32*1024*1024:
    raise ValueError('Expected a scoped outfit and local trace')
trace=json.loads(trace_path.read_text())
W,H=trace['width'],trace['height']
if (W,H)!=(640,900) or not 1<=trace['expectedAtlases']<=16 or len(trace['cmds'])>100000:
    raise ValueError('Unknown local trace bounds')
display=fn(egl,'eglGetPlatformDisplay',ptr,U,ptr,ptr)(0x31dd,None,None)
assert display, 'No surfaceless EGL display'
major,minor=I(),I()
assert fn(egl,'eglInitialize',U,ptr,ptr,ptr)(display,C.byref(major),C.byref(minor)), 'EGL initialize failed'
assert fn(egl,'eglBindAPI',U,U)(0x30a0)
config,count=ptr(),I()
assert fn(egl,'eglChooseConfig',U,ptr,ptr,ptr,I,ptr)(display,attrs(
    0x3033,1,0x3040,4,0x3024,8,0x3023,8,0x3022,8,0x3021,8,0x3038),C.byref(config),1,C.byref(count))
assert count.value == 1
surface=fn(egl,'eglCreatePbufferSurface',ptr,ptr,ptr,ptr)(display,config,attrs(0x3057,W,0x3056,H,0x3038))
context=fn(egl,'eglCreateContext',ptr,ptr,ptr,ptr,ptr)(display,config,None,attrs(0x3098,2,0x3038))
assert surface and context, 'No GLES pbuffer/context'
assert fn(egl,'eglMakeCurrent',U,ptr,ptr,ptr,ptr)(display,surface,surface,context)
gl_error=fn(gl,'glGetError',U)
gl_string=fn(gl,'glGetString',C.c_char_p,U)
gl_read=fn(gl,'glReadPixels',None,I,I,I,I,U,U,ptr)
fn(gl,'glViewport',None,I,I,I,I)(0,0,W,H)
fn(gl,'glClearColor',None,F,F,F,F)(0,0,0,0)
fn(gl,'glClear',None,U)(16384)
G={}
gltypes={ 'bindFramebuffer':[U,U], 'bindRenderbuffer':[U,U], 'renderbufferStorage':[U,U,I,I],
 'framebufferRenderbuffer':[U,U,U,U], 'framebufferTexture2D':[U,U,U,U,I],
 'texParameteri':[U,U,I], 'bindTexture':[U,U], 'compileShader':[U], 'attachShader':[U,U],
 'linkProgram':[U], 'disable':[U], 'frontFace':[U], 'enable':[U],
 'colorMask':[C.c_ubyte]*4, 'bindBuffer':[U,U], 'useProgram':[U],
 'enableVertexAttribArray':[U], 'vertexAttribPointer':[U,I,U,C.c_ubyte,I,ptr],
 'activeTexture':[U], 'uniform1i':[I,I], 'uniform4f':[I,F,F,F,F],
 'blendEquationSeparate':[U,U], 'blendFuncSeparate':[U,U,U,U], 'drawElements':[U,I,U,ptr],
 'clearColor':[F]*4, 'clear':[U], 'viewport':[I]*4 }
for name,types in gltypes.items():
    G[name]=fn(gl,'gl'+name[0].upper()+name[1:],None,*types)
GLuints={'Texture','Buffer','Framebuffer','Renderbuffer'}
generated={n:fn(gl,'glGen'+n+'s',None,I,ptr) for n in GLuints}
gl_image=fn(gl,'glTexImage2D',None,U,I,I,I,I,I,U,U,ptr)
gl_source=fn(gl,'glShaderSource',None,U,I,ptr,ptr)
gl_buffer=fn(gl,'glBufferData',None,U,C.c_ssize_t,ptr,U)
gl_uniform=fn(gl,'glUniformMatrix4fv',None,I,I,C.c_ubyte,ptr)
gl_shader=fn(gl,'glCreateShader',U,U)
gl_program=fn(gl,'glCreateProgram',U)
query={name:fn(gl,'gl'+name[0].upper()+name[1:],I,U,C.c_char_p)
       for name in ('getUniformLocation','getAttribLocation')}
ctypes_by_view={'Float32Array':F,'Uint16Array':C.c_ushort,'Int16Array':C.c_short,
                'Uint8Array':C.c_ubyte, 'Int8Array':C.c_byte, 'Uint32Array':U, 'Int32Array':I}
def arr(a):
    typ=ctypes_by_view[a['view']]
    if len(a['data'])>524288: raise ValueError('Unsupported submitted buffer')
    return (typ*len(a['data']))(*a['data'])
def assert_compile(status_fn, log_fn, obj, flag):
    status=I()
    fn(gl,status_fn,None,U,U,ptr)(obj,flag,C.byref(status))
    if status.value: return
    buf=C.create_string_buffer(2048)
    fn(gl,log_fn,None,U,I,ptr,ptr)(obj,len(buf),None,buf)
    raise RuntimeError(buf.value.decode('utf-8',errors='replace'))

def run(bare_atlases=False):
    fn(gl,'glClear',None,U)(16384)
    obj={}
    draws=0
    atlases=0
    bound_buffers={}
    element_sizes={}
    for index,(n,raw,r) in enumerate(trace['cmds']):
        a=[obj[x['object']] if isinstance(x,dict) and 'object' in x else x for x in raw]
        a=[0 if x is None else x for x in a]
        answer=None
        if n.startswith('create') and n[6:] in generated:
            target=U();generated[n[6:]](1,C.byref(target));answer=target.value
        elif n=='createShader': answer=gl_shader(*a)
        elif n=='createProgram': answer=gl_program()
        elif n in query: answer=query[n](a[0],a[1].encode())
        elif n=='shaderSource':
            source=C.c_char_p(a[1].encode())
            gl_source(a[0],1,C.byref(source),None)
        elif n=='texImage2D':
            if raw[-1] is not None or not 0<a[3]<=4096 or not 0<a[4]<=4096:
                raise ValueError('Unexpected framebuffer storage command')
            gl_image(*a)
        elif n=='uploadAtlas':
            image_path=Path(a[1]).resolve(strict=True)
            if not image_path.is_relative_to(outfit) or image_path.parent.name!='textures':
                raise ValueError('Atlas outside the selected input')
            if not image_path.is_file() or image_path.stat().st_size>12*1024*1024:
                raise ValueError('Unexpected atlas size')
            with Image.open(image_path) as atlas:
                if atlas.format!='PNG' or not (0<atlas.width<=4096 and 0<atlas.height<=4096):
                    raise ValueError('Unsupported authorized atlas')
                base=atlas.convert('RGBA')
                if bare_atlases:
                    base=Image.new('RGBA',base.size,(0,0,0,0))
                # WebGL uploads this historical pack with premultiplied texture alpha.
                data=(C.c_ubyte*(base.width*base.height*4)).from_buffer_copy(base.transpose(Image.Transpose.FLIP_TOP_BOTTOM).convert('RGBa').tobytes())
                G['bindTexture'](3553,a[0]);gl_image(3553,0,6408,base.width,base.height,0,6408,5121,data)
                for p,v in ((10240,9729),(10241,9729),(10242,33071),(10243,33071)):
                    G['texParameteri'](3553,p,v)
                atlases+=1
        elif n=='uniformMatrix4fv':
            if len(a[2]['data'])!=16: raise ValueError('Invalid transform')
            gl_uniform(a[0],1,a[1],arr(a[2]))
        elif n=='bufferData':
            buffer=arr(a[1]);gl_buffer(a[0],C.sizeof(buffer),buffer,a[2])
            if a[0]==34963: element_sizes[bound_buffers.get(34963)]=C.sizeof(buffer)
        elif n in G:
            if n=='bindBuffer': bound_buffers[a[0]]=a[1]
            if n=='vertexAttribPointer' and (a[-1]!=0 or not bound_buffers.get(34962)):
                raise ValueError('Only zero-offset bound-buffer attributes are supported')
            if n=='drawElements' and (a[-1]!=0 or a[2]!=5123 or
                    not 0<2*a[1]<=element_sizes.get(bound_buffers.get(34963),0)):
                raise ValueError('Only checked indices in a bound buffer are supported')
            G[n](*a)
            if n=='compileShader': assert_compile('glGetShaderiv','glGetShaderInfoLog',a[0],35713)
            if n=='linkProgram': assert_compile('glGetProgramiv','glGetProgramInfoLog',a[0],35714)
            if n=='drawElements': draws+=1
        else: raise RuntimeError('Unexpected WebGL operation '+n)
        if r is not None:
            assert answer is not None
            obj[r['object']]=answer
        error=gl_error()
        if error: raise RuntimeError(f'GLES error {error:#x}, op {index}: {n}')
    data=(C.c_ubyte*(W*H*4))()
    gl_read(0,0,W,H,6408,5121,data)
    assert not gl_error()
    img=Image.frombytes('RGBa',(W,H),bytes(data)).transpose(Image.Transpose.FLIP_TOP_BOTTOM).convert('RGBA')
    # The GPU pbuffer stores premultiplied pixels; convert back for the private PNG.
    coverage=W*H-img.getchannel('A').histogram()[0]
    return img,coverage,draws,atlases

result,coverage,draws,atlases=run()
blank,bg,draw2,tex2=run(True)
assert coverage>30000 and bg==0 and draws==draw2 and atlases==tex2==trace['expectedAtlases']
# Preserve the program's exact RGB output, while making alpha display correctly on review.
with output_path.open('xb') as output: result.save(output,format='PNG')
print(json.dumps({'mesa': gl_string(0x1f01).decode(), 'context':gl_string(0x1f02).decode(),
    'frame_size':[W,H], 'legacy_indexed_draws':draws,'original_atlases':atlases,
    'nontransparent_pixels':coverage,'clear_atlas_control_pixels':bg,
    'frame_bounds':result.getbbox()}))
