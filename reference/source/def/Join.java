/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ciw
 * 原始类名 : Join
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ciw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Join.java */
/* loaded from: classes3.dex */
public class Join<SRC, DST> {
    final String edO;
    final chq<DST, ?> edP;
    final chy edQ;
    final chy edR;
    final String edS;
    final cja<DST> edT;

    public ciw(String str, chy chyVar, chq<DST, ?> chqVar, chy chyVar2, String str2) {
        this.edO = str;
        this.edQ = chyVar;
        this.edP = chqVar;
        this.edR = chyVar2;
        this.edS = str2;
        this.edT = new WhereCollector<>(chqVar, str2);
    }

    public ciw<SRC, DST> a(cjb cjbVar, cjb... cjbVarArr) {
        this.edT.c(cjbVar, cjbVarArr);
        return this;
    }

    public ciw<SRC, DST> a(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        this.edT.c(b(cjbVar, cjbVar2, cjbVarArr), new WhereCondition[0]);
        return this;
    }

    public cjb b(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        return this.edT.a(" OR ", cjbVar, cjbVar2, cjbVarArr);
    }

    public cjb c(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        return this.edT.a(" AND ", cjbVar, cjbVar2, cjbVarArr);
    }

    public String aYN() {
        return this.edS;
    }
}
