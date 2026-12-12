/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axu
 * 原始类名 : MemoryInfoProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.NonNull;
import android.support.v4.media.session.PlaybackStateCompat;
import android.support.v7.widget.AppCompatTextView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.float_ball.f;
import java.util.Locale;

/* compiled from: MemoryInfoProxy.java */
/* loaded from: classes3.dex */
public class MemoryInfoProxy extends BaseFloatBallProxy {
    private static final String TAG = "MemoryInfoProxy";
    public static final long cgC = 30000;
    public static final int cgD = 12;
    public static final int cgE = 1024;
    public static final int cgF = 1048576;
    public static final int cgG = 1073741824;
    private Runnable bm;
    private Handler mHandler;
    private TextView mTextView;

    @Override // com.mimikko.mimikkoui.float_ball.e
    public int getType() {
        return 1;
    }

    public axu(@NonNull Context context) {
        super(context);
        this.bm = new Runnable() { // from class: def.axu.1
            @Override // java.lang.Runnable
            public void run() {
                if (axu.this.mTextView != null) {
                    bgl.d(axu.TAG, "refresh mem");
                    axu.this.mTextView.setText(axu.ec(axu.this.mContext));
                    axu.this.mHandler.postDelayed(axu.this.bm, 30000L);
                }
            }
        };
        this.mHandler = new Handler(Looper.getMainLooper());
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void onClick() {
        bgl.d(TAG, "onClick");
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    @NonNull
    public View i(@NonNull ViewGroup viewGroup) {
        this.mTextView = new AppCompatTextView(viewGroup.getContext());
        this.mTextView.setTextColor(-7829368);
        this.mTextView.setGravity(17);
        this.mTextView.setTextAlignment(4);
        this.mTextView.setBackgroundResource(f.h.bg_float_ball_circle);
        bhs.x(this.mTextView, -1);
        this.mTextView.setTextSize(1, 12.0f);
        this.mTextView.setTypeface(Typeface.createFromAsset(this.mContext.getAssets(), "fonts/mem_info.ttf"));
        return this.mTextView;
    }

    @Override // def.axt, com.mimikko.mimikkoui.float_ball.e
    public void kO(int i) {
        super.kO(i);
        if (this.mTextView != null) {
            this.mTextView.setTextColor(i);
        }
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agT() {
        bgl.d(TAG, "onAttachedView");
        this.mHandler.post(this.bm);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agU() {
        bgl.d(TAG, "onDetachedView");
        this.mTextView = null;
        this.mHandler.removeCallbacks(this.bm);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String ec(@NonNull Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        if (activityManager == null) {
            bgl.e(TAG, "gainUnusedPercentMemory, null ActivityManager");
            return null;
        }
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        bgl.d(TAG, "gainUnusedMemory availMem=" + bgw.cC(memoryInfo.availMem) + ", totalMem=" + bgw.cC(memoryInfo.totalMem));
        if (memoryInfo.totalMem <= 0) {
            bgl.e(TAG, "gainUnusedPercentMemory, 0 totalMem");
            return null;
        }
        return (((memoryInfo.totalMem - memoryInfo.availMem) * 100) / memoryInfo.totalMem) + "%";
    }

    private static String ed(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        if (activityManager == null) {
            return null;
        }
        activityManager.getMemoryInfo(memoryInfo);
        bgl.d(TAG, "gainUnusedMemory availMem=" + bgw.cC(memoryInfo.availMem) + ", totalMem=" + bgw.cC(memoryInfo.totalMem));
        return cg(memoryInfo.availMem);
    }

    public static String cg(long j) {
        if (j < 1024) {
            return j + "b";
        }
        if (j < PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED) {
            float f = j / 1024.0f;
            if (f < 100.0f) {
                return String.format(Locale.getDefault(), "%.1fkb", Float.valueOf(f));
            }
            return ((int) (f + 0.5f)) + "kb";
        }
        if (j >= 1073741824) {
            return String.format(Locale.getDefault(), "%.1fG", Float.valueOf(j / 1.07374182E9f));
        }
        float f2 = j / 1048576.0f;
        if (f2 < 100.0f) {
            return String.format(Locale.getDefault(), "%.1fmb", Float.valueOf(f2));
        }
        return ((int) (f2 + 0.5f)) + "mb";
    }
}
