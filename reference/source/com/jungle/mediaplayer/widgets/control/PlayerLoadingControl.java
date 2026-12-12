package com.jungle.mediaplayer.widgets.control;

import android.R;
import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.jungle.mediaplayer.c;

/* loaded from: classes.dex */
public class PlayerLoadingControl extends FrameLayout {
    private TextView bsF;
    private ProgressBar bsG;
    private View bsH;
    private View bsI;

    public PlayerLoadingControl(Context context) {
        super(context);
        bw(context);
    }

    public PlayerLoadingControl(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        bw(context);
    }

    public PlayerLoadingControl(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        bw(context);
    }

    private void bw(Context context) {
        View.inflate(context, c.i.layout_player_loading, this);
        this.bsF = (TextView) findViewById(c.g.loading_text);
        this.bsG = (ProgressBar) findViewById(c.g.loading_progress);
        this.bsH = findViewById(c.g.loading_container);
        this.bsI = findViewById(c.g.loading_error_container);
    }

    public void dl(String str) {
        View findViewById = findViewById(c.g.general_msg_container);
        TextView textView = (TextView) findViewById(c.g.error_msg);
        if (TextUtils.isEmpty(str)) {
            textView.setVisibility(8);
            findViewById.setVisibility(0);
            bY(false);
        } else {
            textView.setText(str);
            textView.setVisibility(0);
            findViewById.setVisibility(8);
            bY(true);
        }
    }

    public void bZ(boolean z) {
        this.bsH.setBackgroundResource(z ? R.color.black : c.d.seek_loading_bkg);
        this.bsH.setVisibility(0);
    }

    public void bY(boolean z) {
        this.bsH.setVisibility(8);
        this.bsI.setVisibility(z ? 0 : 8);
    }
}
