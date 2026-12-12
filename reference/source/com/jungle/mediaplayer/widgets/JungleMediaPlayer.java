package com.jungle.mediaplayer.widgets;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.AttributeSet;
import android.view.SurfaceView;
import android.view.View;
import com.jungle.mediaplayer.base.VideoInfo;
import com.jungle.mediaplayer.base.c;
import com.jungle.mediaplayer.c;
import com.mimikko.servant.service.ServantControllerService;
import def.alu;
import def.alv;
import def.alw;
import def.aly;
import def.bgl;
import java.util.Locale;

/* loaded from: classes.dex */
public class JungleMediaPlayer extends MediaPlayerFrame {
    private static final String TAG = "JungleMediaPlayer";
    private boolean brA;
    private boolean brB;
    private b brC;
    private Runnable brD;
    private c brE;
    private alu bry;
    private a brz;

    public interface a extends c {
        void PD();

        void QE();

        void hr(int i);

        void hv(int i);

        void m(boolean z, boolean z2);
    }

    private static class b {
        public VideoInfo bqM;
        public int brG;

        public b(VideoInfo videoInfo, int i) {
            this.bqM = videoInfo;
            this.brG = i;
        }
    }

    public JungleMediaPlayer(Context context) {
        this(context, (AttributeSet) null, 0);
    }

