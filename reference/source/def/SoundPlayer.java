/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blf
 * 原始类名 : SoundPlayer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.android.schedulers.AndroidSchedulers;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.io.File;

/* compiled from: SoundPlayer.java */
/* loaded from: classes3.dex */
public class SoundPlayer implements MediaPlayer.OnPreparedListener {
    private static final String TAG = "SoundPlayer";
    private static final StreamType djR = StreamType.STREAM_MUSIC;
    private MediaPlayer brd = new MediaPlayer();
    private Context mContext;

    public blf(Context context) {
        this.mContext = context;
        this.brd.setOnPreparedListener(this);
    }

    public void release() {
        this.brd.release();
    }

    @SuppressLint({"CheckResult"})
    public void a(String str, int i, final boolean z, boolean z2) {
        final StreamType oM = oM(i);
        if (this.brd.isPlaying()) {
            bjm.e(TAG, "in play mediaPlayer is playing, ignore. path" + str);
        }
        bjm.i(TAG, "in play path:" + str + ", streamType=" + oM + ", decrypt=" + z2 + ", isLoop=" + z);
        if (oM == null) {
            oM = djR;
        }
        if (!z2) {
            a(str, oM, false, z);
        } else if (bgw.ih(str)) {
            Observable.just(new File(str)).map(new Function() { // from class: def.-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    String ae;
                    ae = blf.this.ae((File) obj);
                    return ae;
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: def.-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    blf.this.a(oM, z, (String) obj);
                }
            }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ String ae(File file) throws Exception {
        return com.mimikko.common.utils.a.b(this.mContext, file, bgw.ik(file.getPath()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(StreamType streamType, boolean z, String str) throws Exception {
        a(str, streamType, true, z);
    }

    public void stop() {
        if (this.brd != null) {
            this.brd.stop();
        }
    }

    private void a(final String str, StreamType streamType, boolean z, boolean z2) {
        if (TextUtils.isEmpty(str) || streamType == null || this.brd == null) {
            Log.e(TAG, "in playMedia filePath is empty or effectStreamType is null or mediaPlayer is null.");
            return;
        }
        try {
            this.brd.reset();
            this.brd.setLooping(z2);
            this.brd.setAudioStreamType(streamType.getSystemStreamType());
            Uri parse = Uri.parse(str);
            if (TextUtils.isEmpty(parse.getScheme())) {
                this.brd.setDataSource(str);
            } else {
                this.brd.setDataSource(this.mContext, parse);
            }
            this.brd.prepareAsync();
            if (z) {
                this.brd.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: def.-$$Lambda$blf$A2dITYxilAeZqNc4vlUXPFhryMI
                    @Override // android.media.MediaPlayer.OnCompletionListener
                    public final void onCompletion(MediaPlayer mediaPlayer) {
                        bgw.deleteFile(str);
                    }
                });
            }
        } catch (Exception e) {
            bgl.e(TAG, "playMedia filePath=" + str + ", isDelete=" + z, e);
        }
    }

    private StreamType oM(int i) {
        for (StreamType streamType : StreamType.values()) {
            if (streamType.getType() == i) {
                return streamType;
            }
        }
        return null;
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public void onPrepared(MediaPlayer mediaPlayer) {
        mediaPlayer.start();
    }
}
