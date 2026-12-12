.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ReSignActivity.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;,
        Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/checkin/reSign"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ReSignActivity"

.field public static final bWK:I = 0x79

.field public static final bWL:I = 0x1e


# instance fields
.field private bWM:Landroid/widget/TextView;

.field private bWN:Landroid/widget/TextView;

.field private bWO:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

.field private bWP:I

.field bWQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;",
            ">;"
        }
    .end annotation
.end field

.field private bWh:Ldef/awc;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, -0x1

    .line 74
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I
    .locals 2

    .line 64
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    return v0
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)I
    .locals 0

    .line 346
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private synthetic a(Landroid/content/res/Resources;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 2

    .line 131
    new-instance p2, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    sget v0, Ldef/auu$f;->colorPink:I

    .line 132
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    :goto_0
    sget v1, Ldef/auu$g;->resign_card_count_text_size:I

    .line 133
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-direct {p2, p0, v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;II)V

    return-object p2
.end method

.method private a(JJLjava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;",
            ">;)V"
        }
    .end annotation

    .line 310
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 311
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p1, -0x1

    const/4 p2, 0x6

    .line 312
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->add(II)V

    .line 313
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v1

    .line 314
    invoke-virtual {v1, p3, p4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 316
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    .line 317
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_0

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;

    .line 318
    invoke-virtual {p5}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->getSignTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/awb;->cc(J)I

    move-result v2

    invoke-virtual {p3, v2, p5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 320
    :cond_0
    invoke-static {v0, v1}, Ldef/bgs;->e(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    const/4 p5, 0x1

    add-int/2addr p4, p5

    .line 322
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 323
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p4, :cond_2

    .line 325
    invoke-static {v0}, Ldef/awb;->a(Ljava/util/Calendar;)I

    move-result v3

    .line 328
    invoke-virtual {p3, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;

    if-eqz v4, :cond_1

    .line 329
    new-instance v5, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->getSignTime()J

    move-result-wide v6

    invoke-direct {v5, v6, v7, v3, p5}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;-><init>(JII)V

    goto :goto_2

    .line 331
    :cond_1
    new-instance v5, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    const/4 v4, 0x3

    invoke-direct {v5, v6, v7, v3, v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;-><init>(JII)V

    .line 333
    :goto_2
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->add(II)V

    .line 334
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 336
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 337
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 338
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acs()V

    return-void
.end method

.method private synthetic a(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 152
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->jX(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;JJLjava/util/List;)V
    .locals 0

    .line 64
    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(JJLjava/util/List;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 188
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acp()V

    return-void
.end method

.method private abZ()V
    .locals 5

    .line 157
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 160
    :cond_0
    sget v0, Ldef/auu$i;->header_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 161
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 162
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 163
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 164
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    .line 163
    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 165
    sget v0, Ldef/auu$i;->main_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 167
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 168
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private synthetic acc()V
    .locals 0

    .line 112
    invoke-static {p0}, Ldef/awd;->r(Landroid/app/Activity;)V

    return-void
.end method

.method private acg()V
    .locals 3

    .line 121
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const v1, 0x8000

    .line 122
    invoke-virtual {v0, v1}, Ldef/att;->jm(I)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Vip"

    .line 123
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 124
    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private aco()V
    .locals 2

    .line 138
    sget v0, Ldef/auu$m;->re_signin_rule:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 139
    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$KhO97TQ59YHJrpQ8bzSDdqFYLnY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$KhO97TQ59YHJrpQ8bzSDdqFYLnY;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    invoke-static {v0, v1}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWN:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWN:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    return-void
.end method

.method private acp()V
    .locals 4

    .line 145
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    .line 146
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Ldef/auu$m;->re_signin_rule_more_title:I

    .line 147
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Ldef/auu$m;->re_signin_rule_more:I

    .line 148
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 149
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/auu$f;->colorPink:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 148
    invoke-static {v1, v2}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x800003

    .line 150
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Ldef/auu$m;->know:I

    const/4 v2, 0x0

    .line 151
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$Xvt6CLJl6y68YzpP8njhwDkmu3A;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$Xvt6CLJl6y68YzpP8njhwDkmu3A;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    .line 152
    invoke-virtual {v0, v1}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private acq()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acT()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private acr()V
    .locals 4

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWh:Ldef/awc;

    const-wide/16 v1, 0x0

    const/16 v3, 0x1e

    invoke-interface {v0, v1, v2, v3}, Ldef/awc;->k(JI)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    .line 304
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 290
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acs()V
    .locals 5

    .line 342
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    if-ltz v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 346
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    sget-object v2, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$Qo3ZPhzmoeLv4g2fPCMrOI8ozYM;->INSTANCE:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$Qo3ZPhzmoeLv4g2fPCMrOI8ozYM;

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 347
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    .line 348
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getStatus()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 350
    iget v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    if-gt v0, v3, :cond_2

    const/4 v3, 0x2

    goto :goto_1

    :cond_2
    const/4 v3, 0x3

    :goto_1
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->setStatus(I)V

    goto :goto_0

    .line 355
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWO:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWQ:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setUpReSignData(Ljava/util/List;)V

    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWP:I

    return p1
.end method

.method private b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V
    .locals 4

    .line 194
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss+0800"

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "UTC"

    .line 196
    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 197
    invoke-static {}, Ldef/awb;->getCalendar()Ljava/util/Calendar;

    move-result-object v1

    .line 198
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p1, 0xb

    const/16 v2, 0x17

    .line 199
    invoke-virtual {v1, p1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0x3b

    const/16 v2, 0xc

    .line 200
    invoke-virtual {v1, v2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 201
    invoke-virtual {v1, v2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xe

    const/4 v2, 0x0

    .line 202
    invoke-virtual {v1, p1, v2}, Ljava/util/Calendar;->set(II)V

    .line 203
    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "ReSignActivity"

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doReSign: date="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->act()V

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWh:Ldef/awc;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 207
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 206
    invoke-interface {v0, p1, v1}, Ldef/awc;->e(Ljava/util/List;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    .line 232
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->agL()Ldef/bnu;

    move-result-object v1

    .line 206
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acr()V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acg()V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acs()V

    return-void
.end method

.method private jX(I)V
    .locals 4

    .line 128
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 129
    sget v1, Ldef/auu$m;->re_signin_card_count_text:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 130
    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$bKOKcDe9zmN_kfk6kCnoLUpTkQI;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$bKOKcDe9zmN_kfk6kCnoLUpTkQI;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Landroid/content/res/Resources;)V

    invoke-static {p1, v1}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWM:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic k(Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 1

    .line 139
    new-instance p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;)V

    return-object p1
.end method

.method public static synthetic lambda$AuCnefTi1CCE2DgM3xBwg4zEw1g(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$KhO97TQ59YHJrpQ8bzSDdqFYLnY(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->k(Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$Qo3ZPhzmoeLv4g2fPCMrOI8ozYM(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Xvt6CLJl6y68YzpP8njhwDkmu3A(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$bKOKcDe9zmN_kfk6kCnoLUpTkQI(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Landroid/content/res/Resources;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Landroid/content/res/Resources;Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ozwdE0dEPTAOJ2Ceb_QLP_jH4gI(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$yA9IpAf_1vwq7GqWwHUF0yG6jbs(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acc()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V
    .locals 5

    const-string v0, "ReSignActivity"

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onItemClick: bean="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM\u6708dd\u65e5"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 181
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 182
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getTimeStamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 183
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    .line 184
    new-instance v1, Ldef/bfz$a;

    invoke-direct {v1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v2, Ldef/auu$h;->ic_image_tip_alert:I

    .line 185
    invoke-virtual {v1, v2}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v1

    sget v2, Ldef/auu$m;->msg_confirm_resign:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 186
    invoke-virtual {p0, v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$ozwdE0dEPTAOJ2Ceb_QLP_jH4gI;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$ozwdE0dEPTAOJ2Ceb_QLP_jH4gI;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V

    const p1, 0x104000a

    .line 187
    invoke-virtual {v0, p1, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 189
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 190
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 85
    sget v0, Ldef/auu$l;->common_new_toolbar:I

    return v0
.end method

.method public acf()V
    .locals 2

    .line 117
    sget v0, Ldef/auu$h;->ic_resign_rule:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$AuCnefTi1CCE2DgM3xBwg4zEw1g;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$AuCnefTi1CCE2DgM3xBwg4zEw1g;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->c(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public act()V
    .locals 1

    .line 367
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    .line 368
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public dismissDialog()V
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 361
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 362
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 80
    sget v0, Ldef/auu$l;->activity_re_sign:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 1

    .line 95
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 96
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->eP(Z)V

    .line 97
    sget p1, Ldef/auu$i;->re_sign_card_count:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWM:Landroid/widget/TextView;

    .line 98
    sget p1, Ldef/auu$i;->resign_rule:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWN:Landroid/widget/TextView;

    .line 100
    sget p1, Ldef/auu$i;->resign_calendar_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWO:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWO:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->setOnItemClickListener(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$a;)V

    const/4 p1, 0x0

    .line 102
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->jX(I)V

    .line 103
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->abZ()V

    .line 105
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/awc;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/awc;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->bWh:Ldef/awc;

    .line 106
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acr()V

    .line 107
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acq()V

    .line 109
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->aco()V

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$yA9IpAf_1vwq7GqWwHUF0yG6jbs;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/-$$Lambda$ReSignActivity$yA9IpAf_1vwq7GqWwHUF0yG6jbs;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 173
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 174
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    return-void
.end method