    public JungleMediaPlayer(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public JungleMediaPlayer(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.brA = false;
        this.brB = false;
        this.brD = new Runnable() { // from class: com.jungle.mediaplayer.widgets.JungleMediaPlayer.2
            @Override // java.lang.Runnable
            public void run() {
                bgl.e(JungleMediaPlayer.TAG, "Auto-Reload Failed, Will Show Error!");
                JungleMediaPlayer.this.bY(true);
            }
        };
        this.brE = new c() { // from class: com.jungle.mediaplayer.widgets.JungleMediaPlayer.3
            @Override // com.jungle.mediaplayer.base.c
            public void PH() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PI() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onPaused() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onResumed() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onStopped() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onLoading() {
                if (JungleMediaPlayer.this.brB) {
                    JungleMediaPlayer.this.bZ(false);
                    JungleMediaPlayer.this.brB = false;
                } else {
                    JungleMediaPlayer.this.bZ(true);
                }
            }

            @Override // com.jungle.mediaplayer.base.c
            public void xw() {
                JungleMediaPlayer.this.bY(true);
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PG() {
                JungleMediaPlayer.this.QI();
                JungleMediaPlayer.this.brN.cd(JungleMediaPlayer.this.brQ);
            }

            @Override // com.jungle.mediaplayer.base.c
            public void a(int i2, boolean z, String str) {
                if (JungleMediaPlayer.this.brA && z) {
                    JungleMediaPlayer.this.brB = true;
                    JungleMediaPlayer.this.bZ(false);
                    int playPosition = JungleMediaPlayer.this.brN.getPlayPosition();
                    bgl.e(JungleMediaPlayer.TAG, String.format(Locale.getDefault(), "Error! But Will Auto-Reload, playPosition = %d!!!", Integer.valueOf(playPosition)));
                    JungleMediaPlayer.this.brz.hv(playPosition);
                    JungleMediaPlayer.this.postDelayed(JungleMediaPlayer.this.brD, ServantControllerService.diH);
                    return;
                }
                bgl.e(JungleMediaPlayer.TAG, "Error! But Not Auto-Reload, Will Show Error!");
                JungleMediaPlayer.this.bY(true);
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PJ() {
                JungleMediaPlayer.this.bZ(false);
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PK() {
                JungleMediaPlayer.this.QI();
            }
        };
        init(context);
    }

    private void init(Context context) {
        if (isInEditMode()) {
            return;
        }
        View.inflate(context, c.i.layout_jungle_media_player, getMediaRootLayout());
        Qz();
        PC();
        requestFocus();
    }

    private void Qz() {
        this.brM.QZ();
        this.brN.QZ();
        findViewById(c.g.loading_error_container).setOnClickListener(new View.OnClickListener() { // from class: com.jungle.mediaplayer.widgets.JungleMediaPlayer.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int playPosition = JungleMediaPlayer.this.brN.getPlayPosition();
                bgl.d(JungleMediaPlayer.TAG, String.format(Locale.getDefault(), "Will Replay Media From Position: %d.", Integer.valueOf(playPosition)));
                JungleMediaPlayer.this.brz.hr(playPosition);
            }
        });
    }

    private void PC() {
        this.bry = a(new aly((SurfaceView) findViewById(c.g.player_surface)));
        this.bry.b(this.brE);
        this.brN.setMediaPlayer(this);
    }

    protected alu a(alw alwVar) {
        return new alv(getContext(), alwVar);
    }

    public void setPlayerListener(a aVar) {
        this.brz = aVar;
        this.bry.b(aVar);
    }

    public void setAutoReloadWhenError(boolean z) {
        this.brA = z;
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame, com.jungle.mediaplayer.base.b
    public void destroy() {
        super.destroy();
        removeCallbacks(this.brD);
        this.bry.destroy();
    }

    public void c(VideoInfo videoInfo) {
        a(videoInfo, 0, 0);
    }

    public void b(VideoInfo videoInfo, int i) {
        a(videoInfo, i, 0);
    }

    public void a(VideoInfo videoInfo, int i, int i2) {
        videoInfo.ht(i);
        this.brC = new b(videoInfo, i2);
        QA();
    }

    private void QA() {
        QO();
        this.brN.QW();
        this.brK.QW();
        removeCallbacks(this.brD);
        if (!VideoInfo.a(this.brC.bqM)) {
            bY(true);
            return;
        }
        bY(false);
        this.bry.b(this.brC.bqM);
        if (this.brC.brG > 0) {
            QN();
        }
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isPaused() {
        return this.bry.isPaused();
    }

    public boolean PR() {
        return this.bry != null && this.bry.PR();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void setVolume(float f) {
        this.bry.setVolume(f);
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getDuration() {
        return this.bry.getDuration();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void seekTo(int i) {
        this.bry.seekTo(i);
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isPlaying() {
        return this.bry != null && this.bry.isPlaying();
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean PN() {
        return this.bry.PN();
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getCurrentPosition() {
        return this.bry.getCurrentPosition();
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getBufferPercent() {
        return this.bry.getBufferPercent();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void pause() {
        if (isLoading()) {
            return;
        }
        bgl.d(TAG, "pause: ");
        this.bry.pause();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void resume() {
        if (isLoading()) {
            return;
        }
        bgl.d(TAG, "resume: ");
        this.bry.resume();
    }

    @Override // com.jungle.mediaplayer.base.b
    public void stop() {
        QO();
        bgl.d(TAG, "stop: ");
        this.bry.stop();
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isLoading() {
        return this.bry.isLoading();
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean PM() {
        return this.bry.PM();
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    public void b(com.jungle.mediaplayer.base.c cVar) {
        this.bry.b(cVar);
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    protected void l(boolean z, boolean z2) {
        this.brz.m(this.brQ, z2);
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    protected void aW(int i, int i2) {
        this.bry.c(i, i2, false);
    }

    public void setAutoResume(boolean z) {
        this.bry.setAutoResume(z);
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    protected boolean QB() {
        if (this.bry.getCurrentPosition() < this.brC.brG * 1000) {
            return false;
        }
        stop();
        this.brz.QE();
        return true;
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    protected void d(int i, float f) {
        int duration = getDuration();
        int measuredWidth = (int) (duration * (f / this.brI.getMeasuredWidth()));
        int i2 = i + measuredWidth;
        if (i2 < 0) {
            i2 = 0;
        } else if (i2 > duration) {
            i2 = duration;
        }
        this.brK.a(measuredWidth > 0, i2, duration);
        this.brN.hy(i2);
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    protected void e(int i, float f) {
        seekTo(i);
        if (isPlaying()) {
            return;
        }
        resume();
    }

    @Override // com.jungle.mediaplayer.widgets.control.PlayerTopControl.a
    public void QC() {
        this.brz.PD();
    }

    @Override // com.jungle.mediaplayer.widgets.MediaPlayerFrame
    public Bitmap QD() {
        return super.QD();
    }
}
