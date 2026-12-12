package com.mimikko.mimikkoui.servant_board_feature.widgets;

import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.os.Bundle;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.ImageViewCompat;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.servant_service.IServantService;
import com.mimikko.mimikkoui.servant_service.ServantRecord;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.atc;
import def.bej;
import def.bel;
import def.bfi;
import def.bhk;
import def.bhr;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import kotlin.collections.t;
import kotlin.s;

/* compiled from: ServantHistoryDialog.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u0000 &2\u00020\u0001:\u0002&'B\u000f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0004J\u0018\u0010\u0019\u001a\u00020\b2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0018\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0018\u0010\u001d\u001a\u00020\b2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0010\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\bH\u0002J\b\u0010\u001f\u001a\u00020 H\u0016J\u0012\u0010!\u001a\u00020 2\b\u0010\"\u001a\u0004\u0018\u00010#H\u0014J\b\u0010$\u001a\u00020 H\u0014J\b\u0010%\u001a\u00020 H\u0003R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018¨\u0006("}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog;", "Landroid/app/Dialog;", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "(Landroid/content/Context;)V", "mAdapter", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog$RecordHistoryAdapter;", "mContentTextColor", "", "getMContentTextColor", "()I", "setMContentTextColor", "(I)V", "mIsDay", "", "getMIsDay", "()Z", "setMIsDay", "(Z)V", "mServantId", "", "getMServantId", "()Ljava/lang/String;", "setMServantId", "(Ljava/lang/String;)V", "getColorByDayOrNight", "isDay", "getDayOrNightContent", "Landroid/view/View;", "getTitleByDayOrNight", "hour", "onBackPressed", "", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onStart", "requestData", "Companion", "RecordHistoryAdapter", "servant_board_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class c extends Dialog {

    @cka
    public static final String TAG = "ServantHistoryDialog";
    public static final a cLt = new a(null);
    private boolean cLp;
    private int cLq;

    @cka
    public String cLr;
    private b cLs;

    private final boolean nr(int i) {
        return 6 <= i && 22 >= i;
    }

    public c(@ckb Context context) {
        super(context, bej.n.ServentHistoryDialogStyle);
        this.cLp = true;
        setCancelable(false);
    }

    @cka
    public static final /* synthetic */ b a(c cVar) {
        b bVar = cVar.cLs;
        if (bVar == null) {
            bzs.nd("mAdapter");
        }
        return bVar;
    }

    public final boolean asv() {
        return this.cLp;
    }

    public final void ey(boolean z) {
        this.cLp = z;
    }

    public final int asw() {
        return this.cLq;
    }

    public final void ns(int i) {
        this.cLq = i;
    }

    @cka
    public final String asx() {
        String str = this.cLr;
        if (str == null) {
            bzs.nd("mServantId");
        }
        return str;
    }

    public final void hL(@cka String str) {
        bzs.j(str, "<set-?>");
        this.cLr = str;
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog$Companion;", "", "()V", "TAG", "", "servant_board_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    @Override // android.app.Dialog
    protected void onCreate(@ckb Bundle bundle) {
        super.onCreate(bundle);
        this.cLp = nr(Calendar.getInstance().get(11));
        Context context = getContext();
        bzs.f(context, com.umeng.analytics.pro.b.M);
        setContentView(l(context, this.cLp));
        String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(getContext());
        bzs.f(fy, "ServantHelper.getServantId(context)");
        this.cLr = fy;
        findViewById(bej.i.dialog_cancel_icon).setOnClickListener(new ViewOnClickListenerC0074c());
        Context context2 = getContext();
        bzs.f(context2, com.umeng.analytics.pro.b.M);
        this.cLq = m(context2, this.cLp);
        RecyclerView recyclerView = (RecyclerView) findViewById(bej.i.recycler_view);
        this.cLs = new b();
        b bVar = this.cLs;
        if (bVar == null) {
            bzs.nd("mAdapter");
        }
        bVar.setTextColor(this.cLq);
        bzs.f(recyclerView, "recyclerView");
        b bVar2 = this.cLs;
        if (bVar2 == null) {
            bzs.nd("mAdapter");
        }
        recyclerView.setAdapter(bVar2);
        asy();
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3)
    /* renamed from: com.mimikko.mimikkoui.servant_board_feature.widgets.c$c, reason: collision with other inner class name */
    static final class ViewOnClickListenerC0074c implements View.OnClickListener {
        ViewOnClickListenerC0074c() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            c.this.dismiss();
        }
    }

    @SuppressLint({"CheckResult"})
    private final void asy() {
        bhr.ix("ServantHistoryDialog#requestData");
        Observable.just("").map(new d()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new e(), f.cLw);
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a&\u0012\f\u0012\n \u0003*\u0004\u0018\u00010\u00020\u0002 \u0003*\u0012\u0012\f\u0012\n \u0003*\u0004\u0018\u00010\u00020\u0002\u0018\u00010\u00010\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\n¢\u0006\u0002\b\u0006"}, aMD = {"<anonymous>", "", "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;", "kotlin.jvm.PlatformType", "it", "", "apply"}, k = 3)
    static final class d<T, R> implements Function<T, R> {
        d() {
        }

        @Override // io.reactivex.functions.Function
        /* renamed from: hM, reason: merged with bridge method [inline-methods] */
        public final List<ServantRecord> apply(@cka String str) {
            bzs.j(str, "it");
            Calendar calendar = Calendar.getInstance();
            bzs.f(calendar, bfi.cRm);
            calendar.setTime(new Date());
            calendar.set(10, 0);
            calendar.set(12, 0);
            calendar.set(13, 0);
            bel ft = bel.ft(c.this.getContext());
            bzs.f(ft, "ServantTeaseReceiverManager.getInstance(context)");
            IServantService asp = ft.asp();
            if (asp != null) {
                return asp.getServantRecords(c.this.getContext(), c.this.asx());
            }
            return t.emptyList();
        }
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012*\u0010\u0002\u001a&\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004 \u0005*\u0012\u0012\f\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0006"}, aMD = {"<anonymous>", "", "list", "", "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;", "kotlin.jvm.PlatformType", "accept"}, k = 3)
    static final class e<T> implements Consumer<List<? extends ServantRecord>> {
        e() {
        }

        @Override // io.reactivex.functions.Consumer
        /* renamed from: bg, reason: merged with bridge method [inline-methods] */
        public final void accept(List<? extends ServantRecord> list) {
            c.a(c.this).addAll(list);
            bhr.end("ServantHistoryDialog#requestData");
        }
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", atc.a, "", "kotlin.jvm.PlatformType", "accept"}, k = 3)
    static final class f<T> implements Consumer<Throwable> {
        public static final f cLw = new f();

        f() {
        }

        @Override // io.reactivex.functions.Consumer
        public final void accept(Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.app.Dialog
    public void onBackPressed() {
        super.onBackPressed();
        dismiss();
    }

    @Override // android.app.Dialog
    protected void onStart() {
        super.onStart();
        Window window = getWindow();
        bzs.f(window, "window");
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.width = (bhk.gl(getContext()) * 7) / 8;
        attributes.height = (bhk.gm(getContext()) * 7) / 8;
        Window window2 = getWindow();
        bzs.f(window2, "window");
        window2.setAttributes(attributes);
    }

    private final View l(Context context, boolean z) {
        int i;
        int i2;
        View inflate = LayoutInflater.from(context).inflate(bej.l.servant_history_dialog_content, (ViewGroup) null, false);
        TextView textView = (TextView) inflate.findViewById(bej.i.dialog_title);
        int color = ContextCompat.getColor(context, z ? bej.f.servant_board_theme_color : bej.f.servant_board_theme_color_night);
        textView.setTextColor(color);
        ImageViewCompat.setImageTintList((ImageView) inflate.findViewById(bej.i.dialog_cancel_icon), ColorStateList.valueOf(color));
        if (z) {
            i = bej.h.bg_servant_board_upper_day;
        } else {
            i = bej.h.bg_servant_board_upper_night;
        }
        inflate.findViewById(bej.i.title_container).setBackgroundResource(i);
        if (z) {
            i2 = bej.h.bg_servant_board_day;
        } else {
            i2 = bej.h.bg_servant_board_night;
        }
        inflate.findViewById(bej.i.dialog_container).setBackgroundResource(i2);
        bzs.f(inflate, "content");
        return inflate;
    }

    private final int m(Context context, boolean z) {
        int i;
        if (z) {
            i = bej.f.day_servant_board_content_text_color;
        } else {
            i = bej.f.night_servant_board_content_text_color;
        }
        return ContextCompat.getColor(context, i);
    }

    private final int n(Context context, boolean z) {
        int i;
        if (z) {
            i = bej.f.day_servant_name_color;
        } else {
            i = bej.f.night_servant_name_color;
        }
        return ContextCompat.getColor(context, i);
    }

    /* compiled from: ServantHistoryDialog.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0002H\u0014R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\r¨\u0006\u0013"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog$RecordHistoryAdapter;", "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;", "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;", "()V", "simpleFormat", "Ljava/text/SimpleDateFormat;", "getSimpleFormat", "()Ljava/text/SimpleDateFormat;", "textColor", "", "getTextColor", "()I", "setTextColor", "(I)V", "convert", "", "helper", "Lcom/chad/library/adapter/base/BaseViewHolder;", bfi.cRl, "servant_board_feature_release"}, k = 1)
    private static final class b extends BaseRecyclerAdapter<ServantRecord> {

        @cka
        private final SimpleDateFormat cLu;
        private int textColor;

        public b() {
            super(bej.l.item_servant_history);
            this.cLu = new SimpleDateFormat("HH:mm");
        }

        public final int getTextColor() {
            return this.textColor;
        }

        public final void setTextColor(int i) {
            this.textColor = i;
        }

        @cka
        public final SimpleDateFormat asz() {
            return this.cLu;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.chad.library.adapter.base.BaseQuickAdapter
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void convert(@cka BaseViewHolder baseViewHolder, @cka ServantRecord servantRecord) {
            bzs.j(baseViewHolder, "helper");
            bzs.j(servantRecord, bfi.cRl);
            baseViewHolder.setText(bej.i.servant_name, com.mimikko.mimikkoui.servant_library.utils.b.P(this.mContext, servantRecord.servantId)).setText(bej.i.record_time, this.cLu.format(new Date(servantRecord.recordTime))).setText(bej.i.servant_dialog_content, servantRecord.servantWord).setTextColor(bej.i.servant_name, this.textColor).setTextColor(bej.i.record_time, this.textColor).setTextColor(bej.i.servant_dialog_content, this.textColor);
        }
    }
}
