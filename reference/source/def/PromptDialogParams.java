/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgb
 * 原始类名 : PromptDialogParams
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.DialogInterface;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import java.util.List;

/* compiled from: PromptDialogParams.java */
/* loaded from: classes3.dex */
public final class PromptDialogParams {
    public Drawable cSB;
    public boolean cSC;
    public List<Integer> cSD;
    public boolean cSE;
    public a cSF;
    public CharSequence cSz;
    public ListAdapter mAdapter;
    public boolean[] mCheckedItems;
    public final Context mContext;
    public Cursor mCursor;
    public String mIsCheckedColumn;
    public boolean mIsMultiChoice;
    public boolean mIsSingleChoice;
    public CharSequence[] mItems;
    public String mLabelColumn;
    public CharSequence mMessage;
    public DialogInterface.OnClickListener mNegativeButtonListener;
    public CharSequence mNegativeButtonText;
    public DialogInterface.OnClickListener mNeutralButtonListener;
    public CharSequence mNeutralButtonText;
    public DialogInterface.OnCancelListener mOnCancelListener;
    public DialogInterface.OnMultiChoiceClickListener mOnCheckboxClickListener;
    public DialogInterface.OnClickListener mOnClickListener;
    public DialogInterface.OnDismissListener mOnDismissListener;
    public AdapterView.OnItemSelectedListener mOnItemSelectedListener;
    public DialogInterface.OnKeyListener mOnKeyListener;
    public DialogInterface.OnClickListener mPositiveButtonListener;
    public CharSequence mPositiveButtonText;
    public CharSequence mTitle;
    public View mView;
    public int mViewLayoutResId;
    public int cSA = 17;
    public int mCheckedItem = -1;
    public boolean cSG = true;
    public int mMaxHeight = -1;
    public boolean cSt = true;
    public boolean mCancelable = true;

    /* compiled from: PromptDialogParams.java */
    public interface R {
        void onPrepareListView(ListView listView);
    }

    public bgb(Context context) {
        this.mContext = context;
    }

    public void l(bga bgaVar) {
        bgaVar.eM(this.cSt);
        bgaVar.setMaxHeight(this.mMaxHeight);
        bgaVar.o(this.mTitle);
        bgaVar.p(this.mMessage);
        bgaVar.nT(this.cSA);
        bgaVar.f(this.mViewLayoutResId, this.mView);
        bgaVar.a(-1, this.mPositiveButtonText, this.mPositiveButtonListener, null);
        bgaVar.a(-2, this.mNegativeButtonText, this.mNegativeButtonListener, null);
        bgaVar.a(-3, this.mNeutralButtonText, this.mNeutralButtonListener, null);
        bgaVar.eK(this.cSG);
        if (this.cSC) {
            bgaVar.atO();
        }
        if (this.cSE) {
            bgaVar.C(this.cSB);
        } else if (this.mIsMultiChoice) {
            if (this.mItems != null) {
                bgaVar.b(this.mItems, this.mCheckedItems, this.mOnCheckboxClickListener);
            } else if (this.mCursor != null) {
                bgaVar.b(this.mCursor, this.mLabelColumn, this.mIsCheckedColumn, this.mOnCheckboxClickListener);
            }
        } else if (this.mIsSingleChoice) {
            if (this.mItems != null) {
                if (this.cSD != null) {
                    bgaVar.a(this.mItems, this.cSD, this.mOnClickListener);
                } else {
                    bgaVar.c(this.mItems, this.mOnClickListener);
                }
            } else if (this.mAdapter != null) {
                bgaVar.c(this.mAdapter, this.mOnClickListener);
            } else if (this.mCursor != null) {
                bgaVar.b(this.mCursor, this.mLabelColumn, this.mOnClickListener);
            }
        } else if (this.mItems != null) {
            bgaVar.b(this.mItems, this.mOnClickListener);
        } else if (this.mAdapter != null) {
            bgaVar.b(this.mAdapter, this.mOnClickListener);
        } else if (this.mCursor != null) {
            bgaVar.a(this.mCursor, this.mLabelColumn, this.mOnClickListener);
        }
        if (this.cSF != null) {
            bgaVar.a(this.cSF);
        }
        if (this.mIsSingleChoice) {
            bgaVar.setCheckedItem(this.mCheckedItem);
        }
    }
}
