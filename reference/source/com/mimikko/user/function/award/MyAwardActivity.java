package com.mimikko.user.function.award;

import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.view.GravityCompat;
import android.support.v7.widget.AppCompatImageView;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.AwardModel;
import com.mimikko.user.function.award.a;
import com.mimikko.user.function.award.c;
import com.mimikko.user.function.main.UserCenterActivity;
import def.atr;
import def.bfy;
import def.bfz;
import def.bgl;
import def.bgm;
import def.bgo;
import def.bgt;
import def.bha;
import def.bho;
import def.bhs;
import def.bht;
import def.bid;
import def.bja;
import def.blq;
import def.ff;
import java.util.Iterator;
import java.util.List;

@ff(path = com.mimikko.user.c.dlw)
/* loaded from: classes2.dex */
public class MyAwardActivity extends MvpActivity<a.b> implements a.InterfaceC0089a {
    private static final String TAG = "MyAwardActivity";
    private int cvG;
    private RecyclerView dlT;
    private RecyclerView dlU;
    private LinearLayout dlV;
    private MyAwardAdapter dlW;
    private c dlX;
    private TextView dlY;
    private TextView dlZ;
    private a dma;
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_my_reward;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: azu, reason: merged with bridge method [inline-methods] */
    public a.b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dlV.setBackgroundResource(b.f.toolbarBackgroundCustom);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        eP(true);
        this.dlU = (RecyclerView) findViewById(b.i.rlv_reward_progress);
        this.dlV = (LinearLayout) findViewById(b.i.ll_reward_header);
        this.dlY = (TextView) findViewById(b.i.tv_reward_next_value);
        this.dlZ = (TextView) findViewById(b.i.tv_reward_rule);
        this.dlT = (RecyclerView) findViewById(b.i.rlv_reward_list);
        this.dma = new a(this);
        this.dlU.addItemDecoration(this.dma);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.cvG = bja.auY().getSkinThemeColor();
        this.dlU.setHasFixedSize(true);
        this.dlT.addItemDecoration(new bgm(bgt.dip2px(this, 8.0f)));
        this.dlW = new MyAwardAdapter(this);
        this.dlT.setAdapter(this.dlW);
        this.dlX = new c(this);
        this.dlU.setAdapter(this.dlX);
        asy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        azv();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        a(this.dlZ, new View.OnClickListener() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$bEbWRwXk3TTI8_8ymA-AwXnp-TI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MyAwardActivity.this.bI(view);
            }
        });
        this.dlW.a(new j() { // from class: com.mimikko.user.function.award.-$$Lambda$UBUYiKzv4RbXjaBZpWx5RxXnkC0
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                MyAwardActivity.this.asy();
            }
        });
        this.dlW.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$tJZzzkEXsIr-2H4s1nK6rATZCdI
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                MyAwardActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        b(b.q.text_title_menu, new View.OnClickListener() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$sQS4kRjWlh7JQAWwos3Aae_XYdI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MyAwardActivity.this.aU(view);
            }
        });
        Drawable drawable = getResources().getDrawable(b.h.ic_user_task);
        drawable.setBounds(0, 0, bgt.dip2px(getContext(), 20.0f), bgt.dip2px(getContext(), 20.0f));
        this.cvU.getMenuTextView().setCompoundDrawables(drawable, null, null, null);
        this.dlX.a(new c.a() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$jnBqVvi_OmuFRlSlnELagv_aPuM
            @Override // com.mimikko.user.function.award.c.a
            public final void onItemClick(c cVar, int i) {
                MyAwardActivity.this.a(cVar, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        AwardModel item = this.dlW.getItem(i);
        if (item != null) {
            kn(item.id);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        atr.XL().eA("/user/center").Q("which_tab", UserCenterActivity.dqV).jm(67108864).cn(this);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(c cVar, int i) {
        ((a.b) this.cYO).oS(i);
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void b(boolean z, @Nullable List<AwardModel> list) {
        this.dlW.clearAll();
        bgl.d(TAG, "onLoadRewardListComplete success=" + z + ", list=" + list);
        if (z && list != null) {
            if (!list.isEmpty()) {
                this.dlW.addAll(list);
                return;
            } else {
                this.dlW.auv();
                return;
            }
        }
        this.dlW.auu();
    }

    private void dismissDialog() {
        if (this.mDialog != null && this.mDialog.isShowing()) {
            this.mDialog.dismiss();
        }
        this.mDialog = null;
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void a(boolean z, @Nullable String str, @NonNull String str2) {
        dismissDialog();
        bgl.d(TAG, "onExchangeComplete success=" + z + ", exchangeId =" + str);
        if (z && str != null) {
            for (AwardModel awardModel : this.dlW.getData()) {
                if (TextUtils.equals(awardModel.id, str)) {
                    awardModel.exchanged = true;
                    this.dlW.notifyDataSetChanged();
                    return;
                }
            }
            for (e eVar : this.dlX.getData()) {
                if (TextUtils.equals(eVar.dmy, str)) {
                    eVar.exchanged = true;
                    this.dlX.notifyDataSetChanged();
                    return;
                }
            }
            return;
        }
        if (TextUtils.isEmpty(str2)) {
            bht.a(this, "兑换失败!");
        } else {
            bht.a(this, str2);
        }
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void a(@Nullable d dVar) {
        if (dVar == null || dVar.dmw == null) {
            return;
        }
        b(dVar);
        this.dma.oQ(dVar.dmu);
        this.dlX.oQ(dVar.dmu);
        this.dlX.bA(dVar.dmw);
        this.dlU.post(new Runnable() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$nUD7kFv-Z96LpBnFHbaFLyrrW5I
            @Override // java.lang.Runnable
            public final void run() {
                MyAwardActivity.this.azw();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void azw() {
        blq.aq(this);
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void b(String str, int i, String str2) {
        bfz atM = new bfz.a(getContext()).nR(b.h.blank_loading).n(bho.B(getString(b.q.dialog_reward_no_complete_tip, new Object[]{str, Integer.valueOf(i)}), this.cvG)).b(b.q.cancel, (DialogInterface.OnClickListener) null).atM();
        a(atM, str2);
        atM.show();
        this.mDialog = atM;
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void g(final String str, String str2, String str3) {
        bfz atM = new bfz.a(getContext()).nR(b.h.blank_loading).n(bho.B(getString(b.q.dialog_reward_complete_tip, new Object[]{str2}), this.cvG)).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(b.q.dialog_reward_positive_text, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$cPILGZ9B98j10fX5HeoRWU2yOLM
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MyAwardActivity.this.c(str, dialogInterface, i);
            }
        }).atM();
        a(atM, str3);
        atM.show();
        this.mDialog = atM;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(String str, DialogInterface dialogInterface, int i) {
        kn(str);
    }

    @Override // com.mimikko.user.function.award.a.InterfaceC0089a
    public void km(String str) {
        this.mDialog = new bfz.a(getContext()).nR(b.h.ic_prompt_failed_100dp).n(str).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.user.function.award.-$$Lambda$MyAwardActivity$3McOUBiRBPUA3-oNLjYMrJODtuQ
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyAwardActivity.this.l(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return b.l.common_new_toolbar;
    }

    private void b(d dVar) {
        int i;
        Iterator<e> it = dVar.dmw.iterator();
        while (true) {
            if (!it.hasNext()) {
                i = 0;
                break;
            }
            e next = it.next();
            if (next.progress > dVar.dmu) {
                i = next.progress - dVar.dmu;
                break;
            }
        }
        this.dlY.setText(getString(b.q.text_next_get_reward_value, new Object[]{Integer.valueOf(i)}));
    }

    private void kn(@NonNull String str) {
        this.mDialog = bfy.fU(this);
        ((a.b) this.cYO).kn(str);
    }

    public void asy() {
        this.dlW.showLoading();
        ((a.b) this.cYO).asy();
    }

    private void azv() {
        this.mDialog = new bfz.a(this).nM(b.q.text_reward_rule_title).nO(b.q.text_reward_rule_content).nP(GravityCompat.START).a(b.q.know, (DialogInterface.OnClickListener) null).atN();
    }

    private void a(bfz bfzVar, String str) {
        bid.auF().a(this, str, bfzVar.atK(), bgt.dip2px(getContext(), 100.0f), bgt.dip2px(getContext(), 100.0f));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        dismissDialog();
        super.onDestroy();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        if (this.dlW != null) {
            this.dlW.co(this);
        }
    }

    private class a extends RecyclerView.ItemDecoration {
        private int cBo;
        private int dmb;
        private int dmc;
        private int dmd;
        private float dme;
        private int dmf;
        private Drawable dmg;
        private Drawable dmh;
        private Drawable dmi;
        private int dmj;
        private PorterDuffXfermode dmk;
        private Paint mPaint;

        public a(Context context) {
            int color;
            Resources resources = context.getResources();
            boolean avd = bja.auY().avd();
            this.cBo = bgt.dip2px(MyAwardActivity.this.getContext(), 30.0f);
            this.dmb = bgt.dip2px(MyAwardActivity.this.getContext(), 25.0f);
            if (avd) {
                color = resources.getColor(b.f.color_reward_progress_not_complete_custom);
            } else {
                color = resources.getColor(b.f.color_reward_progress_not_complete);
            }
            this.dmc = color;
            this.dmd = resources.getColor(b.f.color_reward_progress_complete);
            this.dmf = bgt.dip2px(context, 10.0f);
            this.dme = bgt.dip2px(context, 5.0f);
            this.dmg = bgo.getDrawable(context, b.h.ic_my_reward_unexchanged_16dp);
            this.dmh = bgo.getDrawable(context, b.h.ic_my_reward_exchanged_16dp);
            this.dmi = bhs.c(this.dmg, -1);
            if (avd) {
                this.dmg = bhs.c(this.dmg, bja.auY().getSkinThemeColor());
            }
            XP();
        }

        public void oQ(int i) {
            this.dmj = i;
        }

        private void XP() {
            this.dmk = new PorterDuffXfermode(PorterDuff.Mode.SRC_OUT);
            this.mPaint = new Paint();
            this.mPaint.setAntiAlias(true);
            this.mPaint.setStyle(Paint.Style.FILL);
            this.mPaint.setColor(this.dmc);
        }

        /* JADX WARN: Removed duplicated region for block: B:28:0x0176  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x018d  */
        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onDraw(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
            float f;
            float f2;
            int i;
            int i2;
            int i3;
            int b;
            int i4;
            Drawable drawable;
            int childCount = recyclerView.getChildCount();
            if (childCount == 0) {
                return;
            }
            int measuredWidth = recyclerView.getMeasuredWidth();
            double d = this.dme;
            Double.isNaN(d);
            double d2 = d * 0.5d;
            RectF rectF = new RectF();
            View childAt = recyclerView.getChildAt(0);
            int childAdapterPosition = recyclerView.getChildAdapterPosition(childAt);
            int a = a(recyclerView, childAt);
            float f3 = a;
            int i5 = (int) (f3 - (this.dme / 2.0f));
            int i6 = (int) ((this.dme / 2.0f) + f3);
            int left = childAdapterPosition == 0 ? childAt.getLeft() - this.dmb : 0;
            View childAt2 = recyclerView.getChildAt(childCount - 1);
            int left2 = recyclerView.getChildAdapterPosition(childAt2) == recyclerView.getAdapter().getItemCount() + (-1) ? childAt2.getLeft() + (childAt2.getMeasuredWidth() / 2) + this.dmf : measuredWidth;
            this.mPaint.setColor(-16777216);
            float f4 = left;
            float f5 = i5;
            float f6 = left2;
            float f7 = i6;
            int i7 = left;
            int saveLayer = canvas.saveLayer(f4, f5, f6, f7, this.mPaint, 31);
            canvas.drawARGB(0, 0, 0, 0);
            for (int i8 = 0; i8 < childCount; i8++) {
                View childAt3 = recyclerView.getChildAt(i8);
                canvas.drawCircle(childAt3.getLeft() + (childAt3.getMeasuredWidth() / 2), f3, this.dmf, this.mPaint);
            }
            this.mPaint.setXfermode(this.dmk);
            this.mPaint.setColor(this.dmc);
            if (childAdapterPosition != 0) {
                f = f5;
                f2 = f7;
                i = i7;
            } else {
                if (i7 > 0) {
                    rectF.set(f4, f5, this.dme + f4, f7);
                    f2 = f7;
                    f = f5;
                    canvas.drawArc(rectF, 90.0f, 180.0f, true, this.mPaint);
                    double d3 = i7;
                    Double.isNaN(d3);
                    i2 = (int) (d3 + d2);
                    float f8 = i2;
                    i3 = i2;
                    canvas.drawRect(f8, f, f6, f2, this.mPaint);
                    this.mPaint.setXfermode(null);
                    canvas.restoreToCount(saveLayer);
                    if (childAdapterPosition == 0 && i3 > 0 && this.dmj > 0) {
                        this.mPaint.setColor(this.dmd);
                        canvas.drawArc(rectF, 90.0f, 180.0f, true, this.mPaint);
                    }
                    b = b(recyclerView);
                    bgl.d(MyAwardActivity.TAG, " startCompleteLineX = " + i3 + " stopCompleteLineX = " + b);
                    if (b > i3) {
                        this.mPaint.setColor(this.dmd);
                        canvas.drawRect(f8, f, b, f2, this.mPaint);
                    }
                    for (i4 = 0; i4 < childCount; i4++) {
                        View childAt4 = recyclerView.getChildAt(i4);
                        int left3 = childAt4.getLeft() + (childAt4.getMeasuredWidth() / 2);
                        e oT = MyAwardActivity.this.dlX.oT(recyclerView.getChildAdapterPosition(childAt4));
                        boolean z = this.dmj >= oT.progress;
                        if (z) {
                            drawable = oT.exchanged ? this.dmh : this.dmi;
                        } else {
                            drawable = this.dmg;
                        }
                        this.mPaint.setColor(z ? this.dmd : this.dmc);
                        canvas.drawCircle(left3, f3, this.dmf, this.mPaint);
                        a(canvas, drawable, left3, a);
                    }
                }
                i = i7;
                f = f5;
                f2 = f7;
            }
            i2 = i;
            float f82 = i2;
            i3 = i2;
            canvas.drawRect(f82, f, f6, f2, this.mPaint);
            this.mPaint.setXfermode(null);
            canvas.restoreToCount(saveLayer);
            if (childAdapterPosition == 0) {
                this.mPaint.setColor(this.dmd);
                canvas.drawArc(rectF, 90.0f, 180.0f, true, this.mPaint);
            }
            b = b(recyclerView);
            bgl.d(MyAwardActivity.TAG, " startCompleteLineX = " + i3 + " stopCompleteLineX = " + b);
            if (b > i3) {
            }
            while (i4 < childCount) {
            }
        }

        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        public void onDrawOver(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
            super.onDrawOver(canvas, recyclerView, state);
        }

        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
            super.getItemOffsets(rect, view, recyclerView, state);
            if (recyclerView.getChildCount() == 0) {
                return;
            }
            if (recyclerView.getChildAdapterPosition(view) == 0) {
                rect.set(this.dmb, 0, 0, 0);
            } else {
                rect.set(this.cBo, 0, 0, 0);
            }
        }

        private int a(RecyclerView recyclerView, View view) {
            RecyclerView.ViewHolder childViewHolder = recyclerView.getChildViewHolder(view);
            if (!(childViewHolder instanceof c.b)) {
                return 0;
            }
            c.b bVar = (c.b) childViewHolder;
            AppCompatImageView appCompatImageView = bVar.dms;
            TextView textView = bVar.chw;
            return (int) (appCompatImageView.getBottom() + ((textView.getTop() - r0) * 0.5f) + recyclerView.getPaddingTop());
        }

        private int oR(int i) {
            e oT = MyAwardActivity.this.dlX.oT(i);
            if (oT == null) {
                return 1;
            }
            return oT.progress;
        }

        private int b(RecyclerView recyclerView) {
            int i;
            int itemCount = MyAwardActivity.this.dlX.getItemCount() - 1;
            int i2 = this.dmj;
            int i3 = itemCount;
            while (true) {
                if (i3 < 0) {
                    i3 = -1;
                    break;
                }
                int oR = oR(i3);
                if (this.dmj >= oR) {
                    i2 = i3 != itemCount ? this.dmj - oR : 0;
                } else {
                    i3--;
                }
            }
            int childCount = recyclerView.getChildCount() - 1;
            int i4 = Integer.MIN_VALUE;
            int i5 = 0;
            while (true) {
                if (childCount < 0) {
                    i = i5;
                    break;
                }
                View childAt = recyclerView.getChildAt(childCount);
                i = childAt.getWidth();
                int childLayoutPosition = recyclerView.getChildLayoutPosition(childAt);
                if (childLayoutPosition < i3) {
                    i4 = recyclerView.getWidth();
                    break;
                }
                if (childLayoutPosition == i3) {
                    i4 = (childAt.getWidth() / 2) + childAt.getLeft();
                    break;
                }
                if (childCount == 0 && childLayoutPosition - 1 == i3) {
                    if (childLayoutPosition == 0) {
                        i4 = childAt.getLeft() - this.dmb;
                    } else {
                        i4 = (childAt.getLeft() - this.cBo) - (childAt.getWidth() / 2);
                    }
                }
                childCount--;
                i5 = i;
            }
            if (i4 != Integer.MIN_VALUE && i2 > 0) {
                if (i3 < 0) {
                    i4 += (((this.dmb + (i / 2)) - this.dmf) * i2) / oR(0);
                } else {
                    i4 = i4 + this.dmf + ((((this.cBo + i) - (this.dmf * 2)) * i2) / (oR(i3 + 1) - oR(i3)));
                }
            }
            return bha.c(i4, 0, recyclerView.getWidth());
        }

        private void a(Canvas canvas, Drawable drawable, int i, int i2) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            canvas.save();
            drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
            canvas.translate(i - (intrinsicWidth / 2), i2 - (intrinsicHeight / 2));
            drawable.draw(canvas);
            canvas.restore();
        }
    }
}
