/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfz
 * 原始类名 : PromptDialog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.ArrayRes;
import android.support.annotation.DrawableRes;
import android.support.annotation.LayoutRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v7.content.res.AppCompatResources;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import def.R;
import java.util.List;

/* compiled from: PromptDialog.java */
/* loaded from: classes3.dex */
public class PromptDialog extends Dialog {
    private bga cSb;
    private Context mContext;

    public bfz(Context context) {
        this(context, 0);
    }

    public bfz(Context context, int i) {
        super(context, nK(i));
        this.mContext = context;
        this.cSb = new PromptDialogController(getContext(), this, getWindow());
    }

    protected bfz(Context context, boolean z, DialogInterface.OnCancelListener onCancelListener) {
        this(context, 0);
        setCancelable(z);
        setOnCancelListener(onCancelListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int nK(int i) {
        return i >= 16777216 ? i : bfp.l.OsDialogAlert;
    }

    @Override // android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.cSb.installContent();
    }

    @Override // android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        this.cSb.setTitle(charSequence);
    }

    public ImageView atK() {
        return this.cSb.atK();
    }

    public Button getButton(int i) {
        return this.cSb.getButton(i);
    }

    public ListView getListView() {
        return this.cSb.getListView();
    }

    public void bi(@NonNull List<? extends CharSequence> list) {
        this.cSb.bi(list);
    }

    /* compiled from: PromptDialog.java */
    public static class R {
        private final bgb cSc;

        public a(Context context) {
            this(context, 0);
        }

        public a(Context context, int i) {
            this.cSc = new PromptDialogParams(new ContextThemeWrapper(context, bfz.nK(i)));
        }

        public Context getContext() {
            return this.cSc.mContext;
        }

        public a nM(@StringRes int i) {
            this.cSc.mTitle = this.cSc.mContext.getText(i);
            return this;
        }

        public a l(CharSequence charSequence) {
            this.cSc.mTitle = charSequence;
            return this;
        }

        public a nN(@StringRes int i) {
            this.cSc.cSz = this.cSc.mContext.getText(i);
            return this;
        }

        public a m(CharSequence charSequence) {
            this.cSc.cSz = charSequence;
            return this;
        }

        public a nO(@StringRes int i) {
            this.cSc.mMessage = this.cSc.mContext.getText(i);
            return this;
        }

        public a n(CharSequence charSequence) {
            this.cSc.mMessage = charSequence;
            return this;
        }

        public a nP(int i) {
            this.cSc.cSA = i;
            return this;
        }

        public a B(@Nullable Drawable drawable) {
            this.cSc.cSB = drawable;
            this.cSc.cSE = drawable != null;
            return this;
        }

        public a nQ(int i) {
            this.cSc.mMaxHeight = i;
            return this;
        }

        public a atL() {
            this.cSc.cSC = true;
            return this;
        }

        public a nR(@DrawableRes int i) {
            return B(AppCompatResources.getDrawable(this.cSc.mContext, i));
        }

        public a eI(boolean z) {
            this.cSc.cSt = z;
            return this;
        }

        public a a(@StringRes int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mPositiveButtonText = this.cSc.mContext.getText(i);
            this.cSc.mPositiveButtonListener = onClickListener;
            return this;
        }

        public a a(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mPositiveButtonText = charSequence;
            this.cSc.mPositiveButtonListener = onClickListener;
            return this;
        }

        public a b(@StringRes int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mNegativeButtonText = this.cSc.mContext.getText(i);
            this.cSc.mNegativeButtonListener = onClickListener;
            return this;
        }

        public a b(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mNegativeButtonText = charSequence;
            this.cSc.mNegativeButtonListener = onClickListener;
            return this;
        }

        public a c(@StringRes int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mNeutralButtonText = this.cSc.mContext.getText(i);
            this.cSc.mNeutralButtonListener = onClickListener;
            return this;
        }

        public a c(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mNeutralButtonText = charSequence;
            this.cSc.mNeutralButtonListener = onClickListener;
            return this;
        }

        public a eJ(boolean z) {
            this.cSc.mCancelable = z;
            return this;
        }

        public a a(DialogInterface.OnCancelListener onCancelListener) {
            this.cSc.mOnCancelListener = onCancelListener;
            return this;
        }

        public a a(DialogInterface.OnDismissListener onDismissListener) {
            this.cSc.mOnDismissListener = onDismissListener;
            return this;
        }

        public a a(DialogInterface.OnKeyListener onKeyListener) {
            this.cSc.mOnKeyListener = onKeyListener;
            return this;
        }

        public a d(@ArrayRes int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mItems = this.cSc.mContext.getResources().getTextArray(i);
            this.cSc.mOnClickListener = onClickListener;
            return this;
        }

