package com.jungle.mediaplayer.widgets.control;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.jungle.mediaplayer.c;
import com.mimikko.servant.utils.ResumeUtils;
import java.text.SimpleDateFormat;

/* loaded from: classes.dex */
public class PlayerTopControl extends FrameLayout {
    private a bsJ;
    private Runnable bsK;

    public interface a {
        void QC();
    }

    private void bw(Context context) {
    }

    public PlayerTopControl(Context context) {
        super(context);
        this.bsK = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerTopControl.2
            @Override // java.lang.Runnable
            public void run() {
                PlayerTopControl.this.ce(true);
            }
        };
        bw(context);
    }

    public PlayerTopControl(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.bsK = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerTopControl.2
            @Override // java.lang.Runnable
            public void run() {
                PlayerTopControl.this.ce(true);
            }
        };
        bw(context);
    }

    public PlayerTopControl(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.bsK = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.PlayerTopControl.2
            @Override // java.lang.Runnable
            public void run() {
                PlayerTopControl.this.ce(true);
            }
        };
        bw(context);
    }

    public void QZ() {
        hx(c.i.layout_default_player_top_control);
    }

    public void hx(int i) {
        View.inflate(getContext(), i, this);
        findViewById(c.g.player_back_zone).setOnClickListener(new View.OnClickListener() { // from class: com.jungle.mediaplayer.widgets.control.PlayerTopControl.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerTopControl.this.bsJ.QC();
            }
        });
        ce(false);
    }

    public void setListener(a aVar) {
        this.bsJ = aVar;
    }

    public void show() {
        removeCallbacks(this.bsK);
        ce(true);
        setVisibility(0);
    }

    public void setTitle(String str) {
        ((TextView) findViewById(c.g.player_title)).setText(str);
    }

    public ViewGroup getTitleBarExtraContainer() {
        return (ViewGroup) findViewById(c.g.player_title_extra_container);
    }

    public void Ra() {
        removeCallbacks(this.bsK);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ce(boolean z) {
        ((TextView) findViewById(c.g.player_system_time)).setText(new SimpleDateFormat("HH:mm").format(Long.valueOf(System.currentTimeMillis())));
        if (z) {
            postDelayed(this.bsK, ResumeUtils.dka);
        }
    }

    public void hide() {
        setVisibility(8);
        removeCallbacks(this.bsK);
    }
}
