/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axl
 * 原始类名 : BackupImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.app.WallpaperManager;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.preference.PreferenceManager;
import android.support.annotation.NonNull;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.note.model.db.NoteEntityDao;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/* compiled from: BackupImpl.java */
/* loaded from: classes3.dex */
public class BackupImpl {
    private static final String TAG = "BackupImpl";
    private static final int bcm = 2048;
    private static final String cel = ".version.";
    private static final String cem = "wallpaper/";
    private static final String cen = "current_wallpaper.png";
    private static final String ceo = "wallpaper/current_wallpaper.png";
    public static final int cep = 1;
    public static final int ceq = 1;
    public static final int cer = 2;
    public static final int ces = 4;
    public static final int cet = 8;
    axm ceB;
    private HashMap<String, a> cez;
    private Context mContext;
    private Uri mUri;
    private Set<String> ceu = new LinkedHashSet();
    private Set<String> cev = new LinkedHashSet();
    private Set<String> cew = new LinkedHashSet();
    private Set<String> cex = new LinkedHashSet();
    private byte[] cey = new byte[2048];
    private int ceA = -1;

    axl(Context context, Uri uri) {
        this.mContext = context;
        this.mUri = uri;
    }

    public Uri getUri() {
        return this.mUri;
    }

    void fO(String str) {
        this.ceu.add(str);
    }

    void fP(String str) {
        this.cev.add(str);
    }

    void fQ(String str) {
        this.cew.add(str);
    }

    void fR(String str) {
        this.cex.add(str);
    }

