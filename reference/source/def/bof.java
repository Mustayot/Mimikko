/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bof
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：NumberPattern.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bof.smali
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import com.uchia.patternview.Cell;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

/* compiled from: NumberPattern.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\u0010\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\r\u0018\u00002\u00020\u0001B\u001f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\b\u0010!\u001a\u00020\u0003H\u0002J\u0012\u0010\"\u001a\u0004\u0018\u00010\u000b2\u0006\u0010#\u001a\u00020$H\u0016J\b\u0010%\u001a\u00020&H\u0016J\u0010\u0010'\u001a\u00020\u00172\u0006\u0010(\u001a\u00020\u000bH\u0002J\u0018\u0010)\u001a\u00020*2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0016J \u0010+\u001a\u00020*2\u0006\u0010#\u001a\u00020$2\u0006\u0010,\u001a\u00020\t2\u0006\u0010-\u001a\u00020\tH\u0016R\u000e\u0010\b\u001a\u00020\tX\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082D¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000eR$\u0010\u0010\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\t@VX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"\u0004\b\u0013\u0010\u0014R*\u0010\u0015\u001a\u001e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00170\u0016j\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u0017`\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u000b0\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006."}, aMD = {"Lcom/uchia/patternview/rules/NumberPattern;", "Lcom/uchia/patternview/rules/AbsPatternRule;", "row", "", "col", "hostView", "Lcom/uchia/patternview/IPatternView;", "(IILcom/uchia/patternview/IPatternView;)V", "ClickAreaRatio", "", "InvalidNumber", "", "drawProxy", "com/uchia/patternview/rules/NumberPattern$drawProxy$1", "Lcom/uchia/patternview/rules/NumberPattern$drawProxy$1;", "value", "numberCircleStroke", "getNumberCircleStroke", "()F", "setNumberCircleStroke", "(F)V", "numberToOffsetMap", "Ljava/util/HashMap;", "", "Lkotlin/collections/HashMap;", "positionToTextMap", "", "rect", "Landroid/graphics/Rect;", "selectedPaint", "Landroid/graphics/Paint;", "strokePaint", "textPaint", "deleteLocation", "getClickContent", "cell", "Lcom/uchia/patternview/Cell;", "getDrawProxy", "Lcom/uchia/patternview/rules/IDrawRule;", "getNumberOffsetCached", "number", "isExcludeCell", "", "isInClickArea", "x", "y", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public final class bof extends bob {
    private float dAE;
    private final String dBL;
    private final float dBM;
    private final Paint dBN;
    private final Paint dBO;
    private final Map<Integer, String> dBP;
    private final HashMap<String, int[]> dBQ;
    private final a dBR;
    private final Paint kC;
    private final Rect rect;

    /* JADX INFO: Access modifiers changed from: private */
    public final int aFu() {
        return 11;
    }

    @Override // def.bob, def.boe
    public boolean ck(int i, int i2) {
        return i == 3 && i2 == 0;
    }

    @Override // def.bob, def.boe
    public float aFr() {
        return this.dAE;
    }

    @Override // def.bob, def.boe
    public void bx(float f) {
        this.dAE = f;
        this.kC.setStrokeWidth(aFr());
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public bof(int i, int i2, @cka com.uchia.patternview.b bVar) {
        super(i, i2, bVar);
        bzs.j(bVar, "hostView");
        this.dBL = "-1";
        this.dBM = 0.3f;
        this.dBN = new Paint(1);
        this.dBO = new Paint(1);
        this.kC = new Paint(1);
        this.rect = new Rect();
        this.dBP = kotlin.collections.aq.c(new kotlin.v(0, "1"), new kotlin.v(1, "2"), new kotlin.v(2, "3"), new kotlin.v(3, "4"), new kotlin.v(4, "5"), new kotlin.v(5, "6"), new kotlin.v(6, "7"), new kotlin.v(7, "8"), new kotlin.v(8, "9"), new kotlin.v(10, "0"), new kotlin.v(11, this.dBL));
        this.dBQ = new HashMap<>(10);
        this.dBR = new a();
        this.dBN.setColor(-1);
        this.dBN.setTextSize(bVar.getNumberTextSize());
        this.dBO.setColor(Color.argb(51, 255, 255, 255));
        this.dBO.setStyle(Paint.Style.FILL);
        this.kC.setColor(Color.argb(104, 243, 243, 243));
        this.kC.setStyle(Paint.Style.STROKE);
    }

    @Override // def.boe
    @cka
    public bod aFt() {
        return this.dBR;
    }

    @Override // def.bob, def.boe
    public boolean a(@cka Cell cell, float f, float f2) {
        bzs.j(cell, "cell");
        if (qt(cell.getRow()) || qs(cell.aEP()) || ck(cell.getRow(), cell.aEP())) {
            return false;
        }
        if (bzs.n(this.dBP.get(Integer.valueOf(cell.getRow() * aFl().getGridColumns())), this.dBL)) {
            return false;
        }
        int squareWidth = (int) (this.dBM * aFl().getSquareWidth());
        int squareHeight = (int) (this.dBM * aFl().getSquareHeight());
        float qp = aFl().qp(cell.aEP());
        float qq = aFl().qq(cell.getRow());
        float f3 = squareWidth;
        if (qp - f3 <= f && f <= qp + f3) {
            float f4 = squareHeight;
            if (qq - f4 <= f2 && f2 <= qq + f4) {
                return true;
            }
        }
        return false;
    }

    @Override // def.bob, def.boe
    @ckb
    public String d(@cka Cell cell) {
        bzs.j(cell, "cell");
        if (qt(cell.getRow()) || qs(cell.aEP()) || ck(cell.getRow(), cell.aEP())) {
            return null;
        }
        return this.dBP.get(Integer.valueOf((cell.getRow() * aFl().getGridColumns()) + cell.aEP()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int[] mg(String str) {
        if (this.dBQ.containsKey(str)) {
            int[] iArr = this.dBQ.get(str);
            if (iArr == null) {
                bzs.aPe();
            }
            return iArr;
        }
        this.dBN.getTextBounds(str, 0, str.length(), this.rect);
        int[] iArr2 = {((int) this.dBN.measureText(str)) / 2, this.rect.height() / 2};
        this.dBQ.put(str, iArr2);
        this.rect.setEmpty();
        return iArr2;
    }

    /* compiled from: NumberPattern.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bH\u0016J \u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\fH\u0002J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0018\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\tH\u0002¨\u0006\u0011"}, aMD = {"com/uchia/patternview/rules/NumberPattern$drawProxy$1", "Lcom/uchia/patternview/rules/IDrawRule;", "(Lcom/uchia/patternview/rules/NumberPattern;)V", "draw", "", "canvas", "Landroid/graphics/Canvas;", "pattern", "Ljava/util/ArrayList;", "Lcom/uchia/patternview/Cell;", "drawDeleteIcon", "col", "", "row", "drawNumbers", "drawSelectedCircle", "cell", "patternview_release"}, k = 1)
    public static final class a implements bod {
        a() {
        }

        @Override // def.bod
        public void a(@cka Canvas canvas, @cka ArrayList<Cell> arrayList) {
            bzs.j(canvas, "canvas");
            bzs.j(arrayList, "pattern");
            u(canvas);
            if (arrayList.size() > 0) {
                Cell cell = arrayList.get(0);
                bzs.f(cell, "pattern[0]");
                a(canvas, cell);
            }
        }

        private final void u(Canvas canvas) {
            int gridRows = bof.this.aFl().getGridRows();
            for (int i = 0; i < gridRows; i++) {
                if (!bof.this.qt(i)) {
                    int gridColumns = bof.this.aFl().getGridColumns();
                    for (int i2 = 0; i2 < gridColumns; i2++) {
                        if (!bof.this.qs(i2) && !bof.this.ck(i, i2)) {
                            String str = (String) bof.this.dBP.get(Integer.valueOf((bof.this.aFl().getGridColumns() * i) + i2));
                            if (bzs.n(str, bof.this.dBL)) {
                                c(canvas, i2, i);
                            } else {
                                bof bofVar = bof.this;
                                if (str == null) {
                                    bzs.aPe();
                                }
                                int[] mg = bofVar.mg(str);
                                canvas.drawText(str, bof.this.aFl().qp(i2) - mg[0], bof.this.aFl().qq(i) + mg[1], bof.this.dBN);
                            }
                        }
                    }
                }
            }
        }

        private final void a(Canvas canvas, Cell cell) {
            if (!cell.isSelected() || bof.this.qs(cell.aEP()) || bof.this.qt(cell.getRow()) || bof.this.ck(cell.aEP(), cell.getRow()) || (cell.getRow() * bof.this.aFl().getGridColumns()) + cell.aEP() == bof.this.aFu()) {
                return;
            }
            float qp = bof.this.aFl().qp(cell.aEP());
            float qq = bof.this.aFl().qq(cell.getRow());
            canvas.drawCircle(qp, qq, bof.this.aFq(), bof.this.dBO);
            canvas.drawCircle(qp, qq, bof.this.aFq() + (bof.this.aFr() / 2), bof.this.kC);
        }

        private final void c(Canvas canvas, int i, int i2) {
            if (bof.this.aFl().getDeleteIcon() == null) {
                return;
            }
            float qp = bof.this.aFl().qp(i);
            float qq = bof.this.aFl().qq(i2);
            Drawable deleteIcon = bof.this.aFl().getDeleteIcon();
            if (deleteIcon == null) {
                bzs.aPe();
            }
            int intrinsicWidth = (int) (qp - (deleteIcon.getIntrinsicWidth() / 2));
            int intrinsicHeight = (int) (qq - (deleteIcon.getIntrinsicHeight() / 2));
            deleteIcon.setBounds(intrinsicWidth, intrinsicHeight, deleteIcon.getIntrinsicWidth() + intrinsicWidth, deleteIcon.getIntrinsicHeight() + intrinsicHeight);
            deleteIcon.draw(canvas);
        }
    }
}
