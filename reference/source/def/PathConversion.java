/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcm
 * 原始类名 : PathConversion
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.media.MediaPlayer;
import android.support.annotation.NonNull;
import android.support.annotation.WorkerThread;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import java.io.File;

/* compiled from: PathConversion.java */
/* loaded from: classes3.dex */
public class PathConversion {
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cDY;
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cEj;
    private com.mimikko.mimikkoui.photo_process.album.e<String> cFf;

    public bcm(com.mimikko.mimikkoui.photo_process.album.e<Long> eVar, com.mimikko.mimikkoui.photo_process.album.e<String> eVar2, com.mimikko.mimikkoui.photo_process.album.e<Long> eVar3) {
        this.cEj = eVar;
        this.cFf = eVar2;
        this.cDY = eVar3;
    }

    @WorkerThread
    @NonNull
    public AlbumFile hx(String str) {
        int i;
        File file = new File(str);
        String name = file.getName();
        AlbumFile albumFile = new AlbumFile();
        albumFile.setPath(str);
        albumFile.setName(name);
        if (name.contains(".")) {
            name = name.split("\\.")[0];
        }
        albumFile.setTitle(name);
        albumFile.setBucketName(file.getParentFile().getName());
        String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(MimeTypeMap.getFileExtensionFromUrl(str));
        albumFile.setMimeType(mimeTypeFromExtension);
        long currentTimeMillis = System.currentTimeMillis();
        albumFile.cq(currentTimeMillis);
        albumFile.cr(currentTimeMillis);
        albumFile.setSize(file.length());
        if (TextUtils.isEmpty(mimeTypeFromExtension)) {
            i = 0;
        } else {
            i = mimeTypeFromExtension.contains("video") ? 2 : 0;
            if (mimeTypeFromExtension.contains(SocializeProtocolConstants.IMAGE)) {
                i = 1;
            }
        }
        albumFile.mu(i);
        if (this.cEj != null && this.cEj.aN(Long.valueOf(file.length()))) {
            albumFile.setEnable(false);
        }
        if (this.cFf != null && this.cFf.aN(mimeTypeFromExtension)) {
            albumFile.setEnable(false);
        }
        if (i == 2) {
            MediaPlayer mediaPlayer = new MediaPlayer();
            try {
                mediaPlayer.setDataSource(str);
                mediaPlayer.prepare();
                albumFile.setDuration(mediaPlayer.getDuration());
                albumFile.setWidth(mediaPlayer.getVideoWidth());
                albumFile.setHeight(mediaPlayer.getVideoHeight());
            } catch (Exception unused) {
            } catch (Throwable th) {
                mediaPlayer.release();
                throw th;
            }
            mediaPlayer.release();
            if (this.cDY != null && this.cDY.aN(Long.valueOf(albumFile.getDuration()))) {
                albumFile.setEnable(false);
            }
        }
        return albumFile;
    }
}
