package com.uchia.patternview;

import android.content.Context;
import android.graphics.drawable.Drawable;
import def.cka;
import def.ckb;
import kotlin.s;

/* compiled from: IPatternView.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b%\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010<\u001a\u00020\u001f2\u0006\u0010=\u001a\u00020\tH&J\u0010\u0010>\u001a\u00020\u001f2\u0006\u0010?\u001a\u00020\tH&J\b\u0010@\u001a\u00020\tH&J\b\u0010A\u001a\u00020\tH&J\b\u0010B\u001a\u00020\tH&J\b\u0010C\u001a\u00020\tH&J\b\u0010D\u001a\u00020EH&J\b\u0010F\u001a\u00020GH&R\u0018\u0010\u0002\u001a\u00020\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\u0004\u0010\u0005\"\u0004\b\u0006\u0010\u0007R\u0018\u0010\b\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001a\u0010\u000e\u001a\u0004\u0018\u00010\u000fX¦\u000e¢\u0006\f\u001a\u0004\b\u0010\u0010\u0011\"\u0004\b\u0012\u0010\u0013R\u0018\u0010\u0014\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b\u0015\u0010\u000b\"\u0004\b\u0016\u0010\rR\u0018\u0010\u0017\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b\u0018\u0010\u000b\"\u0004\b\u0019\u0010\rR\u0012\u0010\u001a\u001a\u00020\u001bX¦\u0004¢\u0006\u0006\u001a\u0004\b\u001c\u0010\u001dR\u0018\u0010\u001e\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b \u0010!\"\u0004\b\"\u0010#R\u0018\u0010$\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b%\u0010!\"\u0004\b&\u0010#R\u0018\u0010'\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b(\u0010\u000b\"\u0004\b)\u0010\rR\u0018\u0010*\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b+\u0010!\"\u0004\b,\u0010#R\u0018\u0010-\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b.\u0010!\"\u0004\b/\u0010#R\u0018\u00100\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b1\u0010\u000b\"\u0004\b2\u0010\rR\u0018\u00103\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b4\u0010!\"\u0004\b5\u0010#R\u0018\u00106\u001a\u00020\u001fX¦\u000e¢\u0006\f\u001a\u0004\b7\u0010!\"\u0004\b8\u0010#R\u0018\u00109\u001a\u00020\tX¦\u000e¢\u0006\f\u001a\u0004\b:\u0010\u000b\"\u0004\b;\u0010\r¨\u0006H"}, aMD = {"Lcom/uchia/patternview/IPatternView;", "", "animatingPeriodStart", "", "getAnimatingPeriodStart", "()J", "setAnimatingPeriodStart", "(J)V", "bottomRealPadding", "", "getBottomRealPadding", "()I", "setBottomRealPadding", "(I)V", "deleteIcon", "Landroid/graphics/drawable/Drawable;", "getDeleteIcon", "()Landroid/graphics/drawable/Drawable;", "setDeleteIcon", "(Landroid/graphics/drawable/Drawable;)V", "gridColumns", "getGridColumns", "setGridColumns", "gridRows", "getGridRows", "setGridRows", "hostContext", "Landroid/content/Context;", "getHostContext", "()Landroid/content/Context;", "inProgressX", "", "getInProgressX", "()F", "setInProgressX", "(F)V", "inProgressY", "getInProgressY", "setInProgressY", "leftRealPadding", "getLeftRealPadding", "setLeftRealPadding", "numberTextSize", "getNumberTextSize", "setNumberTextSize", "pathWidth", "getPathWidth", "setPathWidth", "rightRealPadding", "getRightRealPadding", "setRightRealPadding", "squareHeight", "getSquareHeight", "setSquareHeight", "squareWidth", "getSquareWidth", "setSquareWidth", "topRealPadding", "getTopRealPadding", "setTopRealPadding", "getCenterXForColumn", "column", "getCenterYForRow", "row", "getHostViewHeight", "getHostViewWidth", "getPaddingLeft", "getPaddingTop", "invalidate", "", "isHostInEditMode", "", "patternview_release"}, k = 1)
/* loaded from: classes2.dex */
public interface b {
    boolean aER();

    long getAnimatingPeriodStart();

    int getBottomRealPadding();

    @ckb
    Drawable getDeleteIcon();

    int getGridColumns();

    int getGridRows();

    @cka
    Context getHostContext();

    int getHostViewHeight();

    int getHostViewWidth();

    float getInProgressX();

    float getInProgressY();

    int getLeftRealPadding();

    float getNumberTextSize();

    int getPaddingLeft();

    int getPaddingTop();

    float getPathWidth();

    int getRightRealPadding();

    float getSquareHeight();

    float getSquareWidth();

    int getTopRealPadding();

    void invalidate();

    float qp(int i);

    float qq(int i);

    void setAnimatingPeriodStart(long j);

    void setBottomRealPadding(int i);

    void setDeleteIcon(@ckb Drawable drawable);

    void setGridColumns(int i);

    void setGridRows(int i);

    void setInProgressX(float f);

    void setInProgressY(float f);

    void setLeftRealPadding(int i);

    void setNumberTextSize(float f);

    void setPathWidth(float f);

    void setRightRealPadding(int i);

    void setSquareHeight(float f);

    void setSquareWidth(float f);

    void setTopRealPadding(int i);
}
