/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bdc
 * 原始类名 : EclairGestureDetector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bdc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.content.Context;
import android.view.MotionEvent;

/* compiled from: EclairGestureDetector.java */
@TargetApi(5)
/* loaded from: classes3.dex */
public class EclairGestureDetector extends CupcakeGestureDetector {
    private static final int INVALID_POINTER_ID = -1;
    private int aSc;
    private int mActivePointerId;

    public bdc(Context context) {
        super(context);
        this.mActivePointerId = -1;
        this.aSc = 0;
    }

    @Override // def.bdb
    float v(MotionEvent motionEvent) {
        try {
            return motionEvent.getX(this.aSc);
        } catch (Exception unused) {
            return motionEvent.getX();
        }
    }

    @Override // def.bdb
    float w(MotionEvent motionEvent) {
        try {
            return motionEvent.getY(this.aSc);
        } catch (Exception unused) {
            return motionEvent.getY();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x0048  */
    @Override // def.bdb, def.bde
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        try {
            if (action != 3) {
                if (action != 6) {
                    switch (action) {
                        case 0:
                            this.mActivePointerId = motionEvent.getPointerId(0);
                            break;
                    }
                } else {
                    int eB = com.mimikko.mimikkoui.photo_process.album.widget.photoview.a.eB(motionEvent.getAction());
                    if (motionEvent.getPointerId(eB) == this.mActivePointerId) {
                        int i = eB == 0 ? 1 : 0;
                        this.mActivePointerId = motionEvent.getPointerId(i);
                        this.aSe = motionEvent.getX(i);
                        this.aoq = motionEvent.getY(i);
                    }
                }
                this.aSc = motionEvent.findPointerIndex(this.mActivePointerId != -1 ? this.mActivePointerId : 0);
                return super.onTouchEvent(motionEvent);
            }
            return super.onTouchEvent(motionEvent);
        } catch (IllegalArgumentException unused) {
            return true;
        }
        this.mActivePointerId = -1;
        this.aSc = motionEvent.findPointerIndex(this.mActivePointerId != -1 ? this.mActivePointerId : 0);
    }
}
