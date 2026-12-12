/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcl
 * 原始类名 : MimikkoMediaReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.provider.MediaStore;
import android.support.annotation.WorkerThread;
import android.text.TextUtils;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.AlbumFolder;
import def.R;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: MimikkoMediaReader.java */
/* loaded from: classes3.dex */
public class MimikkoMediaReader {
    private static final String[] cFi = {"_data", "bucket_display_name", "date_added"};
    private static final String[] cFj = {"_data", "_display_name", "title", "bucket_id", "bucket_display_name", "mime_type", "date_added", "date_modified", "latitude", "longitude", "_size", "duration", com.umeng.commonsdk.proguard.g.y};
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cDY;
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cEj;
    private boolean cEl;
    private List<AlbumFile> cFe;
    private com.mimikko.mimikkoui.photo_process.album.e<String> cFf;
    String cFh = "mime_type";
    private Context mContext;

    public bcl(Context context, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3, boolean z) {
        this.mContext = context;
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
        this.cEl = z;
    }

    public bcl(Context context, List<AlbumFile> list, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3, boolean z) {
        this.mContext = context;
        this.cFe = list;
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
        this.cEl = z;
    }

    @WorkerThread
    private void a(Map<String, AlbumFolder> map, AlbumFolder albumFolder) {
        Cursor cursor;
        String str;
        try {
            cursor = this.mContext.getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cFi, this.cFh + "=? or " + this.cFh + "=? or " + this.cFh + "=? or " + this.cFh + "=?", new String[]{"image/jpg", "image/jpeg", "image/png", "image/webp"}, "date_modified");
            if (cursor != null) {
                while (cursor.moveToNext()) {
                    try {
                        String string = cursor.getString(cursor.getColumnIndex(cFi[0]));
                        if (!TextUtils.isEmpty(string)) {
                            File file = new File(string);
                            if (file.exists() && file.canRead()) {
                                boolean z = true;
                                String string2 = cursor.getString(cursor.getColumnIndex(cFi[1]));
                                long j = cursor.getLong(cursor.getColumnIndex(cFi[2]));
                                String name = file.getName();
                                String hw = hw(name);
                                String hv = hv(hw);
                                if (hv != null) {
                                    str = "image/" + hv;
                                } else {
                                    str = null;
                                }
                                AlbumFile albumFile = new AlbumFile();
                                albumFile.mu(1);
                                albumFile.setPath(string);
                                albumFile.setName(name);
                                albumFile.setTitle(hw);
                                albumFile.setBucketName(string2);
                                albumFile.setMimeType(str);
                                albumFile.cq(j);
                                if (this.cFf != null && this.cFf.aN(str)) {
                                    if (this.cEl) {
                                        albumFile.setEnable(false);
                                    }
                                }
                                if (this.cFe != null) {
                                    Iterator<AlbumFile> it = this.cFe.iterator();
                                    while (true) {
                                        if (!it.hasNext()) {
                                            z = false;
                                            break;
                                        } else if (it.next().equals(albumFile)) {
                                            break;
                                        }
                                    }
                                    if (z) {
                                        if (this.cEl) {
                                            albumFile.setEnable(false);
                                        }
                                    }
                                }
                                albumFolder.b(albumFile);
                                AlbumFolder albumFolder2 = map.get(string2);
                                if (albumFolder2 != null) {
                                    albumFolder2.b(albumFile);
                                } else {
                                    AlbumFolder albumFolder3 = new AlbumFolder();
                                    albumFolder3.setName(string2);
                                    albumFolder3.b(albumFile);
                                    map.put(string2, albumFolder3);
                                }
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        if (cursor != null) {
                            cursor.close();
                        }
                        throw th;
                    }
                }
            }
            if (cursor != null) {
                cursor.close();
            }
        } catch (Throwable th2) {
            th = th2;
            cursor = null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:93:0x0204  */
    @WorkerThread
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void b(Map<String, AlbumFolder> map, AlbumFolder albumFolder) {
        Cursor cursor;
        long j;
        long j2;
        String string;
        boolean z;
        int i;
        int i2;
        bcl bclVar = this;
        Map<String, AlbumFolder> map2 = map;
        Cursor query = bclVar.mContext.getContentResolver().query(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, cFj, null, null, "date_added");
        if (query != null) {
            while (query.moveToNext()) {
                try {
                    String string2 = query.getString(query.getColumnIndex(cFj[0]));
                    File file = new File(string2);
                    if (!file.exists()) {
                        map2 = map2;
                        bclVar = bclVar;
                    } else if (file.canRead()) {
                        String string3 = query.getString(query.getColumnIndex(cFj[1]));
                        String string4 = query.getString(query.getColumnIndex(cFj[2]));
                        int i3 = query.getInt(query.getColumnIndex(cFj[3]));
                        String string5 = query.getString(query.getColumnIndex(cFj[4]));
                        String string6 = query.getString(query.getColumnIndex(cFj[5]));
                        long j3 = query.getLong(query.getColumnIndex(cFj[6]));
                        long j4 = query.getLong(query.getColumnIndex(cFj[7]));
                        float f = query.getFloat(query.getColumnIndex(cFj[8]));
                        float f2 = query.getFloat(query.getColumnIndex(cFj[9]));
                        try {
                            j = query.getLong(query.getColumnIndex(cFj[10]));
                            j2 = query.getLong(query.getColumnIndex(cFj[11]));
                            string = query.getString(query.getColumnIndex(cFj[12]));
                            cursor = query;
                        } catch (Throwable th) {
                            th = th;
                            cursor = query;
                        }
                        try {
                            AlbumFile albumFile = new AlbumFile();
                            albumFile.mu(2);
                            albumFile.setPath(string2);
                            albumFile.setName(string3);
                            albumFile.setTitle(string4);
                            albumFile.mt(i3);
                            albumFile.setBucketName(string5);
                            albumFile.setMimeType(string6);
                            albumFile.cq(j3);
                            albumFile.cr(j4);
                            albumFile.bf(f);
                            albumFile.bg(f2);
                            albumFile.setSize(j);
                            albumFile.setDuration(j2);
                            if (TextUtils.isEmpty(string) || !string.contains("x")) {
                                z = true;
                                i = 0;
                                i2 = 0;
                            } else {
                                String[] split = string.split("x");
                                i2 = Integer.valueOf(split[0]).intValue();
                                z = true;
                                i = Integer.valueOf(split[1]).intValue();
                            }
                            albumFile.setWidth(i2);
                            albumFile.setHeight(i);
                            try {
                                if (this.cEj != null && this.cEj.aN(Long.valueOf(j))) {
                                    if (this.cEl) {
                                        albumFile.setEnable(false);
                                    } else {
                                        bclVar = this;
                                        query = cursor;
                                        map2 = map;
                                    }
                                }
                                if (this.cFf != null && this.cFf.aN(string6)) {
                                    if (this.cEl) {
                                        albumFile.setEnable(false);
                                    } else {
                                        bclVar = this;
                                        query = cursor;
                                        map2 = map;
                                    }
                                }
                                if (this.cDY != null && this.cDY.aN(Long.valueOf(j2))) {
                                    if (this.cEl) {
                                        albumFile.setEnable(false);
                                    } else {
                                        bclVar = this;
                                        query = cursor;
                                        map2 = map;
                                    }
                                }
                                if (this.cFe != null) {
                                    Iterator<AlbumFile> it = this.cFe.iterator();
                                    while (true) {
                                        if (!it.hasNext()) {
                                            z = false;
                                            break;
                                        } else if (it.next().equals(albumFile)) {
                                            break;
                                        }
                                    }
                                    if (z) {
                                        if (this.cEl) {
                                            albumFile.setEnable(false);
                                        } else {
                                            bclVar = this;
                                            query = cursor;
                                            map2 = map;
                                        }
                                    }
                                }
                                albumFolder.b(albumFile);
                                AlbumFolder albumFolder2 = map.get(string5);
                                if (albumFolder2 != null) {
                                    albumFolder2.b(albumFile);
                                } else {
                                    AlbumFolder albumFolder3 = new AlbumFolder();
                                    albumFolder3.setId(i3);
                                    albumFolder3.setName(string5);
                                    albumFolder3.b(albumFile);
                                    map.put(string5, albumFolder3);
                                }
                                map2 = map;
                                bclVar = this;
                                query = cursor;
                            } catch (Throwable th2) {
                                th = th2;
                                if (cursor != null) {
                                    cursor.close();
                                }
                                throw th;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            if (cursor != null) {
                            }
                            throw th;
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    cursor = query;
                }
            }
        }
        Cursor cursor2 = query;
        if (cursor2 != null) {
            cursor2.close();
        }
    }

    @WorkerThread
    public ArrayList<AlbumFolder> aqJ() {
        HashMap hashMap = new HashMap();
        AlbumFolder albumFolder = new AlbumFolder();
        albumFolder.setChecked(true);
        albumFolder.setName(this.mContext.getString(bbg.n.album_all_images));
        a(hashMap, albumFolder);
        ArrayList<AlbumFolder> arrayList = new ArrayList<>();
        Collections.sort(albumFolder.aqd());
        arrayList.add(albumFolder);
        Iterator<Map.Entry<String, AlbumFolder>> it = hashMap.entrySet().iterator();
        while (it.hasNext()) {
            AlbumFolder value = it.next().getValue();
            Collections.sort(value.aqd());
            arrayList.add(value);
        }
        return arrayList;
    }

    @WorkerThread
    public ArrayList<AlbumFolder> aqK() {
        HashMap hashMap = new HashMap();
        AlbumFolder albumFolder = new AlbumFolder();
        albumFolder.setChecked(true);
        albumFolder.setName(this.mContext.getString(bbg.n.album_all_videos));
        b(hashMap, albumFolder);
        ArrayList<AlbumFolder> arrayList = new ArrayList<>();
        Collections.sort(albumFolder.aqd());
        arrayList.add(albumFolder);
        Iterator<Map.Entry<String, AlbumFolder>> it = hashMap.entrySet().iterator();
        while (it.hasNext()) {
            AlbumFolder value = it.next().getValue();
            Collections.sort(value.aqd());
            arrayList.add(value);
        }
        return arrayList;
    }

    @WorkerThread
    public ArrayList<AlbumFolder> aqL() {
        HashMap hashMap = new HashMap();
        AlbumFolder albumFolder = new AlbumFolder();
        albumFolder.setChecked(true);
        albumFolder.setName(this.mContext.getString(bbg.n.album_all_images_videos));
        a(hashMap, albumFolder);
        b(hashMap, albumFolder);
        ArrayList<AlbumFolder> arrayList = new ArrayList<>();
        Collections.sort(albumFolder.aqd());
        arrayList.add(albumFolder);
        Iterator<Map.Entry<String, AlbumFolder>> it = hashMap.entrySet().iterator();
        while (it.hasNext()) {
            AlbumFolder value = it.next().getValue();
            Collections.sort(value.aqd());
            arrayList.add(value);
        }
        return arrayList;
    }

    public String hv(String str) {
        int lastIndexOf;
        if (TextUtils.isEmpty(str) || str.length() <= 0 || (lastIndexOf = str.lastIndexOf(46)) <= -1 || lastIndexOf >= str.length() - 1) {
            return null;
        }
        return str.substring(lastIndexOf + 1);
    }

    public String hw(String str) {
        int lastIndexOf;
        return (str == null || str.length() <= 0 || (lastIndexOf = str.lastIndexOf(46)) <= -1 || lastIndexOf >= str.length()) ? str : str.substring(0, lastIndexOf);
    }
}
