/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.beb
 * 原始类名 : RotationGestureDetector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/beb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.MotionEvent;

/* compiled from: RotationGestureDetector.java */
/* loaded from: classes3.dex */
public class RotationGestureDetector {
    private static final int cJm = -1;
    private float aPo;
    private float aPp;
    private float cJn;
    private float cJo;
    private int cJp = -1;
    private int cJq = -1;
    private float cJr;
    private boolean cJs;
    private a cJt;

    /* compiled from: RotationGestureDetector.java */
    public interface R {
        boolean a(beb bebVar);
    }

    /* compiled from: RotationGestureDetector.java */
    public static class ArchTaskExecutor implements R {
        @Override // def.beb.a
        public boolean a(beb bebVar) {
            return false;
        }
    }

    public beb(a aVar) {
        this.cJt = aVar;
    }

    public float arZ() {
        return this.cJr;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x00a4, code lost:
    
        return true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(@NonNull MotionEvent motionEvent) {
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.aPo = motionEvent.getX();
                this.aPp = motionEvent.getY();
                this.cJp = motionEvent.findPointerIndex(motionEvent.getPointerId(0));
                this.cJr = 0.0f;
                this.cJs = true;
                break;
            case 1:
                this.cJp = -1;
                break;
            case 2:
                if (this.cJp != -1 && this.cJq != -1 && motionEvent.getPointerCount() > this.cJq) {
                    float x = motionEvent.getX(this.cJp);
                    float y = motionEvent.getY(this.cJp);
                    float x2 = motionEvent.getX(this.cJq);
                    float y2 = motionEvent.getY(this.cJq);
                    if (this.cJs) {
                        this.cJr = 0.0f;
                        this.cJs = false;
                    } else {
                        a(this.cJn, this.cJo, this.aPo, this.aPp, x2, y2, x, y);
                    }
                    if (this.cJt != null) {
                        this.cJt.a(this);
                    }
                    this.cJn = x2;
                    this.cJo = y2;
                    this.aPo = x;
                    this.aPp = y;
                    break;
                }
                break;
            case 5:
                this.cJn = motionEvent.getX();
                this.cJo = motionEvent.getY();
                this.cJq = motionEvent.findPointerIndex(motionEvent.getPointerId(motionEvent.getActionIndex()));
                this.cJr = 0.0f;
                this.cJs = true;
                break;
            case 6:
                this.cJq = -1;
                break;
        }
    }

    private float a(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8) {
        return G((float) Math.toDegrees((float) Math.atan2(f2 - f4, f - f3)), (float) Math.toDegrees((float) Math.atan2(f6 - f8, f5 - f7)));
    }

    private float G(float f, float f2) {
        this.cJr = (f2 % 360.0f) - (f % 360.0f);
        if (this.cJr < -180.0f) {
            this.cJr += 360.0f;
        } else if (this.cJr > 180.0f) {
            this.cJr -= 360.0f;
        }
        return this.cJr;
    }
}
