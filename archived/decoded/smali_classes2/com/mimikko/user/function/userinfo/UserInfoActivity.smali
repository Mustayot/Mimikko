.class public Lcom/mimikko/user/function/userinfo/UserInfoActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "UserInfoActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/userinfo/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/userinfo/UserInfoActivity$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/userinfo/b;",
        ">;",
        "Lcom/mimikko/user/function/userinfo/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/info"
.end annotation


# static fields
.field public static final duf:Z = true

.field private static final dug:I = 0x153

.field private static final duh:I = 0xff


# instance fields
.field private dui:Landroid/widget/ImageView;

.field private duj:Landroid/widget/ImageView;

.field private duk:Landroid/widget/ImageView;

.field private dul:Landroid/widget/EditText;

.field private dum:Landroid/widget/EditText;

.field private dun:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private duo:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dup:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private duq:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dur:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dus:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dut:Landroid/support/v7/widget/RecyclerView;

.field private duu:Landroid/widget/TextView;

.field private duv:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private duw:Landroid/app/Dialog;

.field private dux:Landroid/app/Dialog;

.field private duy:Z

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duy:Z

    return-void
.end method

.method private synthetic a([ILandroid/content/DialogInterface;I)V
    .locals 2

    const/4 p3, 0x0

    .line 319
    aget v0, p1, p3

    if-ltz v0, :cond_1

    aget v0, p1, p3

    invoke-static {}, Lcom/mimikko/common/config/enums/Career;->values()[Lcom/mimikko/common/config/enums/Career;

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 323
    :cond_0
    invoke-static {}, Lcom/mimikko/common/config/enums/Career;->values()[Lcom/mimikko/common/config/enums/Career;

    move-result-object v0

    aget p1, p1, p3

    aget-object p1, v0, p1

    .line 324
    iget-object p3, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast p3, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/config/enums/Career;->getText(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/mimikko/user/function/userinfo/b;->li(Ljava/lang/String;)V

    .line 325
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    .line 320
    :cond_1
    :goto_0
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a([ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 p4, 0x0

    .line 296
    aget v0, p1, p4

    if-ltz v0, :cond_1

    aget v0, p1, p4

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    aget p1, p1, p4

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/userinfo/b;->lh(Ljava/lang/String;)V

    .line 301
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    .line 297
    :cond_1
    :goto_0
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a([Ljava/util/Date;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 351
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/userinfo/b;

    const/4 p3, 0x0

    aget-object p1, p1, p3

    invoke-virtual {p2, p1}, Lcom/mimikko/user/function/userinfo/b;->g(Ljava/util/Date;)V

    return-void
.end method

.method private static synthetic a([Ljava/util/Date;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V
    .locals 0

    const/4 p1, 0x0

    .line 347
    aput-object p2, p0, p1

    return-void
.end method

.method private aCp()V
    .locals 5

    .line 283
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/userinfo/b;->aCu()Ljava/lang/String;

    move-result-object v0

    .line 284
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 285
    sget v2, Ldef/bic$m;->gender_male:I

    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    sget v2, Ldef/bic$m;->gender_female:I

    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x1

    .line 288
    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v3, v2, v3

    .line 289
    new-instance v3, Ldef/bfz$a;

    invoke-direct {v3, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 290
    sget v4, Lcom/mimikko/user/b$q;->career_select:I

    invoke-virtual {v3, v4}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v3

    new-instance v4, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$4aN7o7qCBXmrDnjCWJcbZ0QJV-g;

    invoke-direct {v4, v2}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$4aN7o7qCBXmrDnjCWJcbZ0QJV-g;-><init>([I)V

    .line 291
    invoke-virtual {v3, v1, v0, v4}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v3, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v4, 0x0

    .line 294
    invoke-virtual {v0, v3, v4}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v3, Lcom/mimikko/user/b$q;->ok:I

    new-instance v4, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$KseWlMLR6C3RLscIcrYJuTC5Mdw;

    invoke-direct {v4, p0, v2, v1}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$KseWlMLR6C3RLscIcrYJuTC5Mdw;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[ILjava/util/List;)V

    .line 295
    invoke-virtual {v0, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 304
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aCq()V
    .locals 5

    .line 308
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/userinfo/b;->aCv()Ljava/lang/String;

    move-result-object v0

    .line 309
    invoke-static {}, Lcom/mimikko/common/config/enums/Career;->values()[Lcom/mimikko/common/config/enums/Career;

    move-result-object v1

    invoke-static {v1}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {v1, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v1

    invoke-virtual {v1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v1

    .line 310
    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x1

    .line 311
    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v3, v2, v3

    .line 312
    new-instance v3, Ldef/bfz$a;

    invoke-direct {v3, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 313
    sget v4, Lcom/mimikko/user/b$q;->career_select:I

    invoke-virtual {v3, v4}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v3

    new-instance v4, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$22YvvV4ooCWTrTR6AFqem6Oq-sU;

    invoke-direct {v4, v2}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$22YvvV4ooCWTrTR6AFqem6Oq-sU;-><init>([I)V

    .line 314
    invoke-virtual {v3, v1, v0, v4}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v3, 0x0

    .line 317
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->ok:I

    new-instance v3, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$9VND7TG0GjysUdD0vPXmSP-uDOE;

    invoke-direct {v3, p0, v2}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$9VND7TG0GjysUdD0vPXmSP-uDOE;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[I)V

    .line 318
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 327
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 328
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aCr()V
    .locals 8

    .line 332
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/userinfo/b;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v1, "yyyy-MM-dd"

    .line 333
    invoke-static {v0, v1}, Ldef/bgs;->ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    :goto_0
    const/4 v1, 0x1

    .line 335
    new-array v2, v1, [Ljava/util/Date;

    const/4 v3, 0x0

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    aput-object v4, v2, v3

    .line 336
    new-instance v3, Ldef/bfz$a;

    invoke-direct {v3, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 337
    sget v4, Lcom/mimikko/user/b$l;->dialog_datepicker:I

    const/4 v5, 0x0

    invoke-static {p0, v4, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;

    .line 338
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x41800000    # 16.0f

    mul-float v6, v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    float-to-int v6, v6

    .line 339
    invoke-virtual {v4, v6}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextSize(I)V

    .line 340
    invoke-virtual {v4, v1}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setCurved(Z)V

    const/16 v6, 0x76c

    .line 341
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v4, v6, v7}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setYearFrame(II)V

    .line 342
    sget v6, Lcom/mimikko/user/b$f;->colorDisable:I

    invoke-static {p0, v6}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setItemTextColor(I)V

    .line 343
    sget v6, Lcom/mimikko/user/b$f;->colorPrimary:I

    invoke-static {p0, v6}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedItemTextColor(I)V

    .line 344
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedYear(I)V

    const/4 v6, 0x2

    .line 345
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    add-int/2addr v6, v1

    invoke-virtual {v4, v6}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedMonth(I)V

    const/4 v1, 0x5

    .line 346
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v4, v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setSelectedDay(I)V

    .line 347
    new-instance v0, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$0V6kdcf8__MBghWyva-tnz4I708;

    invoke-direct {v0, v2}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$0V6kdcf8__MBghWyva-tnz4I708;-><init>([Ljava/util/Date;)V

    invoke-virtual {v4, v0}, Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;->setOnDateSelectedListener(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$a;)V

    .line 348
    sget v0, Ldef/bic$m;->dialog_select_date:I

    invoke-virtual {v3, v0}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    .line 349
    invoke-virtual {v0, v4}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    .line 350
    invoke-virtual {v0, v1, v5}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->ok:I

    new-instance v3, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$eK1gL3JMEWugViFF6F8v9_Lqy9M;

    invoke-direct {v3, p0, v2}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$eK1gL3JMEWugViFF6F8v9_Lqy9M;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[Ljava/util/Date;)V

    .line 351
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 352
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aCs()V
    .locals 8

    .line 358
    iget-boolean v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duy:Z

    if-nez v0, :cond_0

    .line 359
    sget v0, Lcom/mimikko/user/b$q;->msg_net_error:I

    invoke-static {p0, v0}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 364
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 365
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 366
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 367
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 368
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dum:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 369
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 370
    sget v0, Lcom/mimikko/user/b$q;->msg_launcher_name_not_empty:I

    invoke-static {p0, v0}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void

    .line 374
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    move-object v1, v0

    check-cast v1, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual/range {v1 .. v7}, Lcom/mimikko/user/function/userinfo/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCs()V

    return-void
.end method

.method private synthetic aN(Landroid/view/View;)V
    .locals 1

    .line 139
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x153

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCr()V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 0

    .line 134
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCq()V

    return-void
.end method

.method private synthetic aQ(Landroid/view/View;)V
    .locals 0

    .line 132
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCp()V

    return-void
.end method

.method private synthetic aR(Landroid/view/View;)V
    .locals 1

    .line 130
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/title"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aS(Landroid/view/View;)V
    .locals 1

    .line 123
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 124
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-static {p1}, Ldef/bgx;->bY(Landroid/view/View;)V

    .line 125
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method private synthetic acb()V
    .locals 0

    .line 92
    invoke-static {p0}, Ldef/blr;->ar(Landroid/app/Activity;)V

    return-void
.end method

.method private static synthetic b([ILandroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    .line 315
    aput p2, p0, p1

    return-void
.end method

.method private synthetic c(Lcom/mimikko/common/config/enums/Career;)Ljava/lang/String;
    .locals 1

    .line 309
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/config/enums/Career;->getText(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic c([ILandroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    .line 292
    aput p2, p0, p1

    return-void
.end method

.method private synthetic cJ(Landroid/view/View;)V
    .locals 1

    .line 145
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/servant/choose"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic cK(Landroid/view/View;)V
    .locals 0

    const-string p1, ""

    .line 142
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->fC(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic d(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 108
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duk:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    return p2
.end method

.method private e(Landroid/app/Dialog;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 379
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private synthetic f(Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 114
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duk:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 115
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duk:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private synthetic g(Ljava/util/Map$Entry;)V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/userinfo/b;->h(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$0V6kdcf8__MBghWyva-tnz4I708([Ljava/util/Date;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a([Ljava/util/Date;Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker;Ljava/util/Date;)V

    return-void
.end method

.method public static synthetic lambda$22YvvV4ooCWTrTR6AFqem6Oq-sU([ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->b([ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$2yriVyS1cNQouFfIHe5ftffBbIQ(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->g(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$4aN7o7qCBXmrDnjCWJcbZ0QJV-g([ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->c([ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$80OGQaYfu73_IY43KQIumbFh8lU(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->u(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$9NuXyOR8_iL4OVrYiJzjr5fzaC8(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->acb()V

    return-void
.end method

.method public static synthetic lambda$9VND7TG0GjysUdD0vPXmSP-uDOE(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a([ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$CuwkSZmSyDcVCBjZwcvEFI1f99g(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$FfRSLDExE9RxPbMc6G_Q7tRfdBE(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->f(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic lambda$FmlcEqCpmePcgtHKJZUNFpPhSqk(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aR(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$I0_1ZT3eQ-FJb4Ki5rvbonM0lIE(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aO(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$KseWlMLR6C3RLscIcrYJuTC5Mdw(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a([ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$RYMkmh4ohsDcdTYav-AIHFXroIY(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Wz2rx_YnPfQnoJAZop4_fkEAvPs(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Lcom/mimikko/common/config/enums/Career;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->c(Lcom/mimikko/common/config/enums/Career;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$YjYRMnO5TckP29cuUeHZwrEYuo8(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aN(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$_F283DGpuap4fz2FR2hDHn3wvUk(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->d(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$_S62pwL4ugiVEbSM9NbvZEALDDo(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$eK1gL3JMEWugViFF6F8v9_Lqy9M(Lcom/mimikko/user/function/userinfo/UserInfoActivity;[Ljava/util/Date;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a([Ljava/util/Date;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$h25NzeNE_ubT_N0K9V7ZnYa5wI4(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aQ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$ixTPqK1LZpsdAACJ4Egw2H6zLCE(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aS(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$lUMFfTaM_Q4_kLHWR0deX9eM1Us(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cJ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$nffKh9_2aQ4C81gaJbv46AGnpRc(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->t(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private synthetic t(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 266
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duw:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 267
    invoke-direct {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCs()V

    return-void
.end method

.method private synthetic u(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 262
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 263
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected aCn()Lcom/mimikko/user/function/userinfo/b;
    .locals 1

    .line 151
    new-instance v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/userinfo/b;-><init>()V

    return-object v0
.end method

.method public aCo()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    return-void
.end method

.method public abY()V
    .locals 2

    .line 69
    sget v0, Lcom/mimikko/user/b$i;->iv_luancher_pic:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dui:Landroid/widget/ImageView;

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->iv_user_tile:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duj:Landroid/widget/ImageView;

    .line 71
    sget v0, Lcom/mimikko/user/b$i;->iv_del:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duk:Landroid/widget/ImageView;

    .line 72
    sget v0, Lcom/mimikko/user/b$i;->servant_select:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duv:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 74
    sget v0, Lcom/mimikko/user/b$i;->item_register_date:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dun:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 75
    sget v0, Lcom/mimikko/user/b$i;->item_user_gender:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 76
    sget v0, Lcom/mimikko/user/b$i;->item_user_location:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 77
    sget v0, Lcom/mimikko/user/b$i;->item_user_career:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 78
    sget v0, Lcom/mimikko/user/b$i;->item_user_birthday:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 79
    sget v0, Lcom/mimikko/user/b$i;->item_user_introduce:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dus:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 81
    sget v0, Lcom/mimikko/user/b$i;->et_launcher_name:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    .line 82
    sget v0, Lcom/mimikko/user/b$i;->et_introduction:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dum:Landroid/widget/EditText;

    .line 83
    sget v0, Lcom/mimikko/user/b$i;->rlv_user_titles:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dut:Landroid/support/v7/widget/RecyclerView;

    .line 84
    sget v0, Lcom/mimikko/user/b$i;->tv_number:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duu:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 86
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->eP(Z)V

    .line 87
    sget v0, Lcom/mimikko/user/b$q;->text_save:I

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$_S62pwL4ugiVEbSM9NbvZEALDDo;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$_S62pwL4ugiVEbSM9NbvZEALDDo;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duv:Lcom/mimikko/common/ui/settinglist/ListItem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setVisibility(I)V

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$9NuXyOR8_iL4OVrYiJzjr5fzaC8;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$9NuXyOR8_iL4OVrYiJzjr5fzaC8;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duv:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 99
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/userinfo/b;->aCt()V

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duu:Landroid/widget/TextView;

    const-string v1, "255"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public acf()V
    .locals 3

    .line 107
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$_F283DGpuap4fz2FR2hDHn3wvUk;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$_F283DGpuap4fz2FR2hDHn3wvUk;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$FfRSLDExE9RxPbMc6G_Q7tRfdBE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$FfRSLDExE9RxPbMc6G_Q7tRfdBE;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 120
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dum:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/userinfo/UserInfoActivity$a;

    iget-object v2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duu:Landroid/widget/TextView;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/userinfo/UserInfoActivity$a;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 122
    sget v0, Lcom/mimikko/user/b$i;->rt_launcher_name:I

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$ixTPqK1LZpsdAACJ4Egw2H6zLCE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$ixTPqK1LZpsdAACJ4Egw2H6zLCE;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 129
    sget v0, Lcom/mimikko/user/b$i;->layout_user_title:I

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$FmlcEqCpmePcgtHKJZUNFpPhSqk;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$FmlcEqCpmePcgtHKJZUNFpPhSqk;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$h25NzeNE_ubT_N0K9V7ZnYa5wI4;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$h25NzeNE_ubT_N0K9V7ZnYa5wI4;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$CuwkSZmSyDcVCBjZwcvEFI1f99g;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$CuwkSZmSyDcVCBjZwcvEFI1f99g;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$I0_1ZT3eQ-FJb4Ki5rvbonM0lIE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$I0_1ZT3eQ-FJb4Ki5rvbonM0lIE;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$YjYRMnO5TckP29cuUeHZwrEYuo8;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$YjYRMnO5TckP29cuUeHZwrEYuo8;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 142
    sget v0, Lcom/mimikko/user/b$i;->iv_del:I

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$RYMkmh4ohsDcdTYav-AIHFXroIY;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$RYMkmh4ohsDcdTYav-AIHFXroIY;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 144
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duv:Lcom/mimikko/common/ui/settinglist/ListItem;

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$lUMFfTaM_Q4_kLHWR0deX9eM1Us;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$lUMFfTaM_Q4_kLHWR0deX9eM1Us;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public ach()V
    .locals 1

    .line 231
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->aCn()Lcom/mimikko/user/function/userinfo/b;

    move-result-object v0

    return-object v0
.end method

.method public bG(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    .line 190
    invoke-static {p0}, Lcom/mimikko/common/utils/AutoAdapter$a;->cp(Landroid/content/Context;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object v0

    .line 192
    invoke-virtual {v0, p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->ag(Ljava/util/List;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$l;->item_user_title_icon:I

    .line 193
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->jq(I)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$i;->image:I

    new-instance v1, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$2yriVyS1cNQouFfIHe5ftffBbIQ;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$2yriVyS1cNQouFfIHe5ftffBbIQ;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    .line 194
    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/AutoAdapter$a;->b(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dut:Landroid/support/v7/widget/RecyclerView;

    .line 195
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(Landroid/support/v7/widget/RecyclerView;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    .line 196
    invoke-virtual {p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->XQ()Lcom/mimikko/common/utils/AutoAdapter;

    return-void
.end method

.method public fB(Z)V
    .locals 0

    .line 226
    iput-boolean p1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duy:Z

    return-void
.end method

.method public fC(Ljava/lang/String;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 156
    sget v0, Lcom/mimikko/user/b$l;->activity_user_info:I

    return v0
.end method

.method public ld(Ljava/lang/String;)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dun:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public le(Ljava/lang/String;)V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public lf(Ljava/lang/String;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public lg(Ljava/lang/String;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dum:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 161
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dui:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 162
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duj:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 163
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duv:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 164
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dun:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 165
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 166
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 167
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 168
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    .line 169
    iget-object p2, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dus:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIconViewColor(I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const/16 p2, 0x153

    if-ne p1, p2, :cond_0

    const-string p1, "picked_city"

    .line 387
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 388
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->setLocation(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 8

    .line 244
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dul:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 245
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duo:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 246
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 247
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duq:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 248
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 249
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dum:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 250
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYO:Ldef/bih;

    move-object v1, v0

    check-cast v1, Lcom/mimikko/user/function/userinfo/b;

    invoke-virtual/range {v1 .. v7}, Lcom/mimikko/user/function/userinfo/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 251
    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->cYK:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " launcherName user info is modify "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    .line 253
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onBackPressed()V

    return-void

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duw:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 258
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 259
    sget v1, Lcom/mimikko/user/b$q;->msg_title_hint:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_back_hint_content:I

    .line 260
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->dialog_btn_no:I

    new-instance v2, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$80OGQaYfu73_IY43KQIumbFh8lU;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$80OGQaYfu73_IY43KQIumbFh8lU;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    .line 261
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->dialog_btn_yes:I

    new-instance v2, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$nffKh9_2aQ4C81gaJbv46AGnpRc;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/userinfo/-$$Lambda$UserInfoActivity$nffKh9_2aQ4C81gaJbv46AGnpRc;-><init>(Lcom/mimikko/user/function/userinfo/UserInfoActivity;)V

    .line 265
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duw:Landroid/app/Dialog;

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duw:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(Landroid/app/Dialog;)V

    .line 277
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->duw:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(Landroid/app/Dialog;)V

    .line 278
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dux:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->e(Landroid/app/Dialog;)V

    .line 279
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 394
    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 174
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onResume()V

    return-void
.end method

.method public setBirthDay(Ljava/lang/String;)V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dur:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/UserInfoActivity;->dup:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method
