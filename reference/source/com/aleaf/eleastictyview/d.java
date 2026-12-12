package com.aleaf.eleastictyview;

import android.graphics.Canvas;
import android.view.MotionEvent;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* compiled from: ElasticityScrollable.java */
/* loaded from: classes.dex */
public interface d {
    public static final int HORIZONTAL = 0;
    public static final int VERTICAL = 1;

    /* compiled from: ElasticityScrollable.java */
    @Retention(RetentionPolicy.SOURCE)
    public @interface a {
    }

    boolean b(MotionEvent motionEvent);

    void c(Canvas canvas);

    boolean ej();

    void ek();
}
