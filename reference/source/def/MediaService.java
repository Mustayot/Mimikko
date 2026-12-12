/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ble
 * 原始类名 : MediaService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ble.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.util.Log;
import com.mimikko.mimikkoui.servant_service.MediaInfo;
import com.mimikko.servant.service.BootstrapService;

/* compiled from: MediaService.java */
/* loaded from: classes3.dex */
public class MediaService extends com.mimikko.servant.service.a {
    private static final String TAG = "MediaService";
    public static final String djL = "media";
    public static final String djM = "media_play";
    public static final String djN = "media_stop";
    public static final String djO = "media_info";
    public static final String djP = "media_decrypt";
    private blf djQ;

    @Override // com.mimikko.servant.service.a
    public String ayt() {
        return "media";
    }

    public ble(BootstrapService bootstrapService) {
        super(bootstrapService);
        this.djQ = null;
    }

    @Override // com.mimikko.servant.service.a
    public void onCreate() {
        super.onCreate();
        bgl.d(TAG, "onCreate: ");
        this.djQ = new SoundPlayer(this.diF);
    }

    @Override // com.mimikko.servant.service.a
    public void onDestroy() {
        bgl.d(TAG, "onDestroy: ");
        this.djQ.release();
        super.onDestroy();
    }

    @Override // com.mimikko.servant.service.a
    public void b(@NonNull String str, @NonNull Intent intent) {
        char c;
        int hashCode = str.hashCode();
        if (hashCode != 1939743407) {
            if (hashCode == 1939840893 && str.equals(djN)) {
                c = 1;
            }
            c = 65535;
        } else {
            if (str.equals(djM)) {
                c = 0;
            }
            c = 65535;
        }
        switch (c) {
            case 0:
                MediaInfo mediaInfo = (MediaInfo) intent.getParcelableExtra(djO);
                if (mediaInfo != null) {
                    a(mediaInfo.getPath(), mediaInfo.getStreamType(), mediaInfo.isLoop(), mediaInfo.isDecrypt());
                    break;
                }
                break;
            case 1:
                this.djQ.stop();
                break;
        }
    }

    public void a(String str, int i, boolean z, boolean z2) {
        this.djQ.a(str, i, z, z2);
    }

    public static void playSound(@NonNull Context context, @NonNull MediaInfo mediaInfo) {
        bgl.d("MediaPlayer", mediaInfo + "");
        try {
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.putExtra(com.mimikko.servant.service.a.diE, djM);
            intent.putExtra(djO, mediaInfo);
            intent.setAction("media");
            context.startService(intent);
        } catch (SecurityException e) {
            Log.e(TAG, "playSound", e);
        }
    }

    public static void stopPlaySound(Context context) {
        try {
            Intent intent = new Intent(context, (Class<?>) BootstrapService.class);
            intent.putExtra(com.mimikko.servant.service.a.diE, djN);
            intent.setAction("media");
            context.startService(intent);
        } catch (Exception e) {
            Log.e(TAG, "stopMediaPlayer", e);
        }
    }
}
