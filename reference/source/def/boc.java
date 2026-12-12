/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boc
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：GesturePattern.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boc.smali
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.os.SystemClock;
import com.uchia.patternview.Cell;
import com.uchia.patternview.c;
import com.uchia.patternview.rules.enums.DisplayMode;
import java.util.ArrayList;

/* compiled from: GesturePattern.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000M\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0018\u0018\u00002\u00020\u0001B\u001f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\b\u0010\u001a\u001a\u00020\u001bH\u0002J\b\u0010\u001c\u001a\u00020\u001dH\u0016J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0002\u001a\u00020\u0003H\u0016R\u000e\u0010\b\u001a\u00020\u0003X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0019¨\u0006 "}, aMD = {"Lcom/uchia/patternview/rules/GesturePattern;", "Lcom/uchia/patternview/rules/AbsPatternRule;", "row", "", "col", "hostView", "Lcom/uchia/patternview/IPatternView;", "(IILcom/uchia/patternview/IPatternView;)V", "MILLIS_PER_CIRCLE_ANIMATING", "bitmapBtnDefault", "Landroid/graphics/Bitmap;", "bitmapBtnTouched", "bitmapCircleDefault", "bitmapCircleRed", "bitmapCircleSelected", "bitmapHeight", "bitmapWidth", "circleMatrix", "Landroid/graphics/Matrix;", "currentPath", "Landroid/graphics/Path;", "diameterFactor", "", "drawProxy", "com/uchia/patternview/rules/GesturePattern$drawProxy$1", "Lcom/uchia/patternview/rules/GesturePattern$drawProxy$1;", "computeBitmapSize", "", "getDrawProxy", "Lcom/uchia/patternview/rules/IDrawRule;", "isInExcludeRow", "", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public final class boc extends bob {
    private final float dAv;
    private Bitmap dBA;
    private Bitmap dBB;
    private Bitmap dBC;
    private Bitmap dBD;
    private Bitmap dBE;
    private int dBF;
    private int dBG;
    private final Path dBH;
    private final Matrix dBI;
    private a dBJ;
    private final int dBz;

    @Override // def.bob, def.boe
    public boolean qt(int i) {
        return i >= 3;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public boc(int i, int i2, @cka com.uchia.patternview.b bVar) {
        super(i, i2, bVar);
        bzs.j(bVar, "hostView");
        this.dBz = 700;
        this.dAv = 0.1f;
        this.dBH = new Path();
        this.dBI = new Matrix();
        this.dBJ = new a();
        this.dBA = qv(c.f.mk_hider_pattern_untouched);
        this.dBC = this.dBA;
        this.dBB = qv(c.f.mk_hider_pattern_touched);
        this.dBD = this.dBB;
        this.dBE = qv(c.f.mk_hider_pattern_red);
        computeBitmapSize();
        aFi().setDither(true);
        aFi().setStyle(Paint.Style.STROKE);
        aFi().setStrokeJoin(Paint.Join.ROUND);
        aFi().setStrokeCap(Paint.Cap.ROUND);
    }

    @Override // def.boe
    @cka
    public bod aFt() {
        return this.dBJ;
    }

    private final void computeBitmapSize() {
        Bitmap[] bitmapArr = {this.dBA, this.dBD, this.dBE};
        if (aFl().aER()) {
            this.dBF = 50;
            this.dBG = 50;
            return;
        }
        for (Bitmap bitmap : bitmapArr) {
            int i = this.dBF;
            if (bitmap == null) {
                bzs.aPe();
            }
            this.dBF = Math.max(i, bitmap.getWidth());
            this.dBG = Math.max(this.dBG, bitmap.getHeight());
        }
    }

    /* compiled from: GesturePattern.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00003\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bH\u0016J(\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\f2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002¨\u0006\u0010"}, aMD = {"com/uchia/patternview/rules/GesturePattern$drawProxy$1", "Lcom/uchia/patternview/rules/IDrawRule;", "(Lcom/uchia/patternview/rules/GesturePattern;)V", "draw", "", "canvas", "Landroid/graphics/Canvas;", "pattern", "Ljava/util/ArrayList;", "Lcom/uchia/patternview/Cell;", "drawCircle", "leftX", "", "topY", "partOfPattern", "", "patternview_release"}, k = 1)
    public static final class a implements bod {
        a() {
        }

        @Override // def.bod
        public void a(@cka Canvas canvas, @cka ArrayList<Cell> arrayList) {
            float f;
            float f2;
            bzs.j(canvas, "canvas");
            bzs.j(arrayList, "pattern");
            canvas.save();
            canvas.clipRect(boc.this.aFl().getLeftRealPadding(), boc.this.aFl().getTopRealPadding(), boc.this.aFl().getHostViewWidth() - boc.this.aFl().getRightRealPadding(), (boc.this.aFl().getHostViewHeight() - boc.this.aFl().getSquareHeight()) - boc.this.aFl().getBottomRealPadding());
            int size = arrayList.size();
            if (boc.this.aFm() == DisplayMode.Animate) {
                int elapsedRealtime = (((int) (SystemClock.elapsedRealtime() - boc.this.aFl().getAnimatingPeriodStart())) % ((size + 1) * boc.this.dBz)) / boc.this.dBz;
                boc.this.akc();
                for (int i = 0; i < elapsedRealtime; i++) {
                    Cell cell = arrayList.get(i);
                    boc bocVar = boc.this;
                    bzs.f(cell, "cell");
                    bocVar.a(cell, true);
                }
                if (elapsedRealtime > 0 && elapsedRealtime < size) {
                    float f3 = (r5 % boc.this.dBz) / boc.this.dBz;
                    Cell cell2 = arrayList.get(elapsedRealtime - 1);
                    float qp = boc.this.aFl().qp(cell2.aEP());
                    float qq = boc.this.aFl().qq(cell2.getRow());
                    Cell cell3 = arrayList.get(elapsedRealtime);
                    float qp2 = (boc.this.aFl().qp(cell3.aEP()) - qp) * f3;
                    float qq2 = f3 * (boc.this.aFl().qq(cell3.getRow()) - qq);
                    boc.this.aFl().setInProgressX(qp + qp2);
                    boc.this.aFl().setInProgressY(qq + qq2);
                }
                boc.this.aFl().invalidate();
            }
            float squareWidth = boc.this.aFl().getSquareWidth();
            float squareHeight = boc.this.aFl().getSquareHeight();
            if (boc.this.aFl().getPathWidth() <= 0) {
                f = boc.this.dAv * squareWidth * 0.5f;
            } else {
                f = boc.this.aFl().getPathWidth();
            }
            boc.this.aFi().setStrokeWidth(f);
            Path path = boc.this.dBH;
            path.rewind();
            int paddingTop = boc.this.aFl().getPaddingTop();
            int paddingLeft = boc.this.aFl().getPaddingLeft();
            int gridRows = boc.this.aFl().getGridRows();
            int i2 = 0;
            while (i2 < gridRows) {
                float f4 = paddingTop + (i2 * squareHeight);
                if (!boc.this.qt(i2)) {
                    int gridColumns = boc.this.aFl().getGridColumns();
                    int i3 = 0;
                    while (i3 < gridColumns) {
                        if (boc.this.qs(i3) || boc.this.ck(i2, i3)) {
                            f2 = squareWidth;
                        } else {
                            f2 = squareWidth;
                            a(canvas, (int) (paddingLeft + (i3 * squareWidth)), (int) f4, boc.this.bt(i2, i3));
                        }
                        i3++;
                        squareWidth = f2;
                    }
                }
                i2++;
                squareWidth = squareWidth;
            }
            boolean z = (!boc.this.aFn() && boc.this.aFm() == DisplayMode.Correct) || (!boc.this.aFo() && boc.this.aFm() == DisplayMode.Wrong);
            boolean z2 = (boc.this.aFj().getFlags() & 2) != 0;
            boolean z3 = (boc.this.aFk().getFlags() & 2) != 0;
            boc.this.aFj().setFilterBitmap(true);
            boc.this.aFk().setFilterBitmap(true);
            if (z) {
                int i4 = 0;
                boolean z4 = false;
                while (i4 < size) {
                    Cell cell4 = arrayList.get(i4);
                    boc bocVar2 = boc.this;
                    bzs.f(cell4, "cell");
                    if (!bocVar2.c(cell4)) {
                        break;
                    }
                    float qp3 = boc.this.aFl().qp(cell4.aEP());
                    float qq3 = boc.this.aFl().qq(cell4.getRow());
                    if (i4 == 0) {
                        path.moveTo(qp3, qq3);
                    } else {
                        path.lineTo(qp3, qq3);
                    }
                    i4++;
                    z4 = true;
                }
                if ((boc.this.aFp() || boc.this.aFm() == DisplayMode.Animate) && z4 && size > 1) {
                    path.lineTo(boc.this.aFl().getInProgressX(), boc.this.aFl().getInProgressY());
                }
                canvas.drawPath(path, boc.this.aFi());
            }
            canvas.restore();
            boc.this.aFj().setFilterBitmap(z2);
            boc.this.aFk().setFilterBitmap(z3);
        }

        private final void a(Canvas canvas, int i, int i2, boolean z) {
            Bitmap bitmap;
            if (!z || ((boc.this.aFn() && boc.this.aFm() == DisplayMode.Correct) || (boc.this.aFo() && boc.this.aFm() == DisplayMode.Wrong))) {
                bitmap = boc.this.dBC;
            } else if (boc.this.aFp()) {
                bitmap = boc.this.dBD;
            } else if (boc.this.aFm() == DisplayMode.Wrong) {
                bitmap = boc.this.dBE;
            } else if (boc.this.aFm() == DisplayMode.Correct || boc.this.aFm() == DisplayMode.Animate) {
                bitmap = boc.this.dBD;
            } else {
                throw new IllegalStateException("unknown display mode " + boc.this.aFm());
            }
            int i3 = boc.this.dBF;
            int i4 = boc.this.dBG;
            boc.this.dBI.setTranslate(i + ((int) ((boc.this.aFl().getSquareWidth() - i3) / 2.0f)) + 0.0f, i2 + ((int) ((boc.this.aFl().getSquareHeight() - i4) / 2.0f)) + 0.0f);
            canvas.drawBitmap(bitmap, boc.this.dBI, boc.this.aFj());
        }
    }
}
