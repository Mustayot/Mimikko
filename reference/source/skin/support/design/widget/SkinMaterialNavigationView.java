package skin.support.design.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.StyleRes;
import android.support.design.widget.NavigationView;
import android.util.AttributeSet;
import android.util.TypedValue;
import def.clw;
import def.clx;
import def.cma;
import skin.support.widget.a;
import skin.support.widget.c;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinMaterialNavigationView extends NavigationView implements g {
    private static final int[] CHECKED_STATE_SET = {R.attr.state_checked};
    private static final int[] DISABLED_STATE_SET = {-16842910};
    private a cnK;
    private int ehA;
    private int ehs;
    private int eht;
    private int ehu;

    public SkinMaterialNavigationView(Context context) {
        this(context, null);
    }

    public SkinMaterialNavigationView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinMaterialNavigationView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        int resourceId;
        this.ehA = 0;
        this.ehs = 0;
        this.ehu = 0;
        this.eht = 0;
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, 0);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, cma.m.NavigationView, i, cma.l.Widget_Design_NavigationView);
        if (obtainStyledAttributes.hasValue(cma.m.NavigationView_itemIconTint)) {
            this.eht = obtainStyledAttributes.getResourceId(cma.m.NavigationView_itemIconTint, 0);
        } else {
            this.ehu = clx.hU(context);
        }
        if (obtainStyledAttributes.hasValue(cma.m.NavigationView_itemTextAppearance) && (resourceId = obtainStyledAttributes.getResourceId(cma.m.NavigationView_itemTextAppearance, 0)) != 0) {
            TypedArray obtainStyledAttributes2 = context.obtainStyledAttributes(resourceId, cma.m.SkinTextAppearance);
            if (obtainStyledAttributes2.hasValue(cma.m.SkinTextAppearance_android_textColor)) {
                this.ehs = obtainStyledAttributes2.getResourceId(cma.m.SkinTextAppearance_android_textColor, 0);
            }
            obtainStyledAttributes2.recycle();
        }
        if (obtainStyledAttributes.hasValue(cma.m.NavigationView_itemTextColor)) {
            this.ehs = obtainStyledAttributes.getResourceId(cma.m.NavigationView_itemTextColor, 0);
        } else {
            this.ehu = clx.hU(context);
        }
        if (this.ehs == 0) {
            this.ehs = clx.hX(context);
        }
        this.ehA = obtainStyledAttributes.getResourceId(cma.m.NavigationView_itemBackground, 0);
        obtainStyledAttributes.recycle();
        bbY();
        bbX();
        bce();
    }

    @Override // android.support.design.widget.NavigationView
    public void setItemBackgroundResource(@DrawableRes int i) {
        super.setItemBackgroundResource(i);
        this.ehA = i;
        bce();
    }

    private void bce() {
        Drawable as;
        this.ehA = c.tq(this.ehA);
        if (this.ehA == 0 || (as = clw.as(getContext(), this.ehA)) == null) {
            return;
        }
        setItemBackground(as);
    }

    @Override // android.support.design.widget.NavigationView
    public void setItemTextAppearance(@StyleRes int i) {
        super.setItemTextAppearance(i);
        if (i != 0) {
            TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(i, cma.m.SkinTextAppearance);
            if (obtainStyledAttributes.hasValue(cma.m.SkinTextAppearance_android_textColor)) {
                this.ehs = obtainStyledAttributes.getResourceId(cma.m.SkinTextAppearance_android_textColor, 0);
            }
            obtainStyledAttributes.recycle();
            bbX();
        }
    }

    private void bbX() {
        this.ehs = c.tq(this.ehs);
        if (this.ehs != 0) {
            setItemTextColor(clw.getColorStateList(getContext(), this.ehs));
            return;
        }
        this.ehu = c.tq(this.ehu);
        if (this.ehu != 0) {
            setItemTextColor(createDefaultColorStateList(R.attr.textColorPrimary));
        }
    }

    private void bbY() {
        this.eht = c.tq(this.eht);
        if (this.eht != 0) {
            setItemIconTintList(clw.getColorStateList(getContext(), this.eht));
            return;
        }
        this.ehu = c.tq(this.ehu);
        if (this.ehu != 0) {
            setItemIconTintList(createDefaultColorStateList(R.attr.textColorSecondary));
        }
    }

    private ColorStateList createDefaultColorStateList(int i) {
        TypedValue typedValue = new TypedValue();
        if (!getContext().getTheme().resolveAttribute(i, typedValue, true)) {
            return null;
        }
        ColorStateList colorStateList = clw.getColorStateList(getContext(), typedValue.resourceId);
        int color = clw.getColor(getContext(), this.ehu);
        int defaultColor = colorStateList.getDefaultColor();
        return new ColorStateList(new int[][]{DISABLED_STATE_SET, CHECKED_STATE_SET, EMPTY_STATE_SET}, new int[]{colorStateList.getColorForState(DISABLED_STATE_SET, defaultColor), color, defaultColor});
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
        bbY();
        bbX();
        bce();
    }
}
