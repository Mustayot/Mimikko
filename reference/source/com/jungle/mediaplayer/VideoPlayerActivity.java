package com.jungle.mediaplayer;

import android.content.res.Configuration;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.v7.app.AppCompatActivity;
import android.text.TextUtils;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.jungle.mediaplayer.base.VideoInfo;
import com.jungle.mediaplayer.c;
import com.jungle.mediaplayer.widgets.JungleMediaPlayer;
import def.bgl;

/* loaded from: classes.dex */
public class VideoPlayerActivity extends AppCompatActivity {
    private static final String TAG = "VideoPlayerActivity";
    static final String bqr = "extra_video_url";
    static final String bqs = "is_need_cache";
    static final String bqt = "extra_video_name";
    private static final String bqu = "save_key_video_info";
    private JungleMediaPlayer bqv;
    private boolean bqw = false;
    private String bqx;

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        setContentView(c.i.activity_video_player);
        String stringExtra = getIntent().getStringExtra(bqt);
        if (!TextUtils.isEmpty(stringExtra)) {
            setTitle(stringExtra);
        } else {
            setTitle(c.j.player_video_name);
        }
        PC();
        int i = 0;
        boolean booleanExtra = getIntent().getBooleanExtra(bqs, false);
        String stringExtra2 = getIntent().getStringExtra(bqr);
        this.bqx = stringExtra2;
        if (booleanExtra) {
            this.bqx = d.br(this).dj(stringExtra2);
        }
        bgl.d(TAG, "onCreate: sourceUrl=" + stringExtra2 + ", mVideoUrl=" + this.bqx);
        VideoInfo videoInfo = bundle != null ? (VideoInfo) bundle.getParcelable(bqu) : null;
        if (videoInfo != null && TextUtils.equals(this.bqx, videoInfo.PQ())) {
            i = videoInfo.getCurrentPosition();
        }
        hq(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hq(int i) {
        this.bqv.b(new VideoInfo(this.bqx), i);
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putParcelable(bqu, new VideoInfo(this.bqx, this.bqv.getCurrentPosition()));
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            getWindow().getDecorView().setSystemUiVisibility(5894);
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.bqv.resume();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        this.bqv.pause();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.bqv.destroy();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (configuration.orientation == 2) {
            bW(true);
        } else if (configuration.orientation == 1) {
            bW(false);
        }
    }

    private void bW(boolean z) {
        if (this.bqw == z) {
            return;
        }
        this.bqw = z;
        bX(z);
    }

    private void bX(boolean z) {
        ViewGroup.LayoutParams layoutParams = this.bqv.getLayoutParams();
        layoutParams.height = -1;
        this.bqv.setLayoutParams(layoutParams);
    }

    private void PC() {
        getResources().getDisplayMetrics();
        FrameLayout frameLayout = (FrameLayout) findViewById(c.g.adjust_panel_container);
        this.bqv = (JungleMediaPlayer) findViewById(c.g.media_player);
        this.bqv.setAdjustPanelContainer(frameLayout);
        this.bqv.setAutoReloadWhenError(false);
        this.bqv.setPlayerListener(new com.jungle.mediaplayer.widgets.a() { // from class: com.jungle.mediaplayer.VideoPlayerActivity.1
            @Override // com.jungle.mediaplayer.widgets.a, com.jungle.mediaplayer.widgets.JungleMediaPlayer.a
            public void PD() {
                if (VideoPlayerActivity.this.bqv.isFullscreen()) {
                    VideoPlayerActivity.this.bqv.ca(false);
                } else {
                    VideoPlayerActivity.this.finish();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.a, com.jungle.mediaplayer.widgets.JungleMediaPlayer.a
            public void hr(int i) {
                super.hr(i);
                bgl.d(VideoPlayerActivity.TAG, "onReplayMedia...");
                VideoPlayerActivity.this.hq(0);
            }

            @Override // com.jungle.mediaplayer.widgets.a, com.jungle.mediaplayer.base.c
            public void a(int i, boolean z, String str) {
                super.a(i, z, str);
            }
        });
        bX(false);
    }
}
