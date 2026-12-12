package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.BitmapFactory;
import com.android.launcher3.ad;
import com.android.launcher3.compat.r;
import com.android.launcher3.model.l;
import com.android.launcher3.model.p;
import com.android.launcher3.widget.f;
import com.android.launcher3.y;
import def.ayz;
import def.azb;
import def.ib;
import def.is;
import def.jr;
import java.util.List;

/* compiled from: MimikkoSpecWidgetsProvider.java */
/* loaded from: classes2.dex */
public class c {
    private ad csB;
    private y csC;
    private Context kK;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(f fVar) {
        return fVar != null;
    }

    public c(Context context, y yVar) {
        this.kK = context;
        this.csC = yVar;
        this.csB = ad.T(this.kK);
    }

    public List<f> lO(int i) {
        List<ayz> c = azb.amd().c(this.kK.getResources());
        final boolean fz = com.mimikko.mimikkoui.servant_library.utils.b.fz(this.kK);
        final boolean Xo = com.mimikko.common.b.Xo();
        return ib.c(c).j(new is() { // from class: com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k
            @Override // def.is
            public final Object apply(Object obj) {
                f a;
                a = c.this.a(fz, Xo, (ayz) obj);
                return a;
            }
        }).d(new jr() { // from class: com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.-$$Lambda$c$Iqn4yVcOrPDjxOraPd1qoNZ_h2s
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = c.a((f) obj);
                return a;
            }
        }).ve();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ f a(final boolean z, final boolean z2, ayz ayzVar) {
        l lVar = new l(this.kK.getPackageName());
        lVar.packageName = ayzVar.getPackageName();
        lVar.title = ayzVar.getTitle();
        lVar.zj = ayzVar.alZ();
        lVar.zi = BitmapFactory.decodeResource(this.kK.getResources(), this.kK.getResources().getIdentifier(ayzVar.ama(), "drawable", this.kK.getPackageName()));
        List ve = ib.c(ayzVar.amc()).j(new is() { // from class: com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM
            @Override // def.is
            public final Object apply(Object obj) {
                p e;
                e = c.this.e((ComponentName) obj);
                return e;
            }
        }).d(new jr() { // from class: com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.-$$Lambda$c$QPZ_iTFyIJ8DBcyVp2r-aLaGyvk
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean b;
                b = c.b(z, (p) obj);
                return b;
            }
        }).d(new jr() { // from class: com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.-$$Lambda$c$GvSeIK-xTx4g-pkxGPJAyiY1tf0
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = c.a(z2, (p) obj);
                return a;
            }
        }).ve();
        if (ve == null || ve.isEmpty()) {
            return null;
        }
        f fVar = new f(lVar, ve);
        fVar.apf = ayzVar.amb();
        return fVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ p e(ComponentName componentName) {
        MimikkoSpecLauncherAppWidgetProviderInfo g = a.alW().g(componentName, null);
        g.provider = componentName;
        return new p(g, this.kK.getPackageManager(), this.csB.kA(), r.oY());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean b(boolean z, p pVar) {
        return ((MimikkoSpecLauncherAppWidgetProviderInfo) pVar.afg).csA != 8215 || z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(boolean z, p pVar) {
        return !(a.alW().d(pVar.afg.provider) == 16) || z;
    }
}