        public a a(CharSequence[] charSequenceArr, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mItems = charSequenceArr;
            this.cSc.mOnClickListener = onClickListener;
            return this;
        }

        public a a(List<? extends CharSequence> list, DialogInterface.OnClickListener onClickListener) {
            return a((CharSequence[]) list.toArray(new CharSequence[list.size()]), onClickListener);
        }

        public a a(ListAdapter listAdapter, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mAdapter = listAdapter;
            this.cSc.mOnClickListener = onClickListener;
            return this;
        }

        public a a(Cursor cursor, DialogInterface.OnClickListener onClickListener, String str) {
            this.cSc.mCursor = cursor;
            this.cSc.mLabelColumn = str;
            this.cSc.mOnClickListener = onClickListener;
            return this;
        }

        public a a(@ArrayRes int i, boolean[] zArr, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            this.cSc.mItems = this.cSc.mContext.getResources().getTextArray(i);
            this.cSc.mCheckedItems = zArr;
            this.cSc.mOnCheckboxClickListener = onMultiChoiceClickListener;
            this.cSc.mIsMultiChoice = true;
            return this;
        }

        public a a(CharSequence[] charSequenceArr, boolean[] zArr, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            this.cSc.mItems = charSequenceArr;
            this.cSc.mCheckedItems = zArr;
            this.cSc.mOnCheckboxClickListener = onMultiChoiceClickListener;
            this.cSc.mIsMultiChoice = true;
            return this;
        }

        public a a(List<String> list, boolean[] zArr, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            this.cSc.mItems = (CharSequence[]) list.toArray(new String[list.size()]);
            this.cSc.mCheckedItems = zArr;
            this.cSc.mOnCheckboxClickListener = onMultiChoiceClickListener;
            this.cSc.mIsMultiChoice = true;
            return this;
        }

        public a a(Cursor cursor, String str, String str2, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            this.cSc.mCursor = cursor;
            this.cSc.mIsCheckedColumn = str;
            this.cSc.mLabelColumn = str2;
            this.cSc.mOnCheckboxClickListener = onMultiChoiceClickListener;
            this.cSc.mIsMultiChoice = true;
            return this;
        }

        public a a(@ArrayRes int i, int i2, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mItems = this.cSc.mContext.getResources().getTextArray(i);
            this.cSc.mCheckedItem = i2;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(Cursor cursor, int i, String str, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mCursor = cursor;
            this.cSc.mCheckedItem = i;
            this.cSc.mLabelColumn = str;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(CharSequence[] charSequenceArr, int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mItems = charSequenceArr;
            this.cSc.mCheckedItem = i;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(List<String> list, int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mItems = (CharSequence[]) list.toArray(new CharSequence[list.size()]);
            this.cSc.mCheckedItem = i;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(List<String> list, List<Integer> list2, int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.cSD = list2;
            this.cSc.mItems = (CharSequence[]) list.toArray(new CharSequence[list.size()]);
            this.cSc.mCheckedItem = i;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(ListAdapter listAdapter, int i, DialogInterface.OnClickListener onClickListener) {
            this.cSc.mAdapter = listAdapter;
            this.cSc.mCheckedItem = i;
            this.cSc.mOnClickListener = onClickListener;
            this.cSc.mIsSingleChoice = true;
            return this;
        }

        public a a(AdapterView.OnItemSelectedListener onItemSelectedListener) {
            this.cSc.mOnItemSelectedListener = onItemSelectedListener;
            return this;
        }

        public a nS(@LayoutRes int i) {
            this.cSc.mView = null;
            this.cSc.mViewLayoutResId = i;
            return this;
        }

        public a bW(View view) {
            this.cSc.mView = view;
            this.cSc.mViewLayoutResId = 0;
            return this;
        }

        public bfz atM() {
            bfz bfzVar;
            if (this.cSc.cSC) {
                bfzVar = new PromptDialog(this.cSc.mContext, bfp.l.OsFullscreenPrompt);
            } else {
                bfzVar = new PromptDialog(this.cSc.mContext);
                bfzVar.setCanceledOnTouchOutside(this.cSc.mCancelable);
            }
            bfzVar.setOnCancelListener(this.cSc.mOnCancelListener);
            bfzVar.setCancelable(this.cSc.mCancelable);
            this.cSc.l(bfzVar.cSb);
            bfzVar.setOnDismissListener(this.cSc.mOnDismissListener);
            if (this.cSc.mOnKeyListener != null) {
                bfzVar.setOnKeyListener(this.cSc.mOnKeyListener);
            }
            return bfzVar;
        }

        public bfz atN() {
            bfz atM = atM();
            atM.show();
            return atM;
        }
    }
}
