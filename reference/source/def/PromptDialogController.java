/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bga
 * 原始类名 : PromptDialogController
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bga.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.DialogInterface;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Message;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.Spannable;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckedTextView;
import android.widget.CursorAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.SimpleCursorAdapter;
import android.widget.TextView;
import com.mimikko.mimikkoui.toolkit.widget.MaxFrameLayout;
import com.mimikko.mimikkoui.toolkit.widget.MaxListView;
import com.mimikko.mimikkoui.toolkit.widget.MaxScrollView;
import def.R;
import def.PromptDialogParams;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* compiled from: PromptDialogController.java */
/* loaded from: classes3.dex */
public final class PromptDialogController {
    private static final int cSd = bfp.j.prompt_dialog_item_text;
    private static final int cSe = bfp.h.list_item;
    private static final int cSf = bfp.j.prompt_dialog_single_choice;
    private static final int cSg = bfp.j.prompt_dialog_muti_choice;
    private static final int cSh = bfp.h.dialog_checked_textview;
    private final DialogInterface cSi;
    private LinearLayout cSj;
    private MaxScrollView cSk;
    private FrameLayout cSl;
    private MaxListView cSm;
    private int cSn;
    private boolean cSp;
    private boolean cSq;
    private boolean cSr;
    private bgc cSs;
    private boolean cSt;
    private Button mButtonNegative;
    private Message mButtonNegativeMessage;
    private CharSequence mButtonNegativeText;
    private Button mButtonNeutral;
    private Message mButtonNeutralMessage;
    private CharSequence mButtonNeutralText;
    private Button mButtonPositive;
    private Message mButtonPositiveMessage;
    private CharSequence mButtonPositiveText;
    public boolean[] mCheckedItems;
    private Context mContext;
    private Handler mHandler;
    private ImageView mImageView;
    private final LayoutInflater mInflater;
    private TextView mMessageView;
    private TextView mTitleView;
    private View mView;
    private final Window mWindow;
    public int mCheckedItem = -1;
    private boolean cSo = false;
    private int mMaxHeight = -1;
    private final View.OnClickListener cSu = new View.OnClickListener() { // from class: def.bga.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Message obtain = (view != bga.this.mButtonPositive || bga.this.mButtonPositiveMessage == null) ? (view != bga.this.mButtonNegative || bga.this.mButtonNegativeMessage == null) ? (view != bga.this.mButtonNeutral || bga.this.mButtonNeutralMessage == null) ? null : Message.obtain(bga.this.mButtonNeutralMessage) : Message.obtain(bga.this.mButtonNegativeMessage) : Message.obtain(bga.this.mButtonPositiveMessage);
            if (obtain != null) {
                obtain.sendToTarget();
            }
            if (bga.this.cSt) {
                bga.this.mHandler.obtainMessage(1, bga.this.cSi).sendToTarget();
            }
        }
    };

    public bga(Context context, DialogInterface dialogInterface, Window window) {
        this.mContext = context;
        this.cSi = dialogInterface;
        this.mWindow = window;
        this.mHandler = new R(dialogInterface);
        this.mInflater = LayoutInflater.from(context);
        window.requestFeature(1);
        this.mView = this.mInflater.inflate(bfp.j.prompt_dialog_container, (ViewGroup) null);
        this.cSj = (LinearLayout) this.mView.findViewById(bfp.h.container);
    }

    public void eK(boolean z) {
        bgc bgcVar = null;
        this.cSs = z ? bgc.atT() : null;
        if (this.cSs != null && this.cSs.themeColor != 0) {
            bgcVar = this.cSs;
        }
        this.cSs = bgcVar;
    }

    public void installContent() {
        this.mWindow.setContentView(this.mView);
        setupView();
    }

    public void setMaxHeight(int i) {
        this.mMaxHeight = i;
    }

    public void o(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            return;
        }
        this.mTitleView = (TextView) this.mInflater.inflate(bfp.j.prompt_dialog_title, (ViewGroup) this.cSj, false);
        this.mTitleView.setText(charSequence);
    }

    public void C(Drawable drawable) {
        if (this.mImageView == null) {
            this.mImageView = (ImageView) this.mInflater.inflate(bfp.j.prompt_dialog_image, (ViewGroup) this.cSj, false);
        }
        this.mImageView.setImageDrawable(drawable);
    }

    public ImageView atK() {
        return this.mImageView;
    }

    public void p(CharSequence charSequence) {
        ClickableSpan[] clickableSpanArr;
        if (TextUtils.isEmpty(charSequence)) {
            return;
        }
        this.cSk = (MaxScrollView) this.mInflater.inflate(bfp.j.prompt_dialog_message, (ViewGroup) this.cSj, false);
        this.mMessageView = (TextView) this.cSk.findViewById(bfp.h.dialog_text_message);
        atP();
        this.mMessageView.setText(charSequence);
        if (!(charSequence instanceof Spannable) || (clickableSpanArr = (ClickableSpan[]) ((Spannable) charSequence).getSpans(0, charSequence.length(), ClickableSpan.class)) == null || clickableSpanArr.length <= 0) {
            return;
        }
        this.mMessageView.setMovementMethod(LinkMovementMethod.getInstance());
    }

    public void f(int i, View view) {
        if (i == 0 && view == null) {
            return;
        }
        this.cSl = (FrameLayout) this.mInflater.inflate(bfp.j.prompt_dialog_view, (ViewGroup) this.cSj, false);
        if (i != 0) {
            view = this.mInflater.inflate(i, (ViewGroup) this.cSl, false);
        }
        this.cSl.addView(view);
    }

    public void atO() {
        View inflate = this.mInflater.inflate(bfp.j.prompt_dialog_loading_progress, (ViewGroup) null);
        if (this.cSs != null) {
            bhs.a((ProgressBar) inflate.findViewById(bfp.h.progressBar), this.cSs.themeColor);
        }
        this.cSl = (FrameLayout) this.mInflater.inflate(bfp.j.prompt_dialog_fullscreen_view, (ViewGroup) this.cSj, false);
        this.cSl.addView(inflate);
    }

    public void a(int i, CharSequence charSequence, DialogInterface.OnClickListener onClickListener, Message message) {
        if (TextUtils.isEmpty(charSequence)) {
            return;
        }
        if (message == null && onClickListener != null) {
            message = this.mHandler.obtainMessage(i, onClickListener);
        }
        switch (i) {
            case -3:
                this.mButtonNeutralText = charSequence;
                this.mButtonNeutralMessage = message;
                this.cSr = true;
                return;
            case -2:
                this.mButtonNegativeText = charSequence;
                this.mButtonNegativeMessage = message;
                this.cSq = true;
                return;
            case -1:
                this.mButtonPositiveText = charSequence;
                this.mButtonPositiveMessage = message;
                this.cSp = true;
                return;
            default:
                throw new IllegalArgumentException("Button does not exist");
        }
    }

    public void b(CharSequence[] charSequenceArr, DialogInterface.OnClickListener onClickListener) {
        b(new ArrayAdapter(this.mContext, cSd, cSe, charSequenceArr), onClickListener);
    }

    public void b(ListAdapter listAdapter, final DialogInterface.OnClickListener onClickListener) {
        this.cSm = a(listAdapter, onClickListener != null ? new AdapterView.OnItemClickListener() { // from class: def.-$$Lambda$bga$uOlquYV5L5H4xpJx97QQePUCzRQ
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                bga.this.b(onClickListener, adapterView, view, i, j);
            }
        } : null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(DialogInterface.OnClickListener onClickListener, AdapterView adapterView, View view, int i, long j) {
        if (onClickListener != null) {
            onClickListener.onClick(this.cSi, i);
            this.cSi.dismiss();
        }
    }

    public void a(Cursor cursor, String str, DialogInterface.OnClickListener onClickListener) {
        b(new SimpleCursorAdapter(this.mContext, cSd, cursor, new String[]{str}, new int[]{cSe}, 2), onClickListener);
    }

    public void c(CharSequence[] charSequenceArr, DialogInterface.OnClickListener onClickListener) {
        b bVar = new ArchTaskExecutor(this.mContext, cSf, cSh, new ArrayList(Arrays.asList(charSequenceArr)));
        if (this.cSs != null) {
            bVar.nU(this.cSs.themeColor);
        }
        c(bVar, onClickListener);
    }

    public void a(CharSequence[] charSequenceArr, List<Integer> list, DialogInterface.OnClickListener onClickListener) {
        b bVar = new ArchTaskExecutor(this.mContext, cSf, cSh, new ArrayList(Arrays.asList(charSequenceArr)), list);
        if (this.cSs != null) {
            bVar.nU(this.cSs.themeColor);
        }
        c(bVar, onClickListener);
    }

    public void c(ListAdapter listAdapter, final DialogInterface.OnClickListener onClickListener) {
        this.cSm = a(listAdapter, new AdapterView.OnItemClickListener() { // from class: def.-$$Lambda$bga$YYMLAdfdMiKUm3T7KiI8rUqEulE
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                bga.this.a(onClickListener, adapterView, view, i, j);
            }
        });
        this.cSm.setChoiceMode(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(DialogInterface.OnClickListener onClickListener, AdapterView adapterView, View view, int i, long j) {
        if (onClickListener != null) {
            onClickListener.onClick(this.cSi, i);
        }
    }

    public void bi(List<? extends CharSequence> list) {
        if (this.cSm == null || !(this.cSm.getAdapter() instanceof ArrayAdapter)) {
            return;
        }
        ArrayAdapter arrayAdapter = (ArrayAdapter) this.cSm.getAdapter();
        arrayAdapter.clear();
        arrayAdapter.addAll(list);
        arrayAdapter.notifyDataSetChanged();
    }

    public void b(Cursor cursor, String str, DialogInterface.OnClickListener onClickListener) {
        c(new SimpleCursorAdapter(this.mContext, cSf, cursor, new String[]{str}, new int[]{cSh}, 2), onClickListener);
    }

    public void b(CharSequence[] charSequenceArr, boolean[] zArr, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
        a(charSequenceArr, zArr);
        a(new ArrayAdapter<CharSequence>(this.mContext, cSg, cSh, new ArrayList(Arrays.asList(charSequenceArr))) { // from class: def.bga.2
            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public View getView(int i, View view, ViewGroup viewGroup) {
                View view2 = super.getView(i, view, viewGroup);
                if (bga.this.mCheckedItems != null && bga.this.cSm != null && bga.this.mCheckedItems[i]) {
                    bga.this.cSm.setItemChecked(i, true);
                }
                return view2;
            }
        }, onMultiChoiceClickListener);
    }

    private void a(CharSequence[] charSequenceArr, boolean[] zArr) {
        if (zArr == null) {
            return;
        }
        if (charSequenceArr.length == zArr.length) {
            this.mCheckedItems = zArr;
            return;
        }
        this.mCheckedItems = new boolean[charSequenceArr.length];
        int i = 0;
        while (i < charSequenceArr.length) {
            this.mCheckedItems[i] = i < zArr.length && zArr[i];
            i++;
        }
    }

    public void b(Cursor cursor, final String str, final String str2, DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
        a(new CursorAdapter(this.mContext, cursor, false) { // from class: def.bga.3
            private final int mIsCheckedIndex;
            private final int mLabelIndex;

            {
                Cursor cursor2 = getCursor();
                this.mLabelIndex = cursor2.getColumnIndexOrThrow(str);
                this.mIsCheckedIndex = cursor2.getColumnIndexOrThrow(str2);
            }

            @Override // android.widget.CursorAdapter
            public void bindView(View view, Context context, Cursor cursor2) {
                ((CheckedTextView) view.findViewById(bga.cSh)).setText(cursor2.getString(this.mLabelIndex));
                if (bga.this.cSm != null) {
                    bga.this.cSm.setItemChecked(cursor2.getPosition(), cursor2.getInt(this.mIsCheckedIndex) == 1);
                }
            }

            @Override // android.widget.CursorAdapter
            public View newView(Context context, Cursor cursor2, ViewGroup viewGroup) {
                return bga.this.mInflater.inflate(bga.cSg, viewGroup, false);
            }
        }, onMultiChoiceClickListener);
    }

    private void a(ListAdapter listAdapter, final DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
        this.cSm = a(listAdapter, new AdapterView.OnItemClickListener() { // from class: def.-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                bga.this.a(onMultiChoiceClickListener, adapterView, view, i, j);
            }
        });
        this.cSm.setChoiceMode(2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener, AdapterView adapterView, View view, int i, long j) {
        if (onMultiChoiceClickListener == null || this.cSm == null) {
            return;
        }
        if (this.mCheckedItems != null) {
            this.mCheckedItems[i] = this.cSm.isItemChecked(i);
        }
        onMultiChoiceClickListener.onClick(this.cSi, i, this.cSm.isItemChecked(i));
    }

    private MaxListView a(ListAdapter listAdapter, AdapterView.OnItemClickListener onItemClickListener) {
        MaxListView maxListView = (MaxListView) this.mInflater.inflate(bfp.j.prompt_dialog_list, (ViewGroup) this.cSj, false);
        maxListView.setAdapter(listAdapter);
        maxListView.setOnItemClickListener(onItemClickListener);
        return maxListView;
    }

    public void a(bgb.a aVar) {
        if (this.cSm != null) {
            aVar.onPrepareListView(this.cSm);
        }
    }

    public void setCheckedItem(int i) {
        this.mCheckedItem = i;
        if (this.cSm != null) {
            this.cSm.setItemChecked(i, true);
            this.cSm.setSelection(i);
        }
    }

    private void setupView() {
        this.cSj.removeAllViews();
        boolean z = this.mTitleView != null;
        boolean z2 = this.cSk != null;
        boolean z3 = this.mImageView != null;
        boolean z4 = this.cSl != null;
        boolean z5 = this.cSm != null;
        if (z) {
            this.cSj.addView(this.mTitleView);
        }
        if (z3) {
            this.cSj.addView(this.mImageView);
        }
        if (z2) {
            if (this.mMaxHeight > -1) {
                this.cSk.setMaxHeight(this.mMaxHeight);
            }
            LinearLayout.LayoutParams atQ = atQ();
            atQ.weight = 1.0f;
            this.cSj.addView(this.cSk, atQ);
        }
        if (z5) {
            if (this.mMaxHeight > -1) {
                this.cSm.setMaxHeight(this.mMaxHeight);
            }
            LinearLayout.LayoutParams atQ2 = atQ();
            atQ2.weight = 1.0f;
            this.cSj.addView(this.cSm, atQ2);
        }
        if (z4) {
            if (this.mMaxHeight > -1 && (this.cSl instanceof MaxFrameLayout)) {
                ((MaxFrameLayout) this.cSl).setMaxHeight(this.mMaxHeight);
            }
            LinearLayout.LayoutParams atQ3 = atQ();
            atQ3.weight = 1.0f;
            this.cSj.addView(this.cSl, atQ3);
        }
        eL(z4);
    }

    public void nT(int i) {
        if (this.mMessageView != null) {
            this.mMessageView.setGravity(i);
        }
    }

    private void eL(boolean z) {
        int i;
        if (this.cSp || this.cSq || this.cSr) {
            if (z && canTextInput(this.cSl)) {
                this.cSo = false;
            } else {
                this.mWindow.setFlags(131072, 131072);
            }
            LayoutInflater layoutInflater = this.mInflater;
            if (this.cSn != 0) {
                i = this.cSn;
            } else {
                boolean z2 = this.cSo;
                i = bfp.j.prompt_dialog_buttons_horizontal;
            }
            View inflate = layoutInflater.inflate(i, (ViewGroup) this.cSj, false);
            this.mButtonPositive = (Button) inflate.findViewById(bfp.h.btn_positive);
            if (this.cSp) {
                this.mButtonPositive.setText(this.mButtonPositiveText);
                this.mButtonPositive.setOnClickListener(this.cSu);
                if (this.cSs != null) {
                    this.mButtonPositive.setTextColor(this.cSs.themeColor);
                }
            } else {
                this.mButtonPositive.setVisibility(8);
            }
            this.mButtonNegative = (Button) inflate.findViewById(bfp.h.btn_negative);
            if (this.cSq) {
                this.mButtonNegative.setText(this.mButtonNegativeText);
                this.mButtonNegative.setOnClickListener(this.cSu);
            } else {
                this.mButtonNegative.setVisibility(8);
            }
            this.mButtonNeutral = (Button) inflate.findViewById(bfp.h.btn_neutral);
            if (this.cSr) {
                this.mButtonNeutral.setText(this.mButtonNeutralText);
                this.mButtonNeutral.setOnClickListener(this.cSu);
            } else {
                this.mButtonNeutral.setVisibility(8);
            }
            this.cSj.addView(inflate);
        }
    }

    static boolean canTextInput(View view) {
        if (view.onCheckIsTextEditor()) {
            return true;
        }
        if (!(view instanceof ViewGroup)) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        while (childCount > 0) {
            childCount--;
            if (canTextInput(viewGroup.getChildAt(childCount))) {
                return true;
            }
        }
        return false;
    }

    public Button getButton(int i) {
        switch (i) {
            case -3:
                return this.mButtonNeutral;
            case -2:
                return this.mButtonNegative;
            case -1:
                return this.mButtonPositive;
            default:
                return null;
        }
    }

    public ListView getListView() {
        return this.cSm;
    }

    public void setTitle(CharSequence charSequence) {
        if (this.mTitleView != null) {
            ((TextView) this.mTitleView.findViewById(bfp.h.dialog_text_title)).setText(charSequence);
        } else {
            o(charSequence);
        }
    }

    public void eM(boolean z) {
        this.cSt = z;
    }

    private void atP() {
        int i = Build.VERSION.SDK_INT;
    }

    private LinearLayout.LayoutParams atQ() {
        return new LinearLayout.LayoutParams(-1, -2);
    }

    /* compiled from: PromptDialogController.java */
    private static final class R extends Handler {
        private static final int MSG_DISMISS_DIALOG = 1;
        private WeakReference<DialogInterface> mDialog;

        a(DialogInterface dialogInterface) {
            this.mDialog = new WeakReference<>(dialogInterface);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i != 1) {
                switch (i) {
                    case -3:
                    case -2:
                    case -1:
                        ((DialogInterface.OnClickListener) message.obj).onClick(this.mDialog.get(), message.what);
                        break;
                }
            }
            ((DialogInterface) message.obj).dismiss();
        }
    }

    /* compiled from: PromptDialogController.java */
    private static class ArchTaskExecutor extends ArrayAdapter<CharSequence> {

        @ColorInt
        private int cSy;

        @ColorInt
        private List<Integer> colors;

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.BaseAdapter, android.widget.Adapter
        public boolean hasStableIds() {
            return true;
        }

        public b(Context context, int i, int i2, List<CharSequence> list) {
            super(context, i, i2, list);
        }

        public b(Context context, int i, int i2, List<CharSequence> list, @ColorInt List<Integer> list2) {
            super(context, i, i2, list);
            this.colors = list2;
        }

        public void nU(int i) {
            this.cSy = i;
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        @NonNull
        public View getView(int i, @Nullable View view, @NonNull ViewGroup viewGroup) {
            View view2 = super.getView(i, view, viewGroup);
            if (view2 instanceof TextView) {
                TextView textView = (TextView) view2;
                if (this.colors != null && i >= 0 && i < this.colors.size()) {
                    textView.setTextColor(this.colors.get(i).intValue());
                }
                if (this.cSy != 0) {
                    bhs.a(textView, this.cSy);
                }
            }
            return view2;
        }
    }
}
