/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.alv
 * 原始类名 : SystemImplMediaPlayer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/alv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import com.jungle.mediaplayer.base.VideoInfo;
import java.io.IOException;
import java.util.Locale;

/* compiled from: SystemImplMediaPlayer.java */
/* loaded from: classes3.dex */
public class SystemImplMediaPlayer extends BaseMediaPlayer {
    protected MediaPlayer brd;
    private Runnable bre;
    private MediaPlayer.OnPreparedListener brf;
    private MediaPlayer.OnSeekCompleteListener brg;
    private MediaPlayer.OnCompletionListener brh;
    private MediaPlayer.OnVideoSizeChangedListener bri;
    private MediaPlayer.OnBufferingUpdateListener brj;
    private MediaPlayer.OnErrorListener brk;

    public alv(Context context) {
        this(context, new MockMediaRender());
    }

    public alv(Context context, alw alwVar) {
        super(context, alwVar);
        this.bre = new Runnable() { // from class: def.alv.1
            @Override // java.lang.Runnable
            public void run() {
                alv.this.bqP = true;
                alv.this.Qd();
            }
        };
        this.brf = new MediaPlayer.OnPreparedListener() { // from class: def.alv.2
            @Override // android.media.MediaPlayer.OnPreparedListener
            public void onPrepared(MediaPlayer mediaPlayer) {
                bgl.e("BaseMediaPlayer", "**SUCCESS** Video Prepared Complete!");
                alv.this.bqW = false;
                alv.this.bqR = true;
                alv.this.bqP = false;
                if (alv.this.bqK.Qm() || !alv.this.bqK.Qn()) {
                    alv.this.bqW = true;
                } else {
                    alv.this.PS();
                }
                alv.this.Qi();
                alv.this.Qa();
            }
        };
        this.brg = new MediaPlayer.OnSeekCompleteListener() { // from class: def.alv.3
            @Override // android.media.MediaPlayer.OnSeekCompleteListener
            public void onSeekComplete(MediaPlayer mediaPlayer) {
                alv.this.aK.postDelayed(new Runnable() { // from class: def.alv.3.1
                    @Override // java.lang.Runnable
                    public void run() {
                        alv.this.aK.removeCallbacks(alv.this.bre);
                        alv.this.bqP = false;
                        alv.this.Qe();
                    }
                }, 100L);
            }
        };
        this.brh = new MediaPlayer.OnCompletionListener() { // from class: def.alv.4
            @Override // android.media.MediaPlayer.OnCompletionListener
            public void onCompletion(MediaPlayer mediaPlayer) {
                bgl.e("BaseMediaPlayer", "Video Play Complete!");
                mediaPlayer.seekTo(0);
                alv.this.Qc();
            }
        };
        this.bri = new MediaPlayer.OnVideoSizeChangedListener() { // from class: def.alv.5
            @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
            public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i, int i2) {
                alv.this.bqN = mediaPlayer.getVideoWidth();
                alv.this.bqO = mediaPlayer.getVideoHeight();
                alv.this.PY();
                alv.this.bqS = true;
                alv.this.Qj();
            }
        };
        this.brj = new MediaPlayer.OnBufferingUpdateListener() { // from class: def.alv.6
            @Override // android.media.MediaPlayer.OnBufferingUpdateListener
            public void onBufferingUpdate(MediaPlayer mediaPlayer, int i) {
                alv.this.bqT = i;
            }
        };
        this.brk = new MediaPlayer.OnErrorListener() { // from class: def.alv.7
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                String format = String.format(Locale.getDefault(), "what = %d (%s), extra = %d (%s)", Integer.valueOf(i), i != 1 ? i != 100 ? "!" : "MEDIA_ERROR_SERVER_DIED" : "MEDIA_ERROR_UNKNOWN", Integer.valueOf(i2), i2 != -1010 ? i2 != -1007 ? i2 != -1004 ? i2 != -110 ? "!" : "MEDIA_ERROR_TIMED_OUT" : "MEDIA_ERROR_IO" : "MEDIA_ERROR_MALFORMED" : "MEDIA_ERROR_UNSUPPORTED");
                bgl.e("BaseMediaPlayer", format);
                alv.this.m(i, format);
                return true;
            }
        };
    }

    private void init() {
        this.brd = new MediaPlayer();
        this.brd.setAudioStreamType(3);
        this.brd.setOnErrorListener(this.brk);
        this.brd.setOnPreparedListener(this.brf);
        this.brd.setOnCompletionListener(this.brh);
        this.brd.setOnSeekCompleteListener(this.brg);
        this.brd.setOnBufferingUpdateListener(this.brj);
        this.brd.setOnVideoSizeChangedListener(this.bri);
    }

    @Override // def.alu
    public void b(VideoInfo videoInfo) {
        if (this.brd != null) {
            destroy();
        }
        init();
        super.b(videoInfo);
        bgl.d("BaseMediaPlayer", "Reset MediaPlayer!");
        this.brd.setDisplay(null);
        this.brd.reset();
        try {
            this.brd.setDataSource(this.mContext, Uri.parse(videoInfo.PQ()));
        } catch (IOException e) {
            e.printStackTrace();
        }
        bgl.d("BaseMediaPlayer", "Prepare MediaPlayer! url=" + videoInfo.PQ());
        try {
            this.brd.prepareAsync();
            Qb();
            PZ();
        } catch (Exception e2) {
            e2.printStackTrace();
            b(-1, false, "Video PrepareAsync FAILED! Video might be damaged!!");
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public void pause() {
        if (this.brd != null && this.bqR && this.brd.isPlaying()) {
            this.brd.pause();
            this.bqY = true;
            Qf();
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public void resume() {
        bgl.d("BaseMediaPlayer", "resume: mMediaPlayer=" + this.brd + ", mMediaPlayerIsPrepared=" + this.bqR + ", isRenderValid=" + this.bqK.Qn());
        if (this.brd != null && this.bqR && this.bqK.Qn()) {
            this.bqY = false;
            this.brd.start();
            Qg();
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public void stop() {
        if (this.brd == null) {
            return;
        }
        this.bqY = false;
        this.bqR = false;
        this.brd.stop();
        Qh();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void seekTo(int i) {
        if (this.brd != null) {
            if (i < 0) {
                i = 0;
            }
            this.bqY = false;
            this.brd.seekTo(i);
            this.aK.postDelayed(this.bre, 300L);
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public void setVolume(float f) {
        if (this.brd != null) {
            this.brd.setVolume(f, f);
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getDuration() {
        if (this.brd != null) {
            return this.brd.getDuration();
        }
        return 0;
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getCurrentPosition() {
        if (this.brd != null) {
            return this.brd.getCurrentPosition();
        }
        return 0;
    }

    @Override // def.alu, com.jungle.mediaplayer.base.b
    public void destroy() {
        super.destroy();
        Qi();
        if (this.brd != null) {
            stop();
            this.brd.setDisplay(null);
            this.brd.reset();
            this.brd.release();
            this.brd = null;
        }
    }

    @Override // def.alu
    public boolean PR() {
        return this.brd != null;
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isPlaying() {
        return this.brd != null && this.brd.isPlaying();
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isPaused() {
        return this.bqY;
    }

    @Override // def.alu
    protected void PS() {
        if (this.bqR) {
            try {
                this.bqK.a(this.brd);
            } catch (Exception e) {
                e.printStackTrace();
            }
            this.brd.setScreenOnWhilePlaying(true);
            this.brd.start();
            this.brd.seekTo(0);
            Qj();
        }
    }

    @Override // def.alu
    protected void PT() {
        if (this.brd != null) {
            this.bqK.b(this.brd);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Qi() {
        this.aK.removeCallbacks(this.bqZ);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Qj() {
        if (this.bqM == null) {
            return;
        }
        int currentPosition = this.bqM.getCurrentPosition();
        if (this.brd == null || !this.bqR || !this.bqS || currentPosition <= 0) {
            return;
        }
        this.brd.seekTo(currentPosition);
    }
}
