/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bob
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：AbsPatternRule.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bob.smali
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.v4.content.ContextCompat;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.uchia.patternview.Cell;
import com.uchia.patternview.rules.enums.DisplayMode;
import java.util.Arrays;

/* compiled from: AbsPatternRule.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\u0007\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0018\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\f\b&\u0018\u00002\u00020\u0001B\u001f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\b\u0010G\u001a\u00020HH\u0016J\b\u0010I\u001a\u00020HH\u0016J\b\u0010J\u001a\u00020HH\u0016J\u0018\u0010K\u001a\u00020H2\u0006\u0010L\u001a\u00020\n2\u0006\u0010M\u001a\u00020$H\u0016J \u0010K\u001a\u00020H2\u0006\u0010N\u001a\u00020\u00032\u0006\u0010O\u001a\u00020\u00032\u0006\u0010M\u001a\u00020$H\u0016J\u0012\u0010P\u001a\u0004\u0018\u00010Q2\u0006\u0010R\u001a\u00020SH\u0002J\u0012\u0010P\u001a\u0004\u0018\u00010Q2\b\b\u0001\u0010T\u001a\u00020\u0003J\u0010\u0010U\u001a\u00020Q2\u0006\u0010T\u001a\u00020\u0003H\u0002J\u0018\u0010V\u001a\u00020\n2\u0006\u0010N\u001a\u00020\u00032\u0006\u0010O\u001a\u00020\u0003H\u0016J\u0012\u0010W\u001a\u0004\u0018\u00010X2\u0006\u0010L\u001a\u00020\nH\u0016J\b\u0010Y\u001a\u00020\u0003H\u0016J\b\u0010Z\u001a\u00020\u0003H\u0016J\b\u0010[\u001a\u00020\u0003H\u0016J\u0010\u0010\\\u001a\u00020$2\u0006\u0010L\u001a\u00020\nH\u0016J\u0018\u0010\\\u001a\u00020$2\u0006\u0010N\u001a\u00020\u00032\u0006\u0010O\u001a\u00020\u0003H\u0016J\u0018\u0010]\u001a\u00020$2\u0006\u0010N\u001a\u00020\u00032\u0006\u0010^\u001a\u00020\u0003H\u0016J \u0010_\u001a\u00020$2\u0006\u0010L\u001a\u00020\n2\u0006\u0010`\u001a\u00020-2\u0006\u0010a\u001a\u00020-H\u0016J\u0010\u0010b\u001a\u00020$2\u0006\u0010O\u001a\u00020\u0003H\u0016J\u0010\u0010c\u001a\u00020$2\u0006\u0010N\u001a\u00020\u0003H\u0016R\u001c\u0010\b\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\n0\t0\tX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u000bR$\u0010\r\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\u0003@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u0013X\u0084\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u00020\u0017X\u0084\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0019\"\u0004\b\u001a\u0010\u001bR$\u0010\u001c\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\u0003@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001d\u0010\u000f\"\u0004\b\u001e\u0010\u0011R\u0014\u0010\u001f\u001a\u00020\u0013X\u0084\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0015R\u0014\u0010\u0005\u001a\u00020\u0006X\u0084\u0004¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u001a\u0010#\u001a\u00020$X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b%\u0010&\"\u0004\b'\u0010(R\u001a\u0010)\u001a\u00020$X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b*\u0010&\"\u0004\b+\u0010(R\u001a\u0010,\u001a\u00020-X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b.\u0010/\"\u0004\b0\u00101R\u001a\u00102\u001a\u00020-X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b3\u0010/\"\u0004\b4\u00101R&\u00105\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\u00038F@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b6\u0010\u000f\"\u0004\b7\u0010\u0011R\u0014\u00108\u001a\u00020\u0013X\u0084\u0004¢\u0006\b\n\u0000\u001a\u0004\b9\u0010\u0015R\u001a\u0010:\u001a\u00020;X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b<\u0010=\"\u0004\b>\u0010?R\u0016\u0010@\u001a\b\u0012\u0004\u0012\u00020A0\tX\u0082\u000e¢\u0006\u0004\n\u0002\u0010BR\u001a\u0010C\u001a\u00020$X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bD\u0010&\"\u0004\bE\u0010(R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006d"}, aMD = {"Lcom/uchia/patternview/rules/AbsPatternRule;", "Lcom/uchia/patternview/rules/IPatternRule;", "rows", "", "columns", "hostView", "Lcom/uchia/patternview/IPatternView;", "(IILcom/uchia/patternview/IPatternView;)V", "cells", "", "Lcom/uchia/patternview/Cell;", "[[Lcom/uchia/patternview/Cell;", "value", "circleColor", "getCircleColor", "()I", "setCircleColor", "(I)V", "circlePaint", "Landroid/graphics/Paint;", "getCirclePaint", "()Landroid/graphics/Paint;", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "getContext", "()Landroid/content/Context;", "setContext", "(Landroid/content/Context;)V", "dotColor", "getDotColor", "setDotColor", "dotPaint", "getDotPaint", "getHostView", "()Lcom/uchia/patternview/IPatternView;", "inErrorStealthMode", "", "getInErrorStealthMode", "()Z", "setInErrorStealthMode", "(Z)V", "inStealthMode", "getInStealthMode", "setInStealthMode", "numberCircleRadius", "", "getNumberCircleRadius", "()F", "setNumberCircleRadius", "(F)V", "numberCircleStroke", "getNumberCircleStroke", "setNumberCircleStroke", "pathColor", "getPathColor", "setPathColor", "pathPaint", "getPathPaint", "patternDisplayMode", "Lcom/uchia/patternview/rules/enums/DisplayMode;", "getPatternDisplayMode", "()Lcom/uchia/patternview/rules/enums/DisplayMode;", "setPatternDisplayMode", "(Lcom/uchia/patternview/rules/enums/DisplayMode;)V", "patternDrawLookup", "", "[[Z", "patternInProgress", "getPatternInProgress", "setPatternInProgress", "size", FileManagerService.djf, "", "clearCellState", "clearDrawing", "draw", "cell", "drawn", "row", "column", "drawableToBitmap", "Landroid/graphics/Bitmap;", "drawable", "Landroid/graphics/drawable/Drawable;", "resId", "getBitmapFor", "getCell", "getClickContent", "", "getColumnCount", "getRowCount", "getSize", "isDrawn", "isExcludeCell", "col", "isInClickArea", "x", "y", "isInExcludeColumn", "isInExcludeRow", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public abstract class bob implements boe {
    private int circleColor;

    @cka
    private Context context;
    private float dAD;
    private float dAE;
    private boolean[][] dBn;
    private Cell[][] dBo;
    private final int dBp;
    private final int dBq;

    @cka
    private final Paint dBr;

    @cka
    private final Paint dBs;

    @cka
    private final Paint dBt;

    @cka
    private final com.uchia.patternview.b dBu;

    @cka
    private DisplayMode dBv;
    private boolean dBw;
    private boolean dBx;
    private boolean dBy;
    private int dotColor;
    private int pathColor;
    private final int size;

    @Override // def.boe
    public boolean a(@cka Cell cell, float f, float f2) {
        bzs.j(cell, "cell");
        return false;
    }

    @Override // def.boe
    public boolean ck(int i, int i2) {
        return false;
    }

    @Override // def.boe
    @ckb
    public String d(@cka Cell cell) {
        bzs.j(cell, "cell");
        return null;
    }

    @Override // def.boe
    public boolean qs(int i) {
        return false;
    }

    @Override // def.boe
    public boolean qt(int i) {
        return false;
    }

    @cka
    protected final Paint aFi() {
        return this.dBr;
    }

    @cka
    protected final Paint aFj() {
        return this.dBs;
    }

    @cka
    protected final Paint aFk() {
        return this.dBt;
    }

    @cka
    protected final com.uchia.patternview.b aFl() {
        return this.dBu;
    }

    @cka
    protected final Context getContext() {
        return this.context;
    }

    protected final void setContext(@cka Context context) {
        bzs.j(context, "<set-?>");
        this.context = context;
    }

    public final int getPathColor() {
        return this.pathColor;
    }

    public final void setPathColor(int i) {
        this.pathColor = i;
        this.dBr.setColor(this.pathColor);
        this.dBu.invalidate();
    }

    public final int getCircleColor() {
        return this.circleColor;
    }

    public final void setCircleColor(int i) {
        this.circleColor = i;
        this.dBs.setColorFilter(new PorterDuffColorFilter(this.circleColor, PorterDuff.Mode.MULTIPLY));
        this.dBu.invalidate();
    }

    public final int getDotColor() {
        return this.dotColor;
    }

    public final void setDotColor(int i) {
        this.dotColor = i;
        this.dBt.setColorFilter(new PorterDuffColorFilter(this.dotColor, PorterDuff.Mode.MULTIPLY));
        this.dBu.invalidate();
    }

    @Override // def.boe
    public void a(@cka DisplayMode displayMode) {
        bzs.j(displayMode, "<set-?>");
        this.dBv = displayMode;
    }

    @Override // def.boe
    @cka
    public DisplayMode aFm() {
        return this.dBv;
    }

    @Override // def.boe
    public boolean aFn() {
        return this.dBw;
    }

    @Override // def.boe
    public void fU(boolean z) {
        this.dBw = z;
    }

    @Override // def.boe
    public boolean aFo() {
        return this.dBx;
    }

    @Override // def.boe
    public void fV(boolean z) {
        this.dBx = z;
    }

    @Override // def.boe
    public boolean aFp() {
        return this.dBy;
    }

    @Override // def.boe
    public void fW(boolean z) {
        this.dBy = z;
    }

    @Override // def.boe
    public float aFq() {
        return this.dAD;
    }

    @Override // def.boe
    public void bw(float f) {
        this.dAD = f;
    }

    @Override // def.boe
    public float aFr() {
        return this.dAE;
    }

    @Override // def.boe
    public void bx(float f) {
        this.dAE = f;
    }

    public bob(int i, int i2, @cka com.uchia.patternview.b bVar) {
        bzs.j(bVar, "hostView");
        this.dBr = new Paint(1);
        this.dBs = new Paint(1);
        this.dBt = new Paint(1);
        this.dBv = DisplayMode.Correct;
        boa.dBm.ci(i, i2);
        this.dBp = i;
        this.dBq = i2;
        this.size = i * i2;
        this.dBu = bVar;
        this.context = bVar.getHostContext();
        boolean[][] zArr = new boolean[i][];
        int length = zArr.length;
        for (int i3 = 0; i3 < length; i3++) {
            boolean[] zArr2 = new boolean[i2];
            int length2 = zArr2.length;
            for (int i4 = 0; i4 < length2; i4++) {
                zArr2[i4] = false;
            }
            zArr[i3] = zArr2;
        }
        this.dBn = zArr;
        Cell[][] cellArr = new Cell[i][];
        int length3 = cellArr.length;
        for (int i5 = 0; i5 < length3; i5++) {
            Cell[] cellArr2 = new Cell[i2];
            int i6 = 0;
            for (int length4 = cellArr2.length; i6 < length4; length4 = length4) {
                int i7 = i6;
                cellArr2[i7] = new Cell(i5, i6, 0, 0, false, false, 60, null);
                i6 = i7 + 1;
            }
            cellArr[i5] = cellArr2;
        }
        this.dBo = cellArr;
    }

    @Override // def.boe
    public int getRowCount() {
        return this.dBp;
    }

    @Override // def.boe
    public int getColumnCount() {
        return this.dBq;
    }

    @Override // def.boe
    @cka
    public Cell cj(int i, int i2) {
        return this.dBo[i][i2];
    }

    @Override // def.boe
    public int getSize() {
        return this.size;
    }

    @Override // def.boe
    public void a(@cka Cell cell, boolean z) {
        bzs.j(cell, "cell");
        this.dBn[cell.getRow()][cell.aEP()] = z;
    }

    @Override // def.boe
    public void d(int i, int i2, boolean z) {
        this.dBn[i][i2] = z;
    }

    @Override // def.boe
    public void akc() {
        int i = this.dBp;
        for (int i2 = 0; i2 < i; i2++) {
            Arrays.fill(this.dBn[i2], false);
        }
    }

    @Override // def.boe
    public void aFs() {
        for (Cell[] cellArr : this.dBo) {
            for (Cell cell : cellArr) {
                cell.setSelected(false);
            }
        }
    }

    @Override // def.boe
    public boolean bt(int i, int i2) {
        return this.dBn[i][i2];
    }

    @Override // def.boe
    public boolean c(@cka Cell cell) {
        bzs.j(cell, "cell");
        return this.dBn[cell.getRow()][cell.aEP()];
    }

    private final Bitmap qu(int i) {
        Bitmap decodeResource = BitmapFactory.decodeResource(this.context.getResources(), i);
        bzs.f(decodeResource, "BitmapFactory.decodeReso…context.resources, resId)");
        return decodeResource;
    }

    @ckb
    public final Bitmap qv(@DrawableRes int i) {
        Drawable drawable = ContextCompat.getDrawable(this.context, i);
        if (drawable == null) {
            bzs.aPe();
        }
        bzs.f(drawable, "ContextCompat.getDrawable(context, resId)!!");
        return v(drawable);
    }

    private final Bitmap v(Drawable drawable) {
        Bitmap.Config config;
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicWidth <= 0 || intrinsicHeight <= 0) {
            return null;
        }
        if (drawable.getOpacity() != -1) {
            config = Bitmap.Config.ARGB_8888;
        } else {
            config = Bitmap.Config.RGB_565;
        }
        Bitmap createBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, config);
        Canvas canvas = new Canvas(createBitmap);
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        drawable.draw(canvas);
        return createBitmap;
    }

    @Override // def.boe
    public void clear() {
        Cell[][] cellArr = new Cell[0][];
        int length = cellArr.length;
        for (int i = 0; i < length; i++) {
            Cell[] cellArr2 = new Cell[0];
            int length2 = cellArr2.length;
            for (int i2 = 0; i2 < length2; i2++) {
                cellArr2[i2] = new Cell(-1, -1, 0, 0, false, false, 60, null);
            }
            cellArr[i] = cellArr2;
        }
        this.dBo = cellArr;
    }
}
