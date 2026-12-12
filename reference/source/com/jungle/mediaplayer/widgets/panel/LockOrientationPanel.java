package com.jungle.mediaplayer.widgets.panel;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import com.jungle.mediaplayer.c;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;

/* loaded from: classes.dex */
public class LockOrientationPanel extends FrameLayout implements View.OnClickListener {
    private boolean amI;
    private ImageView bsO;
    private TextView bsP;
    private a bsQ;
    private Runnable bsR;

    public interface a {
        void cb(boolean z);
    }

    public LockOrientationPanel(Context context) {
        super(context);
        this.amI = false;
        this.bsR = new Runnable() { // from class: com.jungle.mediaplayer.widgets.panel.LockOrientationPanel.1
            @Override // java.lang.Runnable
            public void run() {
                LockOrientationPanel.this.setVisibility(8);
            }
        };
        bw(context);
    }

    public LockOrientationPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.amI = false;
        this.bsR = new Runnable() { // from class: com.jungle.mediaplayer.widgets.panel.LockOrientationPanel.1
            @Override // java.lang.Runnable
            public void run() {
                LockOrientationPanel.this.setVisibility(8);
            }
        };
        bw(context);
    }

    public LockOrientationPanel(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.amI = false;
        this.bsR = new Runnable() { // from class: com.jungle.mediaplayer.widgets.panel.LockOrientationPanel.1
            @Override // java.lang.Runnable
            public void run() {
                LockOrientationPanel.this.setVisibility(8);
            }
        };
        bw(context);
    }

    private void bw(Context context) {
        View.inflate(context, c.i.layout_lock_orientation_panel, this);
        this.bsO = (ImageView) findViewById(c.g.lock_icon);
        this.bsP = (TextView) findViewById(c.g.lock_tips);
        setClickable(true);
        setOnClickListener(this);
    }

    public void setLockChangedListener(a aVar) {
        this.bsQ = aVar;
    }

    public void Ra() {
        removeCallbacks(this.bsR);
    }

    private void Ri() {
        this.bsO.setImageResource(c.f.ic_player_lock_open_white);
        this.bsP.setText(c.j.lock_orientation);
        Rl();
    }

    private void Rj() {
        this.bsO.setImageResource(c.f.ic_player_lock_outline_white);
        this.bsP.setText(c.j.unlock_orientation);
        Rl();
    }

    public boolean isLocked() {
        return this.amI;
    }

    public void Rk() {
        if (!this.amI) {
            Ri();
        } else {
            Rj();
        }
    }

    private void Rl() {
        removeCallbacks(this.bsR);
        postDelayed(this.bsR, FloatBallView.cfW);
        setVisibility(0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.amI = !this.amI;
        Rk();
        if (this.bsQ != null) {
            this.bsQ.cb(this.amI);
        }
    }
}
