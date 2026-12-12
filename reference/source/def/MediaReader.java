/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bck
 * 原始类名 : MediaReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bck.smali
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
import java.util.Map;

/* compiled from: MediaReader.java */
/* loaded from: classes3.dex */
public class MediaReader {
    private static final String[] cFi = {"_data", "_display_name", "title", "bucket_id", "bucket_display_name", "mime_type", "date_added", "date_modified", "latitude", "longitude", "_size"};
    private static final String[] cFj = {"_data", "_display_name", "title", "bucket_id", "bucket_display_name", "mime_type", "date_added", "date_modified", "latitude", "longitude", "_size", "duration", com.umeng.commonsdk.proguard.g.y};
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cDY;
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cEj;
    private boolean cEl;
    private com.mimikko.mimikkoui.photo_process.album.e<String> cFf;
    String cFh = "mime_type";
    private Context mContext;

    public bck(Context context, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3, boolean z) {
        this.mContext = context;
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
        this.cEl = z;
    }

    @WorkerThread
    private void a(Map<String, AlbumFolder> map, AlbumFolder albumFolder) {
        Cursor cursor;
        Map<String, AlbumFolder> map2;
        Map<String, AlbumFolder> map3 = map;
        Cursor query = this.mContext.getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cFi, this.cFh + "=? or " + this.cFh + "=? or " + this.cFh + "=? or " + this.cFh + "=?", new String[]{"image/jpg", "image/jpeg", "image/png", "image/webp"}, "date_modified");
        if (query != null) {
            while (query.moveToNext()) {
                String string = query.getString(query.getColumnIndex(cFi[0]));
                File file = new File(string);
                if (!file.exists()) {
                    cursor = query;
                    map2 = map3;
                } else if (file.canRead()) {
                    String string2 = query.getString(query.getColumnIndex(cFi[1]));
                    String string3 = query.getString(query.getColumnIndex(cFi[2]));
                    int i = query.getInt(query.getColumnIndex(cFi[3]));
                    String string4 = query.getString(query.getColumnIndex(cFi[4]));
                    String string5 = query.getString(query.getColumnIndex(cFi[5]));
                    long j = query.getLong(query.getColumnIndex(cFi[6]));
                    long j2 = query.getLong(query.getColumnIndex(cFi[7]));
                    float f = query.getFloat(query.getColumnIndex(cFi[8]));
                    float f2 = query.getFloat(query.getColumnIndex(cFi[9]));
                    long j3 = query.getLong(query.getColumnIndex(cFi[10]));
                    AlbumFile albumFile = new AlbumFile();
                    cursor = query;
                    albumFile.mu(1);
                    albumFile.setPath(string);
                    albumFile.setName(string2);
                    albumFile.setTitle(string3);
                    albumFile.mt(i);
                    albumFile.setBucketName(string4);
                    albumFile.setMimeType(string5);
                    albumFile.cq(j);
                    albumFile.cr(j2);
                    albumFile.bf(f);
                    albumFile.bg(f2);
                    albumFile.setSize(j3);
                    if (this.cEj != null && this.cEj.aN(Long.valueOf(j3))) {
                        if (this.cEl) {
                            albumFile.setEnable(false);
                        } else {
                            query = cursor;
                            map3 = map;
                        }
                    }
                    if (this.cFf != null && this.cFf.aN(string5)) {
                        if (this.cEl) {
                            albumFile.setEnable(false);
                        } else {
                            query = cursor;
                            map3 = map;
                        }
                    }
                    albumFolder.b(albumFile);
                    map2 = map;
                    AlbumFolder albumFolder2 = map2.get(string4);
                    if (albumFolder2 != null) {
                        albumFolder2.b(albumFile);
                    } else {
                        AlbumFolder albumFolder3 = new AlbumFolder();
                        albumFolder3.setId(i);
                        albumFolder3.setName(string4);
                        albumFolder3.b(albumFile);
                        map2.put(string4, albumFolder3);
                    }
                }
                map3 = map2;
                query = cursor;
            }
            query.close();
        }
    }

    @WorkerThread
    private void b(Map<String, AlbumFolder> map, AlbumFolder albumFolder) {
        int i;
        int i2;
        bck bckVar = this;
        Cursor query = bckVar.mContext.getContentResolver().query(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, cFj, null, null, "date_added");
        if (query != null) {
            while (query.moveToNext()) {
                String string = query.getString(query.getColumnIndex(cFj[0]));
                File file = new File(string);
                if (!file.exists()) {
                    bckVar = bckVar;
                } else if (file.canRead()) {
                    String string2 = query.getString(query.getColumnIndex(cFj[1]));
                    String string3 = query.getString(query.getColumnIndex(cFj[2]));
                    int i3 = query.getInt(query.getColumnIndex(cFj[3]));
                    String string4 = query.getString(query.getColumnIndex(cFj[4]));
                    String string5 = query.getString(query.getColumnIndex(cFj[5]));
                    long j = query.getLong(query.getColumnIndex(cFj[6]));
                    long j2 = query.getLong(query.getColumnIndex(cFj[7]));
                    float f = query.getFloat(query.getColumnIndex(cFj[8]));
                    float f2 = query.getFloat(query.getColumnIndex(cFj[9]));
                    long j3 = query.getLong(query.getColumnIndex(cFj[10]));
                    long j4 = query.getLong(query.getColumnIndex(cFj[11]));
                    String string6 = query.getString(query.getColumnIndex(cFj[12]));
                    Cursor cursor = query;
                    AlbumFile albumFile = new AlbumFile();
                    albumFile.mu(2);
                    albumFile.setPath(string);
                    albumFile.setName(string2);
                    albumFile.setTitle(string3);
                    albumFile.mt(i3);
                    albumFile.setBucketName(string4);
                    albumFile.setMimeType(string5);
                    albumFile.cq(j);
                    albumFile.cr(j2);
                    albumFile.bf(f);
                    albumFile.bg(f2);
                    albumFile.setSize(j3);
                    albumFile.setDuration(j4);
                    if (TextUtils.isEmpty(string6) || !string6.contains("x")) {
                        i = 0;
                        i2 = 0;
                    } else {
                        String[] split = string6.split("x");
                        i2 = Integer.valueOf(split[0]).intValue();
                        i = Integer.valueOf(split[1]).intValue();
                    }
                    albumFile.setWidth(i2);
                    albumFile.setHeight(i);
                    if (this.cEj != null && this.cEj.aN(Long.valueOf(j3))) {
                        if (this.cEl) {
                            albumFile.setEnable(false);
                        } else {
                            bckVar = this;
                            query = cursor;
                        }
                    }
                    if (this.cFf != null && this.cFf.aN(string5)) {
                        if (this.cEl) {
                            albumFile.setEnable(false);
                        } else {
                            bckVar = this;
                            query = cursor;
                        }
                    }
                    if (this.cDY != null && this.cDY.aN(Long.valueOf(j4))) {
                        if (this.cEl) {
                            albumFile.setEnable(false);
                        } else {
                            bckVar = this;
                            query = cursor;
                        }
                    }
                    albumFolder.b(albumFile);
                    AlbumFolder albumFolder2 = map.get(string4);
                    if (albumFolder2 != null) {
                        albumFolder2.b(albumFile);
                    } else {
                        AlbumFolder albumFolder3 = new AlbumFolder();
                        albumFolder3.setId(i3);
                        albumFolder3.setName(string4);
                        albumFolder3.b(albumFile);
                        map.put(string4, albumFolder3);
                    }
                    bckVar = this;
                    query = cursor;
                }
            }
            query.close();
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
}
