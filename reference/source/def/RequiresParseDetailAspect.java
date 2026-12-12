/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aau
 * 原始类名 : RequiresParseDetailAspect
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aau.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: RequiresParseDetailAspect.java */
@cgb
/* loaded from: classes3.dex */
public class RequiresParseDetailAspect {
    public static final /* synthetic */ aau baA = null;
    private static /* synthetic */ Throwable baz;

    static {
        try {
            JI();
        } catch (Throwable th) {
            baz = th;
        }
    }

    public static aau JG() {
        if (baA != null) {
            return baA;
        }
        throw new NoAspectBoundException("com.googlecode.mp4parser.RequiresParseDetailAspect", baz);
    }

    public static boolean JH() {
        return baA != null;
    }

    private static /* synthetic */ void JI() {
        baA = new RequiresParseDetailAspect();
    }

    @cgc("this(com.googlecode.mp4parser.AbstractBox) && ((execution(public * * (..)) && !( execution(* parseDetails()) || execution(* getNumOfBytesToFirstChild()) || execution(* getType()) || execution(* isParsed()) || execution(* getHeader(*)) || execution(* parse()) || execution(* getBox(*)) || execution(* getSize()) || execution(* getOffset()) || execution(* parseDetails()) || execution(* _parseDetails(*)) || execution(* parse(*,*,*,*)) || execution(* getIsoFile()) || execution(* getParent()) || execution(* setParent(*)) || execution(* getUserType()) || execution(* setUserType(*))) && !@annotation(com.googlecode.mp4parser.annotations.DoNotParseDetail)) || @annotation(com.googlecode.mp4parser.annotations.ParseDetail))")
    public void a(cfr cfrVar) {
        if (cfrVar.getTarget() instanceof AbstractBox) {
            if (((aal) cfrVar.getTarget()).JB()) {
                return;
            }
            ((aal) cfrVar.getTarget()).Jz();
        } else {
            throw new RuntimeException("Only methods in subclasses of " + aal.class.getName() + " can  be annotated with ParseDetail");
        }
    }
}
