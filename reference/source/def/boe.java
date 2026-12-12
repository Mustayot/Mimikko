/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boe
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：IPatternRule.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boe.smali
 * ========================================================================= */
package def;

import com.mimikko.servant.service.filesystem.FileManagerService;
import com.uchia.patternview.Cell;
import com.uchia.patternview.rules.enums.DisplayMode;

/* compiled from: IPatternRule.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\u0007\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000b\bf\u0018\u00002\u00020\u0001J\b\u0010\u001d\u001a\u00020\u001eH&J\b\u0010\u001f\u001a\u00020\u001eH&J\b\u0010 \u001a\u00020\u001eH&J\u0018\u0010!\u001a\u00020\u001e2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\u0003H&J \u0010!\u001a\u00020\u001e2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&2\u0006\u0010$\u001a\u00020\u0003H&J\u0018\u0010(\u001a\u00020#2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&H&J\u0012\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010+\u001a\u00020#H&J\b\u0010,\u001a\u00020&H&J\b\u0010-\u001a\u00020.H&J\b\u0010/\u001a\u00020&H&J\b\u00100\u001a\u00020&H&J\u0010\u00101\u001a\u00020\u00032\u0006\u0010\"\u001a\u00020#H&J\u0018\u00101\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&H&J\u0018\u00102\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&2\u0006\u00103\u001a\u00020&H&J \u00104\u001a\u00020\u00032\u0006\u0010+\u001a\u00020#2\u0006\u00105\u001a\u00020\f2\u0006\u00106\u001a\u00020\fH&J\u0010\u00107\u001a\u00020\u00032\u0006\u00103\u001a\u00020&H&J\u0010\u00108\u001a\u00020\u00032\u0006\u0010%\u001a\u00020&H&R\u0018\u0010\u0002\u001a\u00020\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\u0004\u0010\u0005\"\u0004\b\u0006\u0010\u0007R\u0018\u0010\b\u001a\u00020\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\t\u0010\u0005\"\u0004\b\n\u0010\u0007R\u0018\u0010\u000b\u001a\u00020\fX¦\u000e¢\u0006\f\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u0018\u0010\u0011\u001a\u00020\fX¦\u000e¢\u0006\f\u001a\u0004\b\u0012\u0010\u000e\"\u0004\b\u0013\u0010\u0010R\u0018\u0010\u0014\u001a\u00020\u0015X¦\u000e¢\u0006\f\u001a\u0004\b\u0016\u0010\u0017\"\u0004\b\u0018\u0010\u0019R\u0018\u0010\u001a\u001a\u00020\u0003X¦\u000e¢\u0006\f\u001a\u0004\b\u001b\u0010\u0005\"\u0004\b\u001c\u0010\u0007¨\u00069"}, aMD = {"Lcom/uchia/patternview/rules/IPatternRule;", "", "inErrorStealthMode", "", "getInErrorStealthMode", "()Z", "setInErrorStealthMode", "(Z)V", "inStealthMode", "getInStealthMode", "setInStealthMode", "numberCircleRadius", "", "getNumberCircleRadius", "()F", "setNumberCircleRadius", "(F)V", "numberCircleStroke", "getNumberCircleStroke", "setNumberCircleStroke", "patternDisplayMode", "Lcom/uchia/patternview/rules/enums/DisplayMode;", "getPatternDisplayMode", "()Lcom/uchia/patternview/rules/enums/DisplayMode;", "setPatternDisplayMode", "(Lcom/uchia/patternview/rules/enums/DisplayMode;)V", "patternInProgress", "getPatternInProgress", "setPatternInProgress", FileManagerService.djf, "", "clearCellState", "clearDrawing", "draw", "t", "Lcom/uchia/patternview/Cell;", "drawn", "row", "", "column", "getCell", "getClickContent", "", "cell", "getColumnCount", "getDrawProxy", "Lcom/uchia/patternview/rules/IDrawRule;", "getRowCount", "getSize", "isDrawn", "isExcludeCell", "col", "isInClickArea", "x", "y", "isInExcludeColumn", "isInExcludeRow", "patternview_release"}, k = 1)
/* loaded from: classes3.dex */
public interface boe {
    void a(@cka Cell cell, boolean z);

    void a(@cka DisplayMode displayMode);

    boolean a(@cka Cell cell, float f, float f2);

    @cka
    DisplayMode aFm();

    boolean aFn();

    boolean aFo();

    boolean aFp();

    float aFq();

    float aFr();

    void aFs();

    @cka
    bod aFt();

    void akc();

    boolean bt(int i, int i2);

    void bw(float f);

    void bx(float f);

    boolean c(@cka Cell cell);

    @cka
    Cell cj(int i, int i2);

    boolean ck(int i, int i2);

    void clear();

    @ckb
    String d(@cka Cell cell);

    void d(int i, int i2, boolean z);

    void fU(boolean z);

    void fV(boolean z);

    void fW(boolean z);

    int getColumnCount();

    int getRowCount();

    int getSize();

    boolean qs(int i);

    boolean qt(int i);
}