    boolean a(String str, Uri uri, int i) {
        ParcelFileDescriptor parcelFileDescriptor;
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        ParcelFileDescriptor parcelFileDescriptor2;
        String str2;
        ZipOutputStream zipOutputStream;
        List<File> u = u(this.mContext, i);
        String str3 = "";
        ZipOutputStream zipOutputStream2 = null;
        try {
            try {
                if (bgv.A(uri)) {
                    parcelFileDescriptor = this.mContext.getContentResolver().openFileDescriptor(uri, "w");
                    if (parcelFileDescriptor == null) {
                        bgy.b(null);
                        bgy.b(null);
                        bgy.b(parcelFileDescriptor);
                        return false;
                    }
                    try {
                        str2 = "";
                        fileOutputStream = new FileOutputStream(parcelFileDescriptor.getFileDescriptor());
                    } catch (IOException e) {
                        e = e;
                        parcelFileDescriptor2 = parcelFileDescriptor;
                        fileOutputStream2 = null;
                        try {
                            bgl.e(TAG, "Failed to create backup", e);
                            bgw.deleteFile(str3);
                            bgy.b(zipOutputStream2);
                            bgy.b(fileOutputStream2);
                            bgy.b(parcelFileDescriptor2);
                            return false;
                        } catch (Throwable th) {
                            th = th;
                            fileOutputStream = fileOutputStream2;
                            parcelFileDescriptor = parcelFileDescriptor2;
                            bgy.b(zipOutputStream2);
                            bgy.b(fileOutputStream);
                            bgy.b(parcelFileDescriptor);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        fileOutputStream = null;
                        bgy.b(zipOutputStream2);
                        bgy.b(fileOutputStream);
                        bgy.b(parcelFileDescriptor);
                        throw th;
                    }
                } else {
                    String k = bgv.k(this.mContext, uri);
                    try {
                        fileOutputStream = new FileOutputStream(k);
                        str2 = k;
                        parcelFileDescriptor = null;
                    } catch (IOException e2) {
                        e = e2;
                        str3 = k;
                        fileOutputStream2 = null;
                        parcelFileDescriptor2 = null;
                        bgl.e(TAG, "Failed to create backup", e);
                        bgw.deleteFile(str3);
                        bgy.b(zipOutputStream2);
                        bgy.b(fileOutputStream2);
                        bgy.b(parcelFileDescriptor2);
                        return false;
                    }
                }
                try {
                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(fileOutputStream));
                } catch (IOException e3) {
                    e = e3;
                    parcelFileDescriptor2 = parcelFileDescriptor;
                    fileOutputStream2 = fileOutputStream;
                    str3 = str2;
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (IOException e4) {
                e = e4;
            }
        } catch (Throwable th4) {
            th = th4;
            parcelFileDescriptor = null;
            fileOutputStream = null;
        }
        try {
            a(zipOutputStream, str, i);
            a(zipOutputStream, i);
            a(zipOutputStream, u, false);
            bgy.b(zipOutputStream);
            bgy.b(fileOutputStream);
            bgy.b(parcelFileDescriptor);
            return true;
        } catch (IOException e5) {
            e = e5;
            parcelFileDescriptor2 = parcelFileDescriptor;
            fileOutputStream2 = fileOutputStream;
            str3 = str2;
            zipOutputStream2 = zipOutputStream;
            bgl.e(TAG, "Failed to create backup", e);
            bgw.deleteFile(str3);
            bgy.b(zipOutputStream2);
            bgy.b(fileOutputStream2);
            bgy.b(parcelFileDescriptor2);
            return false;
        } catch (Throwable th5) {
            th = th5;
            zipOutputStream2 = zipOutputStream;
            bgy.b(zipOutputStream2);
            bgy.b(fileOutputStream);
            bgy.b(parcelFileDescriptor);
            throw th;
        }
    }

    private void a(ZipOutputStream zipOutputStream, String str, int i) throws IOException {
        a(zipOutputStream, axm.FILE_NAME);
        axm axmVar = new Meta(str, i, agj());
        zipOutputStream.write(axmVar.toString().getBytes());
        bgl.d(TAG, "备份meta数据 = " + axmVar);
    }

    private List<File> u(Context context, int i) {
        ArrayList arrayList = new ArrayList();
        String str = context.getCacheDir().getParent() + "/shared_prefs/%s";
        if ((i & 1) != 0) {
            Iterator<String> it = this.ceu.iterator();
            while (it.hasNext()) {
                arrayList.add(context.getDatabasePath(it.next()));
            }
        }
        if ((i & 2) != 0) {
            Iterator<String> it2 = this.cev.iterator();
            while (it2.hasNext()) {
                arrayList.add(new File(String.format(str, it2.next())));
            }
        }
        if ((i & 8) != 0) {
            for (String str2 : this.cex) {
                if (str2.endsWith(".db")) {
                    arrayList.add(context.getDatabasePath(str2));
                } else {
                    arrayList.add(new File(String.format(str, str2)));
                }
            }
        }
        if ((i & 4) != 0) {
            Iterator<String> it3 = this.cew.iterator();
            while (it3.hasNext()) {
                arrayList.add(new File(String.format(str, it3.next())));
            }
        }
        bgl.d(TAG, "initBackupFileList " + arrayList);
        return arrayList;
    }

    private void a(ZipOutputStream zipOutputStream, int i) throws IOException {
        if ((i & 4) == 0) {
            return;
        }
        Bitmap agi = agi();
        if (agi != null && !agi.isRecycled()) {
            a(zipOutputStream, ceo);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            agi.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
            com.mimikko.common.utils.a.b(new ByteArrayInputStream(byteArrayOutputStream.toByteArray()), zipOutputStream);
            bgl.d(TAG, "备份当前壁纸 wallpaper/current_wallpaper.png");
        }
        File[] listFiles = new File(bgw.ga(this.mContext) + File.separator + ati.bJE).listFiles();
        if (listFiles != null) {
            a(zipOutputStream, Arrays.asList(listFiles), true);
        }
    }

    private void a(ZipOutputStream zipOutputStream, String str) throws IOException {
        zipOutputStream.putNextEntry(new ZipEntry(str));
    }

    private void a(ZipOutputStream zipOutputStream, List<File> list, boolean z) throws IOException {
        for (File file : list) {
            if (!((!file.exists()) | (!file.isFile()))) {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
                String name = z ? cem + file.getName() : file.getName();
                bgl.d(TAG, "正在备份的文件名(内容加密) " + name);
                a(zipOutputStream, name);
                com.mimikko.common.utils.a.b(bufferedInputStream, zipOutputStream);
                if (!z && fS(name)) {
                    a(zipOutputStream, file);
                }
                bgy.b(bufferedInputStream);
            }
        }
    }

    private int R(File file) {
        if (!file.exists()) {
            return PreferenceManager.getDefaultSharedPreferences(this.mContext).getInt("db_version_" + file.getName(), 0);
        }
        SQLiteDatabase openOrCreateDatabase = SQLiteDatabase.openOrCreateDatabase(file, (SQLiteDatabase.CursorFactory) null);
        int version = openOrCreateDatabase.getVersion();
        openOrCreateDatabase.close();
        return version;
    }

    private void a(ZipOutputStream zipOutputStream, File file) throws IOException {
        String str = file.getName() + cel + R(file);
        a(zipOutputStream, str);
        bgl.d(TAG, "创建数据库版本文件 " + str);
    }

    private Bitmap agi() {
        Drawable gv = bhw.gv(this.mContext);
        if (gv == null || gv.getIntrinsicHeight() <= 0 || gv.getIntrinsicHeight() <= 0) {
            return null;
        }
        return bgq.D(gv);
    }

    private String agj() {
        return new SimpleDateFormat(bgs.cSY, Locale.CHINA).format(new Date());
    }

    private boolean fS(@NonNull String str) {
        return this.ceu.contains(str) || str.equals(bas.cyk);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v14 */
    /* JADX WARN: Type inference failed for: r4v2, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v8, types: [java.io.Closeable, java.io.InputStream, java.util.zip.ZipInputStream] */
    /* JADX WARN: Type inference failed for: r9v0, types: [def.axl] */
    boolean kK(int i) {
        ParcelFileDescriptor parcelFileDescriptor;
        FileInputStream fileInputStream;
        ?? r4;
        Closeable closeable;
        this.ceA = i;
        this.cez = agn();
        File file = new File(this.mContext.getCacheDir(), "database_temp");
        FileInputStream fileInputStream2 = null;
        try {
            if (bgv.A(this.mUri)) {
                parcelFileDescriptor = this.mContext.getContentResolver().openFileDescriptor(this.mUri, "r");
                if (parcelFileDescriptor == null) {
                    bgy.b(null);
                    bgy.b(parcelFileDescriptor);
                    bgy.b(null);
                    return false;
                }
                try {
                    fileInputStream = new FileInputStream(parcelFileDescriptor.getFileDescriptor());
                } catch (Exception e) {
                    e = e;
                    r4 = 0;
                    try {
                        bgl.e(TAG, "checkBackupDbFilesIsLegal " + e);
                        bgw.deleteFile(file);
                        bgy.b(fileInputStream2);
                        closeable = r4;
                        bgy.b(parcelFileDescriptor);
                        bgy.b(closeable);
                        return true;
                    } catch (Throwable th) {
                        th = th;
                        fileInputStream = fileInputStream2;
                        bgy.b(fileInputStream);
                        bgy.b(parcelFileDescriptor);
                        bgy.b(r4);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    fileInputStream = null;
                    r4 = fileInputStream;
                    bgy.b(fileInputStream);
                    bgy.b(parcelFileDescriptor);
                    bgy.b(r4);
                    throw th;
                }
            } else {
                fileInputStream = new FileInputStream(bgv.k(this.mContext, this.mUri));
                parcelFileDescriptor = null;
            }
            try {
                r4 = new ZipInputStream(fileInputStream);
                try {
                    if (file.exists()) {
                        bgw.deleteFile(file);
                    }
                    bgw.Z(file);
                    bgl.d(TAG, "temp files path is " + file.getAbsolutePath());
                    HashMap<String, String> agl = agl();
                    while (true) {
                        ZipEntry nextEntry = r4.getNextEntry();
                        if (nextEntry == null) {
                            agm();
                            S(file);
                            bgy.b(fileInputStream);
                            closeable = r4;
                            break;
                        }
                        String name = nextEntry.getName();
                        if (name.equals(axm.FILE_NAME)) {
                            bgl.d(TAG, "restore: FILE_NAME");
                        } else if (!agk() || !name.contains(cel)) {
                            File a2 = a(file, name, r4);
                            if (a2 == null) {
                                bgl.d(TAG, "用户并未选择恢复 " + name);
                            } else if (agk() && !a(a2, name, agl)) {
                                bgw.deleteFile(file);
                                bgy.b(fileInputStream);
                                bgy.b(parcelFileDescriptor);
                                bgy.b(r4);
                                return false;
                            }
                        } else if (!fU(name)) {
                            bgw.deleteFile(file);
                            bgy.b(fileInputStream);
                            bgy.b(parcelFileDescriptor);
                            bgy.b(r4);
                            return false;
                        }
                    }
                } catch (Exception e2) {
                    e = e2;
                    fileInputStream2 = fileInputStream;
                    r4 = r4;
                    bgl.e(TAG, "checkBackupDbFilesIsLegal " + e);
                    bgw.deleteFile(file);
                    bgy.b(fileInputStream2);
                    closeable = r4;
                    bgy.b(parcelFileDescriptor);
                    bgy.b(closeable);
                    return true;
                } catch (Throwable th3) {
                    th = th3;
                    bgy.b(fileInputStream);
                    bgy.b(parcelFileDescriptor);
                    bgy.b(r4);
                    throw th;
                }
            } catch (Exception e3) {
                e = e3;
                r4 = 0;
            } catch (Throwable th4) {
                th = th4;
                r4 = 0;
            }
        } catch (Exception e4) {
            e = e4;
            parcelFileDescriptor = null;
            r4 = 0;
        } catch (Throwable th5) {
            th = th5;
            parcelFileDescriptor = null;
            fileInputStream = null;
        }
    }

    private boolean agk() {
        return ((this.ceA & 1) == 0 && (this.ceA & 8) == 0) ? false : true;
    }

    private boolean a(File file, String str, HashMap<String, String> hashMap) {
        String str2 = hashMap.get(str);
        if (str2 == null || i(file, str2)) {
            return true;
        }
        a aVar = this.cez.get(str);
        if (aVar != null) {
            aVar.dm(false);
        }
        bgw.deleteFile(file);
        bgl.d(TAG, "数据库文件 " + file.getName() + " 读取有误!!");
        return false;
    }

    private File a(File file, String str, InputStream inputStream) throws IOException {
        if ((this.ceA & 4) != 0 && str.startsWith(cem)) {
            str = str.substring(cem.length());
        } else if (this.cez.get(str) == null) {
            return null;
        }
        File file2 = new File(file, str);
        bgw.deleteFile(file2);
        file2.createNewFile();
        bgl.d(TAG, "createTempFile " + file2.getAbsolutePath());
        if (this.ceB.getVersion() == 1) {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            bgw.e(inputStream, fileOutputStream);
            bgy.b(fileOutputStream);
        } else {
            FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
            com.mimikko.common.utils.a.c(inputStream, fileOutputStream2);
            bgy.b(fileOutputStream2);
        }
        bgl.d(TAG, file2.getName() + " 已复制到临时目录下");
        return file2;
    }

    @SuppressLint({"MissingPermission"})
    private void S(File file) throws IOException {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        for (File file2 : listFiles) {
            if (cen.equals(file2.getName())) {
                d(this.mContext, file2);
            } else if (fT(file2.getName())) {
                file2.renameTo(new File(bgw.e(bgw.ga(this.mContext), ati.bJE), file2.getName()));
                bgl.d(TAG, "图片文件 " + file2.getName() + " 已被恢复");
            } else {
                a aVar = this.cez.get(file2.getName());
                if (aVar != null) {
                    File file3 = aVar.mFile;
                    bgw.deleteFile(file3);
                    file2.renameTo(aVar.mFile);
                    this.cez.get(file2.getName()).dn(true);
                    bgl.d(TAG, "数据库文件 " + file3.getName() + " 已被恢复");
                }
            }
        }
        bgw.deleteFile(file);
    }

    private boolean fT(String str) {
        return str.toLowerCase().endsWith("webp") || str.toLowerCase().endsWith("png");
    }

    private boolean fU(String str) {
        int i;
        int R;
        String[] split = str.split(cel);
        a aVar = this.cez.get(split[0]);
        try {
            i = Integer.parseInt(split[1]);
        } catch (Exception e) {
            bgl.e(TAG, "checkBackupDbFilesIsLegal " + e);
            if (aVar != null) {
                aVar.dm(false);
                return false;
            }
            i = -1;
        }
        if (aVar == null || i <= (R = R(aVar.mFile))) {
            return true;
        }
        aVar.dm(false);
        bgl.d(TAG, str + " version 版本太低 无法恢复！currentVersion = " + R + " backupVersion = " + i);
        bhp.F(new Runnable() { // from class: def.-$$Lambda$axl$zsUi9nV61mTq66zjqWDPJUVRXcg
            @Override // java.lang.Runnable
            public final void run() {
                axl.this.agp();
            }
        });
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void agp() {
        bht.K(this.mContext, b.m.restore_db_failed_low_version);
    }

    private boolean i(File file, String str) {
        SQLiteDatabase sQLiteDatabase;
        try {
            sQLiteDatabase = SQLiteDatabase.openOrCreateDatabase(file, (SQLiteDatabase.CursorFactory) null);
            try {
                try {
                    Cursor query = sQLiteDatabase.query(str, null, null, null, null, null, null, null);
                    bgy.b(sQLiteDatabase);
                    bgy.b(query);
                    return true;
                } catch (Exception e) {
                    e = e;
                    bgl.e(TAG, "备份的数据库有问题 读取不了（出现在Android9.0 SQLite WAL模式开启的备份） " + e);
                    bgy.b(sQLiteDatabase);
                    bgy.b(null);
                    return false;
                }
            } catch (Throwable th) {
                th = th;
                bgy.b(sQLiteDatabase);
                bgy.b(null);
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            sQLiteDatabase = null;
        } catch (Throwable th2) {
            th = th2;
            sQLiteDatabase = null;
            bgy.b(sQLiteDatabase);
            bgy.b(null);
            throw th;
        }
    }

    private HashMap<String, String> agl() {
        HashMap<String, String> hashMap = new HashMap<>(5);
        if ((this.ceA & 1) != 0) {
            hashMap.put("schedule", "Schedule");
            hashMap.put(com.android.launcher3.ai.Cw, al.d.xF);
            hashMap.put(com.mimikko.mimikkoui.weather_widget_feature.c.cZI, "WeatherPlugin");
        }
        if ((this.ceA & 8) != 0) {
            hashMap.put(bas.cyk, NoteEntityDao.TABLENAME);
        }
        return hashMap;
    }

    private void agm() {
        String e = bgw.e(bgw.ga(this.mContext), ati.bJE);
        if ((this.ceA & 4) > 0) {
            if (!bgw.ii(e)) {
                new File(e).mkdirs();
                bgl.d(TAG, e + " mkdirs");
                return;
            }
            bgw.deleteFile(e);
            bgl.d(TAG, e + " 路径下文件已被清空");
        }
    }

    private HashMap<String, a> agn() {
        String parent = this.mContext.getCacheDir().getParent();
        HashMap<String, a> hashMap = new HashMap<>(10);
        if ((this.ceA & 1) != 0) {
            for (String str : this.ceu) {
                hashMap.put(str, new R(this.mContext.getDatabasePath(str), true));
            }
        }
        if ((this.ceA & 2) != 0) {
            for (String str2 : this.cev) {
                hashMap.put(str2, new R(new File(parent, String.format("shared_prefs/%s", str2)), true));
            }
        }
        if ((this.ceA & 8) != 0) {
            for (String str3 : this.cex) {
                if (str3.endsWith(".db")) {
                    hashMap.put(str3, new R(this.mContext.getDatabasePath(str3), true));
                } else {
                    hashMap.put(str3, new R(new File(parent, String.format("shared_prefs/%s", str3)), true));
                }
            }
        }
        if ((this.ceA & 4) != 0) {
            for (String str4 : this.cew) {
                hashMap.put(str4, new R(new File(parent, String.format("shared_prefs/%s", str4)), true));
            }
        }
        bgl.d(TAG, "init RestoreFileMap " + hashMap);
        return hashMap;
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0051, code lost:
    
        r8.ceB = def.axm.fW(convertStreamToString(r3));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    axm ago() {
        FileInputStream fileInputStream;
        ParcelFileDescriptor parcelFileDescriptor;
        FileInputStream fileInputStream2;
        ParcelFileDescriptor parcelFileDescriptor2;
        ZipInputStream zipInputStream = null;
        try {
            if (bgv.A(this.mUri)) {
                parcelFileDescriptor2 = this.mContext.getContentResolver().openFileDescriptor(this.mUri, "r");
                try {
                    fileInputStream2 = new FileInputStream(parcelFileDescriptor2.getFileDescriptor());
                } catch (IOException e) {
                    e = e;
                    parcelFileDescriptor = parcelFileDescriptor2;
                    fileInputStream = null;
                    try {
                        bgl.e(TAG, "getMeta " + e.toString());
                        bgy.b(zipInputStream);
                        bgy.b(fileInputStream);
                        bgy.b(parcelFileDescriptor);
                        return this.ceB;
                    } catch (Throwable th) {
                        th = th;
                        bgy.b(zipInputStream);
                        bgy.b(fileInputStream);
                        bgy.b(parcelFileDescriptor);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    parcelFileDescriptor = parcelFileDescriptor2;
                    fileInputStream = null;
                    bgy.b(zipInputStream);
                    bgy.b(fileInputStream);
                    bgy.b(parcelFileDescriptor);
                    throw th;
                }
            } else {
                fileInputStream2 = new FileInputStream(bgv.k(this.mContext, this.mUri));
                parcelFileDescriptor2 = null;
            }
            try {
                ZipInputStream zipInputStream2 = new ZipInputStream(fileInputStream2);
                while (true) {
                    try {
                        ZipEntry nextEntry = zipInputStream2.getNextEntry();
                        if (nextEntry == null) {
                            break;
                        }
                        if (axm.FILE_NAME.equals(nextEntry.getName())) {
                            break;
                        }
                    } catch (IOException e2) {
                        FileInputStream fileInputStream3 = fileInputStream2;
                        e = e2;
                        zipInputStream = zipInputStream2;
                        parcelFileDescriptor = parcelFileDescriptor2;
                        fileInputStream = fileInputStream3;
                        bgl.e(TAG, "getMeta " + e.toString());
                        bgy.b(zipInputStream);
                        bgy.b(fileInputStream);
                        bgy.b(parcelFileDescriptor);
                        return this.ceB;
                    } catch (Throwable th3) {
                        FileInputStream fileInputStream4 = fileInputStream2;
                        th = th3;
                        zipInputStream = zipInputStream2;
                        parcelFileDescriptor = parcelFileDescriptor2;
                        fileInputStream = fileInputStream4;
                        bgy.b(zipInputStream);
                        bgy.b(fileInputStream);
                        bgy.b(parcelFileDescriptor);
                        throw th;
                    }
                }
                bgy.b(zipInputStream2);
                bgy.b(fileInputStream2);
                bgy.b(parcelFileDescriptor2);
            } catch (IOException e3) {
                parcelFileDescriptor = parcelFileDescriptor2;
                fileInputStream = fileInputStream2;
                e = e3;
            } catch (Throwable th4) {
                parcelFileDescriptor = parcelFileDescriptor2;
                fileInputStream = fileInputStream2;
                th = th4;
            }
        } catch (IOException e4) {
            e = e4;
            fileInputStream = null;
            parcelFileDescriptor = null;
        } catch (Throwable th5) {
            th = th5;
            fileInputStream = null;
            parcelFileDescriptor = null;
        }
        return this.ceB;
    }

    private String convertStreamToString(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(2048);
        try {
            int read = inputStream.read(this.cey);
            while (read >= 0) {
                byteArrayOutputStream.write(this.cey, 0, read);
                read = inputStream.read(this.cey);
            }
        } catch (IOException e) {
            bgl.e(TAG, "convertStreamToString " + e.toString());
        }
        return new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
    }

    private boolean d(Context context, File file) {
        FileInputStream fileInputStream;
        int gl = bhk.gl(context);
        int gm = bhk.gm(context);
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context);
        wallpaperManager.suggestDesiredDimensions(gl, gm);
        FileInputStream fileInputStream2 = null;
        try {
            try {
                fileInputStream = new FileInputStream(file);
            } catch (Exception e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                wallpaperManager.setStream(fileInputStream, null, true, 1);
            } else {
                wallpaperManager.setStream(fileInputStream);
            }
            bgy.b(fileInputStream);
            return true;
        } catch (Exception e2) {
            e = e2;
            fileInputStream2 = fileInputStream;
            bgl.e(TAG, "setWallpaperByStream", e);
            bgy.b(fileInputStream2);
            return false;
        } catch (Throwable th2) {
            th = th2;
            fileInputStream2 = fileInputStream;
            bgy.b(fileInputStream2);
            throw th;
        }
    }

    /* compiled from: BackupImpl.java */
    private static class R {
        private boolean ceC;
        private boolean ceD = false;

        @NonNull
        private File mFile;

        public a(File file, boolean z) {
            this.mFile = file;
            this.ceC = z;
        }

        public File getFile() {
            return this.mFile;
        }

        public void setFile(File file) {
            this.mFile = file;
        }

        public boolean isUsable() {
            return this.ceC;
        }

        public void dm(boolean z) {
            this.ceC = z;
        }

        public boolean agq() {
            return this.ceD;
        }

        public void dn(boolean z) {
            this.ceD = z;
        }

        public String toString() {
            return "MarkableFile{mFile=" + this.mFile + ", mUseable=" + this.ceC + ", mIsRestored=" + this.ceD + '}';
        }
    }
}
