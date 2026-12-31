package org.mimikko.launcher.companion;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Proxy;
import javax.microedition.khronos.egl.*;
import javax.microedition.khronos.opengles.GL10;

/** Single synthetic GL owner only. Stop at the first error, never clear and carry on. */
final class PlacementGlTrace {
    static volatile String fault = "none";
    static int frame, width=400, height=560, eglWidth, eglHeight;
    private static GL10 driver;
    private static EGL10 egl;
    private static EGLContext owner;
    private static EGLSurface draw;

    static GL10 wrap(GL10 gl) {
        driver=gl;
        egl=(EGL10)EGLContext.getEGL();
        owner=egl.eglGetCurrentContext();
        draw=egl.eglGetCurrentSurface(EGL10.EGL_DRAW);
        return (GL10)Proxy.newProxyInstance(PlacementGlTrace.class.getClassLoader(),
                new Class<?>[]{GL10.class}, (proxy, method, args)->{
                    String op=method.getName();
                    if (!op.equals("glGetError")) check("before "+op);
                    Object result;
                    try { result=method.invoke(gl,args); }
                    catch(InvocationTargetException failure) { throw failure.getCause(); }
                    if(op.equals("glGetError")){
                        if(((Integer)result)!=GL10.GL_NO_ERROR) fail("existing "+op,(Integer)result);
                    } else check("after "+op);
                    return result;
                });
    }
    static void frame(int w,int h){
        frame++; width=w; height=h; check("before drawPose");
    }
    static void checkpoint(String stage){ check(stage); }
    private static void check(String op){
        int err=driver.glGetError();
        if(err!=GL10.GL_NO_ERROR)fail(op,err);
    }
    private static void fail(String op,int err){
        if(fault.equals("none")){
            boolean ctx=owner.equals(egl.eglGetCurrentContext());
            boolean surface=draw.equals(egl.eglGetCurrentSurface(EGL10.EGL_DRAW));
            fault=op+" error "+err+" frame "+frame+" view "+width+"x"+height
                    +" buffer "+eglWidth+"x"+eglHeight+" context "+ctx+" surface "+surface;
        }
        throw new IllegalStateException("synthetic first GL error");
    }
}
