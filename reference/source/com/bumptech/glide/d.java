package com.bumptech.glide;

import android.app.Activity;
import android.content.ComponentCallbacks2;
import android.content.ContentResolver;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentActivity;
import android.util.Log;
import android.view.View;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.load.resource.bitmap.aa;
import com.bumptech.glide.load.resource.bitmap.n;
import com.bumptech.glide.load.resource.bitmap.u;
import com.bumptech.glide.load.resource.bitmap.w;
import com.bumptech.glide.load.resource.bitmap.y;
import def.li;
import def.ly;
import def.mi;
import def.ml;
import def.ng;
import def.nn;
import def.np;
import def.nq;
import def.nr;
import def.ns;
import def.nt;
import def.nu;
import def.nv;
import def.nw;
import def.oa;
import def.oi;
import def.oj;
import def.ok;
import def.ol;
import def.om;
import def.on;
import def.op;
import def.oq;
import def.or;
import def.os;
import def.ot;
import def.ow;
import def.pc;
import def.pd;
import def.pe;
import def.pg;
import def.pi;
import def.pj;
import def.pn;
import def.pp;
import def.pq;
import def.pr;
import def.ps;
import def.pt;
import def.pz;
import def.qb;
import def.qr;
import def.qw;
import def.rx;
import def.rz;
import java.io.File;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* compiled from: Glide.java */
/* loaded from: classes.dex */
public class d implements ComponentCallbacks2 {
    private static final String TAG = "Glide";
    private static final String auk = "image_manager_disk_cache";
    private static volatile d aul;
    private static volatile boolean aum;
    private final com.bumptech.glide.load.engine.i aun;
    private final ml auo;
    private final ng aup;
    private final nn auq;
    private final f aur;
    private final j aus;
    private final mi aut;
    private final com.bumptech.glide.manager.k auu;
    private final com.bumptech.glide.manager.d auv;
    private final List<l> auw = new ArrayList();
    private MemoryCategory aux = MemoryCategory.NORMAL;

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
    }

    @Nullable
    public static File aY(@NonNull Context context) {
        return r(context, "image_manager_disk_cache");
    }

    @Nullable
    public static File r(@NonNull Context context, @NonNull String str) {
        File cacheDir = context.getCacheDir();
        if (cacheDir != null) {
            File file = new File(cacheDir, str);
            if (file.mkdirs() || (file.exists() && file.isDirectory())) {
                return file;
            }
            return null;
        }
        if (Log.isLoggable(TAG, 6)) {
            Log.e(TAG, "default disk cache dir is null");
        }
        return null;
    }

    @NonNull
    public static d aZ(@NonNull Context context) {
        if (aul == null) {
            synchronized (d.class) {
                if (aul == null) {
                    ba(context);
                }
            }
        }
        return aul;
    }

    private static void ba(@NonNull Context context) {
        if (aum) {
            throw new IllegalStateException("You cannot call Glide.get() in registerComponents(), use the provided Glide instance instead");
        }
        aum = true;
        bb(context);
        aum = false;
    }

    @VisibleForTesting
    @Deprecated
    public static synchronized void a(d dVar) {
        synchronized (d.class) {
            if (aul != null) {
                tearDown();
            }
            aul = dVar;
        }
    }

    @VisibleForTesting
    public static synchronized void a(@NonNull Context context, @NonNull e eVar) {
        synchronized (d.class) {
            if (aul != null) {
                tearDown();
            }
            b(context, eVar);
        }
    }

    @VisibleForTesting
    public static synchronized void tearDown() {
        synchronized (d.class) {
            if (aul != null) {
                aul.getContext().getApplicationContext().unregisterComponentCallbacks(aul);
                aul.aun.shutdown();
            }
            aul = null;
        }
    }

    private static void bb(@NonNull Context context) {
        b(context, new e());
    }

    private static void b(@NonNull Context context, @NonNull e eVar) {
        Context applicationContext = context.getApplicationContext();
        b vG = vG();
        List<pz> emptyList = Collections.emptyList();
        if (vG == null || vG.zZ()) {
            emptyList = new qb(applicationContext).Aa();
        }
        if (vG != null && !vG.vD().isEmpty()) {
            Set<Class<?>> vD = vG.vD();
            Iterator<pz> it = emptyList.iterator();
            while (it.hasNext()) {
                pz next = it.next();
                if (vD.contains(next.getClass())) {
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "AppGlideModule excludes manifest GlideModule: " + next);
                    }
                    it.remove();
                }
            }
        }
        if (Log.isLoggable(TAG, 3)) {
            Iterator<pz> it2 = emptyList.iterator();
            while (it2.hasNext()) {
                Log.d(TAG, "Discovered GlideModule from manifest: " + it2.next().getClass());
            }
        }
        eVar.a(vG != null ? vG.vE() : null);
        Iterator<pz> it3 = emptyList.iterator();
        while (it3.hasNext()) {
            it3.next().c(applicationContext, eVar);
        }
        if (vG != null) {
            vG.c(applicationContext, eVar);
        }
        d be = eVar.be(applicationContext);
        Iterator<pz> it4 = emptyList.iterator();
        while (it4.hasNext()) {
            it4.next().a(applicationContext, be, be.aus);
        }
        if (vG != null) {
            vG.a(applicationContext, be, be.aus);
        }
        applicationContext.registerComponentCallbacks(be);
        aul = be;
    }

    @Nullable
    private static b vG() {
        try {
            return (b) Class.forName("com.bumptech.glide.GeneratedAppGlideModuleImpl").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (ClassNotFoundException unused) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Failed to find GeneratedAppGlideModule. You should include an annotationProcessor compile dependency on com.github.bumptech.glide:compiler in your application and a @GlideModule annotated AppGlideModule implementation or LibraryGlideModules will be silently ignored");
            }
            return null;
        } catch (IllegalAccessException e) {
            c(e);
            return null;
        } catch (InstantiationException e2) {
            c(e2);
            return null;
        } catch (NoSuchMethodException e3) {
            c(e3);
            return null;
        } catch (InvocationTargetException e4) {
            c(e4);
            return null;
        }
    }

    private static void c(Exception exc) {
        throw new IllegalStateException("GeneratedAppGlideModuleImpl is implemented incorrectly. If you've manually implemented this class, remove your implementation. The Annotation processor will generate a correct implementation.", exc);
    }

    d(@NonNull Context context, @NonNull com.bumptech.glide.load.engine.i iVar, @NonNull ng ngVar, @NonNull ml mlVar, @NonNull mi miVar, @NonNull com.bumptech.glide.manager.k kVar, @NonNull com.bumptech.glide.manager.d dVar, int i, @NonNull com.bumptech.glide.request.g gVar, @NonNull Map<Class<?>, m<?, ?>> map) {
        this.aun = iVar;
        this.auo = mlVar;
        this.aut = miVar;
        this.aup = ngVar;
        this.auu = kVar;
        this.auv = dVar;
        this.auq = new nn(ngVar, mlVar, (DecodeFormat) gVar.xm().a(n.aFe));
        Resources resources = context.getResources();
        this.aus = new j();
        this.aus.a(new com.bumptech.glide.load.resource.bitmap.m());
        n nVar = new n(this.aus.vS(), resources.getDisplayMetrics(), mlVar, miVar);
        pg pgVar = new pg(context, this.aus.vS(), mlVar, miVar);
        com.bumptech.glide.load.h<ParcelFileDescriptor, Bitmap> c = aa.c(mlVar);
        com.bumptech.glide.load.resource.bitmap.i iVar2 = new com.bumptech.glide.load.resource.bitmap.i(nVar);
        w wVar = new w(nVar, miVar);
        pc pcVar = new pc(context);
        oi.c cVar = new oi.c(resources);
        oi.d dVar2 = new oi.d(resources);
        oi.b bVar = new oi.b(resources);
        oi.a aVar = new oi.a(resources);
        com.bumptech.glide.load.resource.bitmap.e eVar = new com.bumptech.glide.load.resource.bitmap.e(miVar);
        pq pqVar = new pq();
        pt ptVar = new pt();
        ContentResolver contentResolver = context.getContentResolver();
        this.aus.b(ByteBuffer.class, new ns()).b(InputStream.class, new oj(miVar)).a(j.auZ, ByteBuffer.class, Bitmap.class, iVar2).a(j.auZ, InputStream.class, Bitmap.class, wVar).a(j.auZ, ParcelFileDescriptor.class, Bitmap.class, c).a(j.auZ, AssetFileDescriptor.class, Bitmap.class, aa.b(mlVar)).a(Bitmap.class, Bitmap.class, ol.a.zb()).a(j.auZ, Bitmap.class, Bitmap.class, new y()).b(Bitmap.class, (com.bumptech.glide.load.i) eVar).a(j.ava, ByteBuffer.class, BitmapDrawable.class, new com.bumptech.glide.load.resource.bitmap.a(resources, iVar2)).a(j.ava, InputStream.class, BitmapDrawable.class, new com.bumptech.glide.load.resource.bitmap.a(resources, wVar)).a(j.ava, ParcelFileDescriptor.class, BitmapDrawable.class, new com.bumptech.glide.load.resource.bitmap.a(resources, c)).b(BitmapDrawable.class, (com.bumptech.glide.load.i) new com.bumptech.glide.load.resource.bitmap.b(mlVar, eVar)).a(j.auY, InputStream.class, pi.class, new pp(this.aus.vS(), pgVar, miVar)).a(j.auY, ByteBuffer.class, pi.class, pgVar).b(pi.class, (com.bumptech.glide.load.i) new pj()).a(li.class, li.class, ol.a.zb()).a(j.auZ, li.class, Bitmap.class, new pn(mlVar)).a(Uri.class, Drawable.class, pcVar).a(Uri.class, Bitmap.class, new u(pcVar, mlVar)).a(new ow.a()).a(File.class, ByteBuffer.class, new nt.b()).a(File.class, InputStream.class, new nv.e()).a(File.class, File.class, new pe()).a(File.class, ParcelFileDescriptor.class, new nv.b()).a(File.class, File.class, ol.a.zb()).a(new ly.a(miVar)).a(Integer.TYPE, InputStream.class, cVar).a(Integer.TYPE, ParcelFileDescriptor.class, bVar).a(Integer.class, InputStream.class, cVar).a(Integer.class, ParcelFileDescriptor.class, bVar).a(Integer.class, Uri.class, dVar2).a(Integer.TYPE, AssetFileDescriptor.class, aVar).a(Integer.class, AssetFileDescriptor.class, aVar).a(Integer.TYPE, Uri.class, dVar2).a(String.class, InputStream.class, new nu.c()).a(Uri.class, InputStream.class, new nu.c()).a(String.class, InputStream.class, new ok.c()).a(String.class, ParcelFileDescriptor.class, new ok.b()).a(String.class, AssetFileDescriptor.class, new ok.a()).a(Uri.class, InputStream.class, new oq.a()).a(Uri.class, InputStream.class, new nq.c(context.getAssets())).a(Uri.class, ParcelFileDescriptor.class, new nq.b(context.getAssets())).a(Uri.class, InputStream.class, new or.a(context)).a(Uri.class, InputStream.class, new os.a(context)).a(Uri.class, InputStream.class, new om.d(contentResolver)).a(Uri.class, ParcelFileDescriptor.class, new om.b(contentResolver)).a(Uri.class, AssetFileDescriptor.class, new om.a(contentResolver)).a(Uri.class, InputStream.class, new on.a()).a(URL.class, InputStream.class, new ot.a()).a(Uri.class, File.class, new oa.a(context)).a(nw.class, InputStream.class, new op.a()).a(byte[].class, ByteBuffer.class, new nr.a()).a(byte[].class, InputStream.class, new nr.d()).a(Uri.class, Uri.class, ol.a.zb()).a(Drawable.class, Drawable.class, ol.a.zb()).a(Drawable.class, Drawable.class, new pd()).a(Bitmap.class, BitmapDrawable.class, new pr(resources)).a(Bitmap.class, byte[].class, pqVar).a(Drawable.class, byte[].class, new ps(mlVar, pqVar, ptVar)).a(pi.class, byte[].class, ptVar);
        this.aur = new f(context, miVar, this.aus, new qr(), gVar, map, iVar, i);
    }

    @NonNull
    public ml vH() {
        return this.auo;
    }

    @NonNull
    public mi vI() {
        return this.aut;
    }

    @NonNull
    public Context getContext() {
        return this.aur.getBaseContext();
    }

    com.bumptech.glide.manager.d vJ() {
        return this.auv;
    }

    @NonNull
    f vK() {
        return this.aur;
    }

    public void a(@NonNull np.a... aVarArr) {
        this.auq.b(aVarArr);
    }

    public void vL() {
        rz.BF();
        this.aup.vL();
        this.auo.vL();
        this.aut.vL();
    }

    public void cg(int i) {
        rz.BF();
        this.aup.cg(i);
        this.auo.cg(i);
        this.aut.cg(i);
    }

    public void vM() {
        rz.BG();
        this.aun.vM();
    }

    @NonNull
    public com.bumptech.glide.manager.k vN() {
        return this.auu;
    }

    @NonNull
    public MemoryCategory a(@NonNull MemoryCategory memoryCategory) {
        rz.BF();
        this.aup.ac(memoryCategory.getMultiplier());
        this.auo.ac(memoryCategory.getMultiplier());
        MemoryCategory memoryCategory2 = this.aux;
        this.aux = memoryCategory;
        return memoryCategory2;
    }

    @NonNull
    private static com.bumptech.glide.manager.k bc(@Nullable Context context) {
        rx.checkNotNull(context, "You cannot start a load on a not yet attached View or a Fragment where getActivity() returns null (which usually occurs when getActivity() is called before the Fragment is attached or after the Fragment is destroyed).");
        return aZ(context).vN();
    }

    @NonNull
    public static l bd(@NonNull Context context) {
        return bc(context).bh(context);
    }

    @NonNull
    public static l e(@NonNull Activity activity) {
        return bc(activity).g(activity);
    }

    @NonNull
    public static l a(@NonNull FragmentActivity fragmentActivity) {
        return bc(fragmentActivity).b(fragmentActivity);
    }

    @NonNull
    public static l a(@NonNull Fragment fragment) {
        return bc(fragment.getActivity()).b(fragment);
    }

    @NonNull
    @Deprecated
    public static l a(@NonNull android.app.Fragment fragment) {
        return bc(fragment.getActivity()).d(fragment);
    }

    @NonNull
    public static l W(@NonNull View view) {
        return bc(view.getContext()).Y(view);
    }

    @NonNull
    public j vO() {
        return this.aus;
    }

    boolean a(@NonNull qw<?> qwVar) {
        synchronized (this.auw) {
            Iterator<l> it = this.auw.iterator();
            while (it.hasNext()) {
                if (it.next().f(qwVar)) {
                    return true;
                }
            }
            return false;
        }
    }

    void a(l lVar) {
        synchronized (this.auw) {
            if (this.auw.contains(lVar)) {
                throw new IllegalStateException("Cannot register already registered manager");
            }
            this.auw.add(lVar);
        }
    }

    void b(l lVar) {
        synchronized (this.auw) {
            if (!this.auw.contains(lVar)) {
                throw new IllegalStateException("Cannot unregister not yet registered manager");
            }
            this.auw.remove(lVar);
        }
    }

    @Override // android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        cg(i);
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
        vL();
    }
}
