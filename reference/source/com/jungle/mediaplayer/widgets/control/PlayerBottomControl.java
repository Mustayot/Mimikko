package com.jungle.mediaplayer.widgets.control;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import com.jungle.mediaplayer.base.d;
import com.jungle.mediaplayer.c;
import com.jungle.mediaplayer.widgets.MediaPlayerFrame;

/* loaded from: classes.dex */
public class PlayerBottomControl extends FrameLayout {
    private int bsA;
    private boolean bsB;
    private boolean bsC;
    private Runnable bsD;
    private ImageView bsq;
    private ImageView bsr;
    private ImageView bss;
    private TextView bst;
    private TextView bsu;
    private SeekBar bsv;
    private a bsw;
    private MediaPlayerFrame bsx;
    private boolean bsy;
    private boolean bsz;

    public interface a {
        void QP();

        void QQ();
    }

    private void bw(Context context) {
    }

    public PlayerBottomControl(Context context) {
        super(context);
        this.bsy = false;
        this.bsz = false;
        this.bsA = 0;
        this.bsB = false;
        this.bsC = false;
        this.bsD = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.6
            @Override // java.lang.Runnable
            public void run() {
                PlayerBottomControl.this.Rf();
            }
        };
        bw(context);
    }

    public PlayerBottomControl(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.bsy = false;
        this.bsz = false;
        this.bsA = 0;
        this.bsB = false;
        this.bsC = false;
        this.bsD = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.6
            @Override // java.lang.Runnable
            public void run() {
                PlayerBottomControl.this.Rf();
            }
        };
        bw(context);
    }

    public PlayerBottomControl(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.bsy = false;
        this.bsz = false;
        this.bsA = 0;
        this.bsB = false;
        this.bsC = false;
        this.bsD = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.6
            @Override // java.lang.Runnable
            public void run() {
                PlayerBottomControl.this.Rf();
            }
        };
        bw(context);
    }

    public void QZ() {
        hx(c.i.layout_default_player_bottom_control);
    }

    public void hx(int i) {
        View.inflate(getContext(), i, this);
        this.bst = (TextView) findViewById(c.g.player_curr_progress);
        this.bsu = (TextView) findViewById(c.g.player_total_duration);
        this.bsv = (SeekBar) findViewById(c.g.player_progress);
        this.bsr = (ImageView) findViewById(c.g.player_play_or_pause_btn);
        this.bss = (ImageView) findViewById(c.g.player_switch_full_screen);
        this.bsq = (ImageView) findViewById(c.g.player_volume_btn);
        this.bsq.setOnClickListener(new View.OnClickListener() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PlayerBottomControl.this.bsy) {
                    PlayerBottomControl.this.bsx.setVolume(1.0f);
                } else {
                    PlayerBottomControl.this.bsx.setVolume(0.0f);
                }
                PlayerBottomControl.this.bsy = !PlayerBottomControl.this.bsy;
                PlayerBottomControl.this.bsq.setImageResource(PlayerBottomControl.this.bsy ? c.f.ic_player_volume_off_white : c.f.ic_player_volume_white);
            }
        });
        this.bss.setOnClickListener(new View.OnClickListener() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerBottomControl.this.bsw.QQ();
            }
        });
        this.bsr.setOnClickListener(new View.OnClickListener() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerBottomControl.this.bsw.QP();
            }
        });
        this.bsv.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
                if (z) {
                    i(i2, false);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                PlayerBottomControl.this.bsz = true;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                PlayerBottomControl.this.bsz = false;
                i(seekBar.getProgress(), true);
            }

            private void i(int i2, boolean z) {
                int duration = (int) (PlayerBottomControl.this.bsx.getDuration() * (i2 / PlayerBottomControl.this.bsv.getMax()));
                PlayerBottomControl.this.bst.setText(d.bC(duration));
                if (z) {
                    PlayerBottomControl.this.bsx.seekTo(duration);
                }
            }
        });
    }

    public ViewGroup getRightExtraContainer() {
        return (ViewGroup) findViewById(c.g.player_bottom_control_right_extra);
    }

    public void setShowVolumeView(boolean z) {
        this.bsB = z;
    }

    public void cc(boolean z) {
        findViewById(c.g.player_switch_full_screen).setVisibility(z ? 0 : 8);
    }

    public void setOperationHelper(a aVar) {
        this.bsw = aVar;
    }

    public void Ra() {
        Rd();
    }

    public int getPlayPosition() {
        return this.bsA;
    }

    public void QW() {
        this.bsz = false;
    }

    public void Rb() {
        this.bsz = true;
    }

    public void hy(int i) {
        if (this.bsz) {
            aX(i, this.bsx.getDuration());
        }
    }

    public void Rc() {
        this.bsz = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Rd() {
        removeCallbacks(this.bsD);
        this.bsC = false;
    }

    public void setMediaPlayer(MediaPlayerFrame mediaPlayerFrame) {
        this.bsx = mediaPlayerFrame;
        this.bsx.b(new com.jungle.mediaplayer.base.c() { // from class: com.jungle.mediaplayer.widgets.control.PlayerBottomControl.5
            @Override // com.jungle.mediaplayer.base.c
            public void PG() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PJ() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PK() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void xw() {
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onLoading() {
                PlayerBottomControl.this.aX(0, 0);
            }

            @Override // com.jungle.mediaplayer.base.c
            public void a(int i, boolean z, String str) {
                PlayerBottomControl.this.Rd();
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PH() {
                PlayerBottomControl.this.bsr.setImageResource(c.f.ic_player_icon_media_pause);
                PlayerBottomControl.this.Re();
            }

            @Override // com.jungle.mediaplayer.base.c
            public void PI() {
                PlayerBottomControl.this.bsr.setImageResource(c.f.ic_player_icon_media_play);
                PlayerBottomControl.this.Rd();
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onResumed() {
                PlayerBottomControl.this.bsr.setImageResource(c.f.ic_player_icon_media_pause);
                PlayerBottomControl.this.Re();
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onPaused() {
                PlayerBottomControl.this.bsr.setImageResource(c.f.ic_player_icon_media_play);
                PlayerBottomControl.this.Rd();
            }

            @Override // com.jungle.mediaplayer.base.c
            public void onStopped() {
                PlayerBottomControl.this.bsr.setImageResource(c.f.ic_player_icon_media_play);
                PlayerBottomControl.this.Rd();
            }
        });
    }

    public void cd(boolean z) {
        if (z) {
            this.bsq.setVisibility(this.bsB ? 0 : 8);
        } else {
            this.bsq.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Re() {
        if (this.bsC) {
            return;
        }
        post(this.bsD);
        this.bsC = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Rf() {
        postDelayed(this.bsD, 1000L);
        this.bsC = true;
        if (this.bsz || !this.bsx.isPlaying()) {
            return;
        }
        Rg();
    }

    private void Rg() {
        aX(this.bsx.getCurrentPosition(), this.bsx.getDuration());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aX(int i, int i2) {
        if (i < 0) {
            i = 0;
        }
        if (i >= i2) {
            i = i2;
        }
        this.bsA = i;
        if (i2 == 0) {
            this.bsv.setSecondaryProgress(0);
            this.bsv.setProgress(0);
            i = 0;
        } else {
            this.bsv.setSecondaryProgress((int) ((this.bsx.getBufferPercent() / 100.0f) * i2));
            this.bsv.setProgress(i);
            this.bsv.setMax(i2);
        }
        this.bst.setText(d.bC(i));
        this.bsu.setText(d.bC(i2));
    }
}
