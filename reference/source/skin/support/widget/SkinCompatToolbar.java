package skin.support.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.annotation.DrawableRes;
import android.support.annotation.Nullable;
import android.support.v7.widget.Toolbar;
import android.util.AttributeSet;
import def.clm;
import def.clw;

/* loaded from: classes2.dex */
public class SkinCompatToolbar extends Toolbar implements g {
    private a cnK;
    private int eiw;
    private int eix;
    private int eiy;

    public SkinCompatToolbar(Context context) {
        this(context, null);
    }

    public SkinCompatToolbar(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.toolbarStyle);
    }

    public SkinCompatToolbar(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eiw = 0;
        this.eix = 0;
        this.eiy = 0;
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, clm.l.Toolbar, i, 0);
        this.eiy = obtainStyledAttributes.getResourceId(clm.l.Toolbar_navigationIcon, 0);
        int resourceId = obtainStyledAttributes.getResourceId(clm.l.Toolbar_titleTextAppearance, 0);
        int resourceId2 = obtainStyledAttributes.getResourceId(clm.l.Toolbar_subtitleTextAppearance, 0);
        obtainStyledAttributes.recycle();
        if (resourceId != 0) {
            TypedArray obtainStyledAttributes2 = context.obtainStyledAttributes(resourceId, clm.l.SkinTextAppearance);
            this.eiw = obtainStyledAttributes2.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
            obtainStyledAttributes2.recycle();
        }
        if (resourceId2 != 0) {
            TypedArray obtainStyledAttributes3 = context.obtainStyledAttributes(resourceId2, clm.l.SkinTextAppearance);
            this.eix = obtainStyledAttributes3.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
            obtainStyledAttributes3.recycle();
        }
        TypedArray obtainStyledAttributes4 = context.obtainStyledAttributes(attributeSet, clm.l.Toolbar, i, 0);
        if (obtainStyledAttributes4.hasValue(clm.l.Toolbar_titleTextColor)) {
            this.eiw = obtainStyledAttributes4.getResourceId(clm.l.Toolbar_titleTextColor, 0);
        }
        if (obtainStyledAttributes4.hasValue(clm.l.Toolbar_subtitleTextColor)) {
            this.eix = obtainStyledAttributes4.getResourceId(clm.l.Toolbar_subtitleTextColor, 0);
        }
        obtainStyledAttributes4.recycle();
        bcz();
        bcA();
        bcB();
    }

    private void bcz() {
        this.eiw = c.tq(this.eiw);
        if (this.eiw != 0) {
            setTitleTextColor(clw.getColor(getContext(), this.eiw));
        }
    }

    private void bcA() {
        this.eix = c.tq(this.eix);
        if (this.eix != 0) {
            setSubtitleTextColor(clw.getColor(getContext(), this.eix));
        }
    }

    private void bcB() {
        this.eiy = c.tq(this.eiy);
        if (this.eiy != 0) {
            setNavigationIcon(clw.as(getContext(), this.eiy));
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(@DrawableRes int i) {
        super.setBackgroundResource(i);
        if (this.cnK != null) {
            this.cnK.onSetBackgroundResource(i);
        }
    }

    @Override // android.support.v7.widget.Toolbar
    public void setNavigationIcon(@DrawableRes int i) {
        super.setNavigationIcon(i);
        this.eiy = i;
        bcB();
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
        bcz();
        bcA();
        bcB();
    }
}
