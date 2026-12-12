package com.mimikko.user.function.feedback.detail;

import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.DividerItemDecoration;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ClickableSpan;
import android.view.View;
import android.widget.TextView;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.user.b;
import com.mimikko.user.c;
import com.mimikko.user.function.feedback.PhotoBrowserActivity;
import def.atr;
import def.bgl;
import def.bgw;
import def.bhs;
import def.bja;
import def.blh;
import def.bli;
import def.blj;
import def.blo;
import def.bma;
import def.fc;
import def.ff;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

@ff(eV = 1, path = "/user/feedback_detail")
/* loaded from: classes2.dex */
public class FeedbackDetailActivity extends BaseSkinActivity {
    private static final String TAG = "FeedbackDetailActivity";
    private static final int dno = 111;
    private SimpleDateFormat bVZ = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.getDefault());
    private blo dmn;

    @fc(name = c.dlx)
    public int dnp;

    @fc(name = c.dly)
    public boolean dnq;
    private TextView dnr;
    private SwipeRefreshLayout dns;
    private FeedbackDetailAdapter dnt;
    private String dnu;
    private boolean dnv;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_feedback_detail;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        super.o(bundle);
        atr.XL().inject(this);
        eP(true);
        this.dnu = bma.aCU().getUserName();
        this.dnr = (TextView) findViewById(b.i.btn_feedback_comment);
        bhs.x(this.dnr, bja.auY().getSkinThemeColor());
        this.dns = (SwipeRefreshLayout) findViewById(b.i.swipe_refresh);
        this.dns.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.mRecyclerView = (RecyclerView) findViewById(b.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        Drawable drawable = ContextCompat.getDrawable(this, b.h.preference_divider);
        DividerItemDecoration dividerItemDecoration = new DividerItemDecoration(this, 1);
        dividerItemDecoration.setDrawable(drawable);
        this.mRecyclerView.addItemDecoration(dividerItemDecoration);
        this.dnt = new FeedbackDetailAdapter(this);
        this.mRecyclerView.setAdapter(this.dnt);
        this.dnt.a(new j() { // from class: com.mimikko.user.function.feedback.detail.-$$Lambda$FeedbackDetailActivity$goSzfCqQ0Ko6muH-q81jckkN3Ew
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                FeedbackDetailActivity.this.azP();
            }
        });
        this.dmn = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azP();
        if (this.dnq) {
            this.dnr.setVisibility(8);
        }
        a(this.dnr, new View.OnClickListener() { // from class: com.mimikko.user.function.feedback.detail.-$$Lambda$FeedbackDetailActivity$5zc1-vZbWvQOTZOUascRKQvGO64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FeedbackDetailActivity.this.aK(view);
            }
        });
        this.dns.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.user.function.feedback.detail.-$$Lambda$FeedbackDetailActivity$tpuO9dqLGL9Q_OppciLWxOy0R_M
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                FeedbackDetailActivity.this.acb();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        atr.XL().eA(c.dlv).p(c.dlx, this.dnp).o(this, 111);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acb() {
        if (this.dnv) {
            azQ();
        } else {
            azP();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
        if (this.dnt != null) {
            this.dnt.co(this);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void azP() {
        this.dns.setRefreshing(true);
        com.mimikko.common.network.a.a(this.dmn.pp(this.dnp), new com.mimikko.common.network.c<blj>(this) { // from class: com.mimikko.user.function.feedback.detail.FeedbackDetailActivity.1
            @Override // com.mimikko.common.network.c
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void onSuccess(blj bljVar) {
                bgl.d(FeedbackDetailActivity.TAG, "requestFeedbackDetails data=" + bljVar);
                bli a2 = FeedbackDetailActivity.this.a(bljVar);
                FeedbackDetailActivity.this.dnt.clearAll();
                FeedbackDetailActivity.this.dnt.a(a2);
                FeedbackDetailActivity.this.dnv = true;
                FeedbackDetailActivity.this.azQ();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(FeedbackDetailActivity.TAG, "requestFeedbackDetails onEnd success=" + z);
                super.cE(z);
                if (z) {
                    return;
                }
                FeedbackDetailActivity.this.dnt.auu();
                FeedbackDetailActivity.this.dns.setRefreshing(false);
            }
        }, agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public bli a(@NonNull blj bljVar) {
        bli bliVar = new bli();
        bliVar.dnI = n(bljVar.dnO, b.q.feedback_label_prefix_phone_type);
        bliVar.dnH = n(bljVar.dnO, b.q.feedback_label_prefix_type);
        bliVar.dnJ = n(bljVar.dnO, b.q.feedback_label_prefix_module);
        bliVar.dnE = bljVar.dnE;
        bliVar.title = bljVar.title;
        bliVar.dnL = this.bVZ.format(new Date(bljVar.createTime));
        bliVar.content = bljVar.content;
        ArrayList arrayList = new ArrayList();
        if (!TextUtils.isEmpty(bljVar.dnN)) {
            arrayList.add(bljVar.dnN + "(QQ)");
        }
        if (!TextUtils.isEmpty(bljVar.email)) {
            arrayList.add(bljVar.email + "(邮箱)");
        }
        if (!TextUtils.isEmpty(bljVar.dnM)) {
            arrayList.add(bljVar.dnM + "(手机)");
        }
        bliVar.dnG = TextUtils.join("\n", arrayList);
        if (bljVar.dnB != null) {
            bliVar.dnK = bB(bljVar.dnB);
        }
        bgl.d(TAG, "parseDetailModel: detailModel=" + bliVar);
        return bliVar;
    }

    private String n(@Nullable List<String> list, @StringRes int i) {
        if (list == null || list.isEmpty()) {
            return null;
        }
        String trim = getString(i).trim();
        for (String str : list) {
            if (!TextUtils.isEmpty(str) && str.trim().startsWith(trim)) {
                return str.substring(trim.length()).trim();
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void azQ() {
        com.mimikko.common.network.a.a(this.dmn.pq(this.dnp), new com.mimikko.common.network.c<List<blh>>(this) { // from class: com.mimikko.user.function.feedback.detail.FeedbackDetailActivity.2
            @Override // com.mimikko.common.network.c
            /* renamed from: ap, reason: merged with bridge method [inline-methods] */
            public void onSuccess(List<blh> list) {
                if (list != null) {
                    for (blh blhVar : list) {
                        if (blhVar.dnB != null) {
                            blhVar.dnC = FeedbackDetailActivity.this.bB(blhVar.dnB);
                        }
                        blhVar.dnD = FeedbackDetailActivity.this.bVZ.format(Long.valueOf(blhVar.updateTime));
                        if (blhVar.dnA) {
                            blhVar.userName = FeedbackDetailActivity.this.dnu;
                        } else {
                            blhVar.userName = FeedbackDetailActivity.this.getString(b.q.feedback_comment_system_user_name);
                        }
                    }
                    FeedbackDetailActivity.this.dnt.bC(list);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                if (!z) {
                    FeedbackDetailActivity.this.dnt.loadMoreFail();
                }
                FeedbackDetailActivity.this.dns.setRefreshing(false);
            }
        }, agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CharSequence bB(List<String> list) {
        StringBuilder sb = new StringBuilder();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < list.size(); i3++) {
            String str = list.get(i3);
            int length = sb.length();
            if (kr(str)) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append("图片");
                i++;
                sb2.append(i);
                String sb3 = sb2.toString();
                arrayList2.add(new int[]{length, length + sb3.length()});
                sb.append(sb3);
                arrayList.add(new a(str));
            } else if (kq(str)) {
                StringBuilder sb4 = new StringBuilder();
                sb4.append("视频");
                i2++;
                sb4.append(i2);
                String sb5 = sb4.toString();
                arrayList2.add(new int[]{length, length + sb5.length()});
                arrayList.add(new a(str));
                sb.append(sb5);
            }
            if (i3 != list.size()) {
                sb.append("\n");
            }
        }
        SpannableString spannableString = new SpannableString(sb.toString());
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            int[] iArr = (int[]) arrayList2.get(i4);
            spannableString.setSpan(arrayList.get(i4), iArr[0], iArr[1], 17);
        }
        return spannableString;
    }

    public static boolean kq(String str) {
        String hv = bgw.hv(str);
        if (hv == null) {
            return false;
        }
        String lowerCase = hv.toLowerCase();
        return lowerCase.equals("mp4") || lowerCase.equals("mkv");
    }

    public static boolean kr(String str) {
        String hv = bgw.hv(str);
        if (hv == null) {
            return false;
        }
        String lowerCase = hv.toLowerCase();
        return lowerCase.equals("webp") || lowerCase.equals("jpg") || lowerCase.equals("png") || lowerCase.equals("bmp");
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 111 && i2 == -1 && this.dnv) {
            this.dns.setRefreshing(true);
            azQ();
        }
    }

    private static class a extends ClickableSpan {
        String url;

        public a(String str) {
            this.url = str;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(@NonNull View view) {
            bgl.d(FeedbackDetailActivity.TAG, "onClick url=" + this.url);
            Context context = view.getContext();
            if (FeedbackDetailActivity.kr(this.url)) {
                Intent intent = new Intent(context, (Class<?>) PhotoBrowserActivity.class);
                intent.putExtra(PhotoBrowserActivity.dnk, this.url);
                context.startActivity(intent);
                return;
            }
            com.jungle.mediaplayer.b.s(view.getContext(), this.url);
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(@NonNull TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setColor(bja.auY().getSkinThemeColor());
            textPaint.setUnderlineText(true);
            textPaint.clearShadowLayer();
        }
    }
}
