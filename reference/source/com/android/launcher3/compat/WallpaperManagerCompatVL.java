package com.android.launcher3.compat;

import android.app.WallpaperInfo;
import android.app.WallpaperManager;
import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.PermissionInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapRegionDecoder;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.ParcelFileDescriptor;
import android.support.annotation.Nullable;
import android.support.v7.graphics.Palette;
import android.util.Log;
import android.util.Pair;
import com.android.launcher3.bf;
import com.android.launcher3.compat.z;
import def.bjm;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;

/* loaded from: classes.dex */
public class WallpaperManagerCompatVL extends z {
    private static final String TAG = "WMCompatVL";
    private static final String Td = "1,";
    private static final String Te = "wallpaper_parsed_colors";
    private static final String Tf = "com.android.launcher3.compat.WallpaperManagerCompatVL.EXTRACTION_COMPLETE";
    private y Tg;
    private final Context mContext;
    private final ArrayList<z.a> mListeners = new ArrayList<>();

    WallpaperManagerCompatVL(Context context) {
        int i;
        this.mContext = context;
        String string = bf.af(this.mContext).getString(Te, "");
        if (string.startsWith(Td)) {
            Pair<Integer, y> aI = aI(string);
            i = ((Integer) aI.first).intValue();
            this.Tg = (y) aI.second;
        } else {
            i = -1;
        }
        if (i == -1 || i != ar(context)) {
            pd();
        }
        context.registerReceiver(new BroadcastReceiver() { // from class: com.android.launcher3.compat.WallpaperManagerCompatVL.1
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                WallpaperManagerCompatVL.this.pd();
            }
        }, new IntentFilter("android.intent.action.WALLPAPER_CHANGED"));
        String str = null;
        try {
            for (PermissionInfo permissionInfo : context.getPackageManager().getPackageInfo(context.getPackageName(), 4096).permissions) {
                if ((permissionInfo.protectionLevel & 2) != 0) {
                    str = permissionInfo.name;
                }
            }
        } catch (PackageManager.NameNotFoundException e) {
            Log.d(TAG, "Unable to get permission info", e);
        }
        this.mContext.registerReceiver(new BroadcastReceiver() { // from class: com.android.launcher3.compat.WallpaperManagerCompatVL.2
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                WallpaperManagerCompatVL.this.aH(intent.getStringExtra(WallpaperManagerCompatVL.Te));
            }
        }, new IntentFilter(Tf), str, new Handler());
    }

    @Override // com.android.launcher3.compat.z
    @Nullable
    public y aX(int i) {
        if (i == 1) {
            return this.Tg;
        }
        return null;
    }

    @Override // com.android.launcher3.compat.z
    public void a(z.a aVar) {
        this.mListeners.add(aVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pd() {
        JobInfo build = new JobInfo.Builder(2, new ComponentName(this.mContext, (Class<?>) ColorExtractionService.class)).setMinimumLatency(0L).build();
        JobScheduler jobScheduler = (JobScheduler) this.mContext.getSystemService("jobscheduler");
        if (jobScheduler != null) {
            jobScheduler.schedule(build);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aH(String str) {
        bf.af(this.mContext).edit().putString(Te, str).apply();
        this.Tg = (y) aI(str).second;
        Iterator<z.a> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().a(this.Tg, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int ar(Context context) {
        if (bf.Js) {
            return ((WallpaperManager) context.getSystemService(WallpaperManager.class)).getWallpaperId(1);
        }
        return -1;
    }

    private static Pair<Integer, y> aI(String str) {
        String[] split = str.split(",");
        Integer valueOf = Integer.valueOf(Integer.parseInt(split[1]));
        if (split.length == 2) {
            return Pair.create(valueOf, null);
        }
        return Pair.create(valueOf, new y(split.length > 2 ? Integer.parseInt(split[2]) : 0, split.length > 3 ? Integer.parseInt(split[3]) : 0, split.length > 4 ? Integer.parseInt(split[4]) : 0, 0));
    }

    public static class ColorExtractionService extends JobService implements Runnable {
        private static final int Ti = 12544;
        private HandlerThread Tj;
        private Handler xu;

        @Override // android.app.Service
        public void onCreate() {
            super.onCreate();
            this.Tj = new HandlerThread("ColorExtractionService");
            this.Tj.start();
            this.xu = new Handler(this.Tj.getLooper());
        }

        @Override // android.app.Service
        public void onDestroy() {
            super.onDestroy();
            this.Tj.quit();
        }

        @Override // android.app.job.JobService
        public boolean onStartJob(JobParameters jobParameters) {
            this.xu.post(this);
            return true;
        }

        @Override // android.app.job.JobService
        public boolean onStopJob(JobParameters jobParameters) {
            this.xu.removeCallbacksAndMessages(null);
            return true;
        }

        /* JADX WARN: Removed duplicated region for block: B:11:0x0122  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x00b8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:59:0x0098  */
        /* JADX WARN: Removed duplicated region for block: B:5:0x00c9  */
        /* JADX WARN: Removed duplicated region for block: B:71:? A[Catch: Exception -> 0x00a8, SYNTHETIC, TRY_LEAVE, TryCatch #7 {Exception -> 0x00a8, blocks: (B:64:0x009a, B:60:0x00a4, B:69:0x00a0, B:61:0x00a7), top: B:57:0x0096, inners: #4 }] */
        @Override // java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void run() {
            Bitmap bitmap;
            Drawable drawable;
            Bitmap bitmap2;
            Throwable th;
            Throwable th2;
            Throwable th3;
            Bitmap bitmap3;
            int ar = WallpaperManagerCompatVL.ar(this);
            WallpaperManager wallpaperManager = WallpaperManager.getInstance(this);
            WallpaperInfo wallpaperInfo = wallpaperManager.getWallpaperInfo();
            if (wallpaperInfo != null) {
                drawable = wallpaperInfo.loadThumbnail(getPackageManager());
                bitmap = null;
            } else {
                if (bf.Js) {
                    try {
                        ParcelFileDescriptor wallpaperFile = wallpaperManager.getWallpaperFile(1);
                        try {
                            BitmapRegionDecoder newInstance = BitmapRegionDecoder.newInstance(wallpaperFile.getFileDescriptor(), false);
                            int width = newInstance.getWidth() * newInstance.getHeight();
                            BitmapFactory.Options options = new BitmapFactory.Options();
                            if (width > Ti) {
                                double d = width;
                                Double.isNaN(d);
                                options.inSampleSize = (int) Math.pow(2.0d, Math.floor(Math.log(d / 12544.0d) / (Math.log(2.0d) * 2.0d)));
                            }
                            bitmap = newInstance.decodeRegion(new Rect(0, 0, newInstance.getWidth(), newInstance.getHeight()), options);
                            try {
                                newInstance.recycle();
                                if (wallpaperFile != null) {
                                    try {
                                        wallpaperFile.close();
                                    } catch (Exception e) {
                                        e = e;
                                        bitmap2 = bitmap;
                                        bjm.e(WallpaperManagerCompatVL.TAG, "Fetching partial bitmap failed, trying old method", e);
                                        bitmap = bitmap2;
                                        if (bitmap == null) {
                                        }
                                        drawable = null;
                                        if (drawable != null) {
                                        }
                                        String str = WallpaperManagerCompatVL.Td + ar;
                                        if (bitmap != null) {
                                        }
                                        sendBroadcast(new Intent(WallpaperManagerCompatVL.Tf).setPackage(getPackageName()).putExtra(WallpaperManagerCompatVL.Te, str));
                                    }
                                }
                            } catch (Throwable th4) {
                                bitmap3 = bitmap;
                                th3 = th4;
                                try {
                                    throw th3;
                                } catch (Throwable th5) {
                                    th = th5;
                                    bitmap2 = bitmap3;
                                    th2 = th3;
                                    th = th;
                                    if (wallpaperFile == null) {
                                        throw th;
                                    }
                                    if (th2 == null) {
                                        wallpaperFile.close();
                                        throw th;
                                    }
                                    try {
                                        wallpaperFile.close();
                                        throw th;
                                    } catch (Throwable th6) {
                                        th2.addSuppressed(th6);
                                        throw th;
                                    }
                                    e = e;
                                    bjm.e(WallpaperManagerCompatVL.TAG, "Fetching partial bitmap failed, trying old method", e);
                                    bitmap = bitmap2;
                                    if (bitmap == null) {
                                    }
                                    drawable = null;
                                    if (drawable != null) {
                                    }
                                    String str2 = WallpaperManagerCompatVL.Td + ar;
                                    if (bitmap != null) {
                                    }
                                    sendBroadcast(new Intent(WallpaperManagerCompatVL.Tf).setPackage(getPackageName()).putExtra(WallpaperManagerCompatVL.Te, str2));
                                }
                            }
                        } catch (Throwable th7) {
                            th = th7;
                            th2 = null;
                            bitmap2 = null;
                            if (wallpaperFile == null) {
                            }
                        }
                    } catch (Exception e2) {
                        e = e2;
                        bitmap2 = null;
                    }
                } else {
                    bitmap = null;
                }
                if (bitmap == null) {
                    try {
                        drawable = wallpaperManager.getDrawable();
                    } catch (Exception e3) {
                        bjm.e(WallpaperManagerCompatVL.TAG, "WallpaperManager can not getDrawable", e3);
                    }
                }
                drawable = null;
            }
            if (drawable != null) {
                int intrinsicWidth = drawable.getIntrinsicWidth() * drawable.getIntrinsicHeight();
                double d2 = 1.0d;
                if (intrinsicWidth > Ti) {
                    double d3 = intrinsicWidth;
                    Double.isNaN(d3);
                    d2 = Math.sqrt(12544.0d / d3);
                }
                double intrinsicWidth2 = drawable.getIntrinsicWidth();
                Double.isNaN(intrinsicWidth2);
                double intrinsicHeight = drawable.getIntrinsicHeight();
                Double.isNaN(intrinsicHeight);
                bitmap = Bitmap.createBitmap((int) (intrinsicWidth2 * d2), (int) (intrinsicHeight * d2), Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmap);
                drawable.setBounds(0, 0, bitmap.getWidth(), bitmap.getHeight());
                drawable.draw(canvas);
            }
            String str22 = WallpaperManagerCompatVL.Td + ar;
            if (bitmap != null) {
                Palette generate = Palette.from(bitmap).generate();
                bitmap.recycle();
                StringBuilder sb = new StringBuilder(str22);
                ArrayList arrayList = new ArrayList();
                for (Palette.Swatch swatch : generate.getSwatches()) {
                    arrayList.add(new Pair(Integer.valueOf(swatch.getRgb()), Integer.valueOf(swatch.getPopulation())));
                }
                Collections.sort(arrayList, new Comparator<Pair<Integer, Integer>>() { // from class: com.android.launcher3.compat.WallpaperManagerCompatVL.ColorExtractionService.1
                    @Override // java.util.Comparator
                    /* renamed from: a, reason: merged with bridge method [inline-methods] */
                    public int compare(Pair<Integer, Integer> pair, Pair<Integer, Integer> pair2) {
                        return ((Integer) pair2.second).intValue() - ((Integer) pair.second).intValue();
                    }
                });
                for (int i = 0; i < Math.min(3, arrayList.size()); i++) {
                    sb.append(',');
                    sb.append(((Pair) arrayList.get(i)).first);
                }
                str22 = sb.toString();
            }
            sendBroadcast(new Intent(WallpaperManagerCompatVL.Tf).setPackage(getPackageName()).putExtra(WallpaperManagerCompatVL.Te, str22));
        }
    }
}
