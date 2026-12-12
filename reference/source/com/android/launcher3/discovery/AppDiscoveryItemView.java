package com.android.launcher3.discovery;

import android.content.Context;
import android.support.annotation.NonNull;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.android.launcher3.ba;
import java.text.DecimalFormat;
import java.text.NumberFormat;

/* loaded from: classes.dex */
public class AppDiscoveryItemView extends RelativeLayout {
    private static boolean TZ = false;
    private ImageView Ua;
    private TextView Ub;
    private TextView Uc;
    private RatingView Ud;
    private TextView Ue;
    private TextView Uf;
    private View.OnLongClickListener Ug;

    public AppDiscoveryItemView(Context context) {
        this(context, null);
    }

    public AppDiscoveryItemView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AppDiscoveryItemView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.Ua = (ImageView) findViewById(ba.j.image);
        this.Ub = (TextView) findViewById(ba.j.title);
        this.Uc = (TextView) findViewById(ba.j.rating);
        this.Ud = (RatingView) findViewById(ba.j.rating_view);
        this.Uf = (TextView) findViewById(ba.j.price);
        this.Ue = (TextView) findViewById(ba.j.review_count);
    }

    public void a(View.OnClickListener onClickListener, View.AccessibilityDelegate accessibilityDelegate, View.OnLongClickListener onLongClickListener) {
        setOnClickListener(onClickListener);
        this.Ua.setOnClickListener(onClickListener);
        setAccessibilityDelegate(accessibilityDelegate);
        this.Ug = onLongClickListener;
    }

    public void a(@NonNull a aVar) {
        setTag(aVar);
        this.Ua.setTag(aVar);
        this.Ua.setImageBitmap(aVar.zi);
        this.Ua.setOnLongClickListener(aVar.pe() ? this.Ug : null);
        this.Ub.setText(aVar.title);
        this.Uf.setText(aVar.TW != null ? aVar.TW : "");
        this.Ue.setVisibility(TZ ? 0 : 8);
        if (aVar.TR >= 0.0f) {
            this.Uc.setText(new DecimalFormat("#.0").format(aVar.TR));
            this.Ud.setRating(aVar.TR);
            this.Ud.setVisibility(0);
            String format = NumberFormat.getInstance().format(aVar.TT);
            this.Ue.setText("(" + format + ")");
            return;
        }
        this.Ud.setVisibility(8);
        this.Uc.setText("");
        this.Ue.setText("");
    }
}
