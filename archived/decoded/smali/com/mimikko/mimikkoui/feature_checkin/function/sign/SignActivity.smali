.class public Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "SignActivity.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;",
        ">;",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/checkin/sign"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SignActivity"

.field private static final bXs:Ljava/lang/String; = "https://static.mimikko.cn/billboards/billboards.html"

.field private static final bXt:I = 0x1bd3

.field private static final bXu:I = 0x1bd4

.field private static final bXv:Z = true


# instance fields
.field private bWC:I

.field private bWz:Landroid/support/design/widget/AppBarLayout;

.field private bXA:Landroid/widget/TextView;

.field private bXB:Landroid/widget/TextView;

.field private bXC:Landroid/widget/TextView;

.field private bXD:Landroid/widget/TextView;

.field private bXE:Landroid/widget/TextView;

.field private bXF:Landroid/widget/TextView;

.field private bXG:Landroid/view/View;

.field private bXH:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private bXI:Landroid/app/Dialog;

.field private bXJ:Z

.field private bXw:Ljava/text/SimpleDateFormat;

.field private bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private bXy:Landroid/support/v7/widget/Toolbar;

.field private bXz:Landroid/widget/TextView;

.field private mDialog:Landroid/app/Dialog;

.field private mScrollView:Landroid/support/v4/widget/NestedScrollView;

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    .line 72
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXw:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private a(Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)V
    .locals 9

    .line 511
    const-class v0, Lcom/mimikko/mimikkoui/share_service/IShareService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/mimikko/mimikkoui/share_service/IShareService;

    if-nez v1, :cond_0

    const-string p1, "generateShareImage"

    const-string p2, "can\'t find the mService"

    .line 513
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 516
    :cond_0
    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 517
    new-instance v8, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$AD1Ju_FkBBYUefvs7xIGU5hf9CM;

    invoke-direct {v8, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$AD1Ju_FkBBYUefvs7xIGU5hf9CM;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    move-object v2, p0

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-interface/range {v1 .. v8}, Lcom/mimikko/mimikkoui/share_service/IShareService;->generateShareImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[ILcom/mimikko/mimikkoui/share_service/IResultCallback;)V

    return-void
.end method

.method private synthetic a(Landroid/support/design/widget/AppBarLayout;I)V
    .locals 3

    .line 192
    iput p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWC:I

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0}, Landroid/support/v7/widget/Toolbar;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/Toolbar;->setPivotX(F)V

    .line 194
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    neg-int p2, p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/Toolbar;->setTranslationY(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p2, p2, p1

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0}, Landroid/support/v7/widget/Toolbar;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    sub-float v1, p1, p2

    const/4 v2, 0x0

    invoke-static {v1, v2, p1}, Ldef/bha;->b(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setAlpha(F)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    const v1, 0x3dcccccd    # 0.1f

    mul-float p2, p2, v1

    sub-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setScaleX(F)V

    .line 198
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p2, p1}, Landroid/support/v7/widget/Toolbar;->setScaleY(F)V

    return-void
.end method

.method private synthetic a(Landroid/view/View;Landroid/graphics/Rect;ILjava/lang/String;[ILjava/lang/Boolean;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 505
    invoke-virtual {p1}, Landroid/view/View;->buildDrawingCache()V

    .line 506
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getDate()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)V

    return-void
.end method

.method private a(Landroid/view/View;Ljava/lang/String;[ILandroid/graphics/Rect;I)V
    .locals 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, ""

    .line 501
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/tbruyelle/rxpermissions2/b;

    invoke-direct {v1, p0}, Lcom/tbruyelle/rxpermissions2/b;-><init>(Landroid/app/Activity;)V

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 502
    invoke-virtual {v1, v2}, Lcom/tbruyelle/rxpermissions2/b;->o([Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$Zv_ViqlE2H1_qCHxk2v5FAzU3Ds;->INSTANCE:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$Zv_ViqlE2H1_qCHxk2v5FAzU3Ds;

    .line 503
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v8, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$mnAotehDTHJWTL1IM0xie9LW8Nc;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move v5, p5

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$mnAotehDTHJWTL1IM0xie9LW8Nc;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;Landroid/graphics/Rect;ILjava/lang/String;[I)V

    sget-object p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 504
    invoke-virtual {v0, v8, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acw()V

    return-void
.end method

.method private synthetic a(ZLandroid/content/DialogInterface;)V
    .locals 0

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 362
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWC:I

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-static {p0, p1, p2}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Z)Z

    :cond_1
    return-void
.end method

.method private synthetic a(ZLandroid/content/DialogInterface;I)V
    .locals 6

    if-eqz p1, :cond_0

    const-string p3, "game_"

    :goto_0
    move-object v2, p3

    goto :goto_1

    :cond_0
    const-string p3, "bangumi_"

    goto :goto_0

    :goto_1
    const/4 p3, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    .line 478
    new-array p1, v1, [I

    sget v1, Ldef/auu$h;->ui_share_game_1:I

    aput v1, p1, v3

    sget v1, Ldef/auu$h;->ui_share_game_2:I

    aput v1, p1, v0

    sget v0, Ldef/auu$h;->ui_share_game_3:I

    aput v0, p1, p3

    goto :goto_2

    :cond_1
    new-array p1, v1, [I

    sget v1, Ldef/auu$h;->ui_share_bangumi_1:I

    aput v1, p1, v3

    sget v1, Ldef/auu$h;->ui_share_bangumi_2:I

    aput v1, p1, v0

    sget v0, Ldef/auu$h;->ui_share_bangumi_3:I

    aput v0, p1, p3

    .line 484
    :goto_2
    new-instance v4, Landroid/graphics/Rect;

    const/16 p3, 0x32

    const/16 v0, 0x3c

    invoke-direct {v4, v3, p3, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 485
    check-cast p2, Ldef/bfz;

    invoke-virtual {p2}, Ldef/bfz;->getListView()Landroid/widget/ListView;

    move-result-object v1

    const/16 v5, 0x12c

    move-object v0, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Ljava/lang/String;[ILandroid/graphics/Rect;I)V

    return-void
.end method

.method private synthetic a(ZLandroid/widget/TextView;Landroid/view/View;Landroid/content/DialogInterface;I)V
    .locals 6

    .line 355
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "signedcard_"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getDate()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 p4, 0x1

    .line 356
    new-array v3, p4, [I

    sget p4, Ldef/auu$h;->ui_share_sign:I

    const/4 p5, 0x0

    aput p4, v3, p5

    if-eqz p1, :cond_0

    .line 357
    invoke-virtual {p2}, Landroid/widget/TextView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-static {p0, p1}, Ldef/bgt;->g(Landroid/content/Context;F)I

    move-result p1

    neg-int p1, p1

    add-int/lit8 p1, p1, -0x4

    goto :goto_0

    :cond_0
    const/4 p1, -0x4

    .line 358
    :goto_0
    new-instance v4, Landroid/graphics/Rect;

    const/16 p2, 0x1e

    const/4 p4, 0x5

    invoke-direct {v4, p4, p1, p4, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 v5, 0x64

    move-object v0, p0

    move-object v1, p3

    .line 359
    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Ljava/lang/String;[ILandroid/graphics/Rect;I)V

    return-void
.end method

.method private synthetic aN(Landroid/view/View;)V
    .locals 1

    .line 223
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/checkin/record"

    .line 224
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 225
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 0

    .line 221
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acK()V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 1

    .line 216
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/checkin/reSign"

    .line 217
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 218
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aQ(Landroid/view/View;)V
    .locals 0

    .line 213
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acG()V

    return-void
.end method

.method private synthetic aR(Landroid/view/View;)V
    .locals 0

    .line 210
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acJ()V

    return-void
.end method

.method private synthetic aS(Landroid/view/View;)V
    .locals 0

    .line 207
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acI()V

    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 204
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acA()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 201
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acH()V

    return-void
.end method

.method private acA()V
    .locals 3

    .line 491
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->dismissDialog()V

    .line 492
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Ldef/auu$m;->sign_rules:I

    .line 493
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Ldef/auu$l;->dialog_rule:I

    .line 494
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nS(I)Ldef/bfz$a;

    move-result-object v0

    .line 495
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/auu$m;->sign_i_know:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private acB()Z
    .locals 1

    .line 536
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 537
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private synthetic acC()V
    .locals 1

    .line 369
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-static {p0, v0}, Ldef/awd;->a(Landroid/app/Activity;Landroid/app/Dialog;)V

    :cond_0
    return-void
.end method

.method private synthetic acD()V
    .locals 1

    .line 271
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 272
    invoke-static {p0}, Ldef/awd;->q(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method private synthetic acc()V
    .locals 1

    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXJ:Z

    .line 157
    invoke-static {p0}, Ldef/awd;->p(Landroid/app/Activity;)V

    return-void
.end method

.method private acw()V
    .locals 3

    .line 229
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Ldef/auu$f;->textColorGrayDarkX_custom:I

    goto :goto_0

    :cond_0
    sget v0, Ldef/auu$f;->textColorGrayDarkX:I

    :goto_0
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 231
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rgba("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:(function() { document.body.style.color=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'})()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 235
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    .line 236
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    sget-object v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$PrkbqhfiuZ3Ac1YkAGr-TnpyKd8;->INSTANCE:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$PrkbqhfiuZ3Ac1YkAGr-TnpyKd8;

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_1
    return-void
.end method

.method private b(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;Z)V"
        }
    .end annotation

    .line 468
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acB()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 471
    :cond_0
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_1

    sget v1, Ldef/auu$m;->sign_month_games:I

    goto :goto_0

    :cond_1
    sget v1, Ldef/auu$m;->sign_today_dramas_short:I

    .line 472
    :goto_0
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    const/4 v1, 0x0

    .line 473
    invoke-virtual {v0, p1, v1}, Ldef/bfz$a;->a(Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Ldef/auu$m;->cancel:I

    .line 474
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 475
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x43af0000    # 350.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v0}, Ldef/bfz$a;->nQ(I)Ldef/bfz$a;

    move-result-object p1

    sget v0, Ldef/auu$m;->app_share:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$n3-7HOZHrMEmYSFsQjFxlqgZV1M;

    invoke-direct {v1, p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$n3-7HOZHrMEmYSFsQjFxlqgZV1M;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Z)V

    .line 476
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 487
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 544
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 545
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private static synthetic f(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 503
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private synthetic fv(Ljava/lang/String;)V
    .locals 2

    .line 519
    invoke-static {p0, p1}, Ldef/bgw;->Y(Landroid/content/Context;Ljava/lang/String;)V

    .line 520
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    .line 521
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "imagePath"

    .line 522
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x1bd4

    .line 523
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method private static synthetic fw(Ljava/lang/String;)V
    .locals 3

    const-string v0, "SignActivity"

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveValue: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getDate()Ljava/lang/String;
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXw:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private kc(I)V
    .locals 2

    .line 528
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 529
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    .line 531
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    :goto_0
    return-void
.end method

.method public static synthetic lambda$2FYrHfMaqkIQckuLCelL_sWjcPM(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aS(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$A3hon6Pvdk9W6E2oIQCnGYHRWCg(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(ZLandroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$AD1Ju_FkBBYUefvs7xIGU5hf9CM(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->fv(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$AQN8igvhiXAqp7nOREhlHfnEcsE(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acD()V

    return-void
.end method

.method public static synthetic lambda$JnuUJ6XglD6zY6zzNC1miI9Zqmw(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/support/design/widget/AppBarLayout;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/support/design/widget/AppBarLayout;I)V

    return-void
.end method

.method public static synthetic lambda$PrkbqhfiuZ3Ac1YkAGr-TnpyKd8(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->fw(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$Urd36EcJykVS0XF07lTgnkyAs2Y(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$VWPAGK8mafhowS1I-pHA9uoBN44(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$WWlu5PnOV5QVh31aU8KWgL6ZsNI(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aR(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Zv_ViqlE2H1_qCHxk2v5FAzU3Ds(Ljava/lang/Boolean;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->f(Ljava/lang/Boolean;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$eNmYDJy8S3MTDgHe6ZiClwCFJpY(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aT(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$gDo7fwoAmxJv_noRPyKoW-0qZE8(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/widget/TextView;Landroid/view/View;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(ZLandroid/widget/TextView;Landroid/view/View;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$jiLGP21f0RVwlD76U-PPa-X2aDk(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$kfd9Rj_TLW__IA3SABy_SZa5cvc(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acC()V

    return-void
.end method

.method public static synthetic lambda$klL0499P4yFaihQyO0iJ1UK6Ja0(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aQ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$mnAotehDTHJWTL1IM0xie9LW8Nc(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;Landroid/graphics/Rect;ILjava/lang/String;[ILjava/lang/Boolean;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/graphics/Rect;ILjava/lang/String;[ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic lambda$n3-7HOZHrMEmYSFsQjFxlqgZV1M(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$uyRzddPSnpjcw-RhCAqD3brMNko(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aN(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$wutK6r0pJnSshRw7UmBj47lqCYI(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->aO(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/ShareInfo;)V
    .locals 2

    .line 378
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "shareInfo"

    .line 379
    invoke-virtual {v0, v1, p1}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    const-string v0, "message"

    sget v1, Ldef/auu$m;->share_reward_tip:I

    .line 380
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x1bd3

    .line 381
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;Z)V
    .locals 9

    .line 325
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acB()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 328
    :cond_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/auu$l;->dialog_sign_share:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 329
    sget v1, Ldef/auu$i;->reward:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 330
    sget v4, Ldef/auu$i;->cover:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 331
    sget v5, Ldef/auu$i;->tips:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 332
    sget v6, Ldef/auu$i;->label:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 334
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getDescription()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p2, :cond_1

    const/16 v5, 0x8

    .line 338
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 340
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Ldef/auu$m;->sign_get_experiences:I

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    .line 341
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getReward()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getCoins()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getExp()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    .line 340
    invoke-virtual {v5, v6, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 343
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getPictureUrl()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "\\\\"

    const-string v5, "/"

    .line 345
    invoke-virtual {p1, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 346
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v2

    invoke-virtual {v2, p0, p1, v4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 349
    :cond_2
    new-instance p1, Ldef/bfz$a;

    invoke-direct {p1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_3

    sget v2, Ldef/auu$m;->sign_success:I

    goto :goto_0

    :cond_3
    sget v2, Ldef/auu$m;->sign_today_checkin_card:I

    .line 350
    :goto_0
    invoke-virtual {p1, v2}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object p1

    .line 351
    invoke-virtual {p1, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object p1

    const/high16 v2, 0x43af0000    # 350.0f

    .line 352
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v2}, Ldef/bfz$a;->nQ(I)Ldef/bfz$a;

    move-result-object p1

    sget v2, Ldef/auu$m;->sign_i_know:I

    .line 353
    invoke-virtual {p1, v2, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget v2, Ldef/auu$m;->app_share:I

    new-instance v3, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;

    invoke-direct {v3, p0, p2, v1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/widget/TextView;Landroid/view/View;)V

    .line 354
    invoke-virtual {p1, v2, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$A3hon6Pvdk9W6E2oIQCnGYHRWCg;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$A3hon6Pvdk9W6E2oIQCnGYHRWCg;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;Z)V

    .line 360
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 365
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    if-nez p2, :cond_4

    .line 367
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 368
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$kfd9Rj_TLW__IA3SABy_SZa5cvc;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$kfd9Rj_TLW__IA3SABy_SZa5cvc;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 96
    sget v0, Ldef/auu$l;->common_new_toolbar:I

    return v0
.end method

.method public abY()V
    .locals 2

    .line 132
    sget v0, Ldef/auu$i;->webView:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    .line 133
    sget v0, Ldef/auu$i;->sign_scrollview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/NestedScrollView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mScrollView:Landroid/support/v4/widget/NestedScrollView;

    .line 135
    sget v0, Ldef/auu$i;->sign_linear:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    .line 136
    sget v1, Ldef/auu$i;->button_sign:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 137
    sget v1, Ldef/auu$i;->sign_rules:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXz:Landroid/widget/TextView;

    .line 139
    sget v0, Ldef/auu$i;->appbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/AppBarLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWz:Landroid/support/design/widget/AppBarLayout;

    .line 140
    sget v0, Ldef/auu$i;->toolBar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/Toolbar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    .line 142
    sget v0, Ldef/auu$i;->tv_sign_board_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXH:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 143
    sget v0, Ldef/auu$i;->continunousSignDays:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXA:Landroid/widget/TextView;

    .line 145
    sget v0, Ldef/auu$i;->item_today_bangumi:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXB:Landroid/widget/TextView;

    .line 146
    sget v0, Ldef/auu$i;->item_today_game:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXC:Landroid/widget/TextView;

    .line 147
    sget v0, Ldef/auu$i;->item_today_retroactive:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXD:Landroid/widget/TextView;

    .line 148
    sget v0, Ldef/auu$i;->item_checkin_card:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    .line 149
    sget v0, Ldef/auu$i;->sign_records:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXF:Landroid/widget/TextView;

    .line 150
    sget v0, Ldef/auu$i;->header_bg:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXG:Landroid/view/View;

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXy:Landroid/support/v7/widget/Toolbar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setPivotY(F)V

    .line 155
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$Urd36EcJykVS0XF07lTgnkyAs2Y;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$Urd36EcJykVS0XF07lTgnkyAs2Y;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 178
    sget-boolean v0, Ldef/bgp;->cSU:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 179
    invoke-static {v1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 181
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 182
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    const-string v1, "https://static.mimikko.cn/billboards/billboards.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acE()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWz:Landroid/support/design/widget/AppBarLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$JnuUJ6XglD6zY6zzNC1miI9Zqmw;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$JnuUJ6XglD6zY6zzNC1miI9Zqmw;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/AppBarLayout;->addOnOffsetChangedListener(Landroid/support/design/widget/AppBarLayout$OnOffsetChangedListener;)V

    .line 201
    sget v0, Ldef/auu$h;->ic_btn_share_20dp:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$VWPAGK8mafhowS1I-pHA9uoBN44;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$VWPAGK8mafhowS1I-pHA9uoBN44;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 204
    sget v0, Ldef/auu$i;->sign_rules:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$eNmYDJy8S3MTDgHe6ZiClwCFJpY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$eNmYDJy8S3MTDgHe6ZiClwCFJpY;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXB:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$2FYrHfMaqkIQckuLCelL_sWjcPM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$2FYrHfMaqkIQckuLCelL_sWjcPM;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXC:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$WWlu5PnOV5QVh31aU8KWgL6ZsNI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$WWlu5PnOV5QVh31aU8KWgL6ZsNI;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 213
    sget v0, Ldef/auu$i;->button_sign:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$klL0499P4yFaihQyO0iJ1UK6Ja0;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$klL0499P4yFaihQyO0iJ1UK6Ja0;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->e(ILandroid/view/View$OnClickListener;)V

    .line 216
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXD:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$jiLGP21f0RVwlD76U-PPa-X2aDk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$jiLGP21f0RVwlD76U-PPa-X2aDk;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$wutK6r0pJnSshRw7UmBj47lqCYI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$wutK6r0pJnSshRw7UmBj47lqCYI;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXF:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$uyRzddPSnpjcw-RhCAqD3brMNko;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$uyRzddPSnpjcw-RhCAqD3brMNko;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acx()Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    move-result-object v0

    return-object v0
.end method

.method protected acx()Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;
    .locals 1

    .line 264
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;-><init>()V

    return-object v0
.end method

.method public acy()V
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 398
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXI:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public acz()V
    .locals 1

    .line 404
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acy()V

    .line 405
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXI:Landroid/app/Dialog;

    return-void
.end method

.method public ak(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 386
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->b(Ljava/util/List;Z)V

    return-void
.end method

.method public al(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 391
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->b(Ljava/util/List;Z)V

    return-void
.end method

.method public cQ(Z)V
    .locals 2

    .line 269
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXJ:Z

    if-eqz v0, :cond_1

    .line 270
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$AQN8igvhiXAqp7nOREhlHfnEcsE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$AQN8igvhiXAqp7nOREhlHfnEcsE;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;)V

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->post(Ljava/lang/Runnable;)Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 276
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWC:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, p1, v0}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Z)Z

    :cond_1
    return-void
.end method

.method public cR(Z)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 291
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    return-void
.end method

.method public cS(Z)V
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setEnabled(Z)V

    .line 297
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 298
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    if-eqz p1, :cond_0

    sget v1, Ldef/auu$m;->servant_signed:I

    goto :goto_0

    :cond_0
    sget v1, Ldef/auu$m;->servant_sign:I

    :goto_0
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setNormalText(Ljava/lang/CharSequence;)V

    .line 299
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {v0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXx:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const v0, -0x333334

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    .line 305
    :cond_1
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kc(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method public cT(Z)V
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 320
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, -0x333334

    :goto_0
    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    return-void
.end method

.method protected ft(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "SignActivity"

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "interceptUrlLoading url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "http"

    .line 242
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "mimikko"

    .line 254
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 255
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 256
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/atr;->s(Landroid/net/Uri;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return v1

    .line 244
    :cond_1
    :goto_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.action.VIEW"

    .line 245
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 246
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 247
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 248
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 249
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const-string p1, "SignActivity"

    const-string v0, "can not open url=SignActivity"

    .line 252
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public fu(Ljava/lang/String;)V
    .locals 1

    .line 285
    sget v0, Ldef/auu$i;->sign_date:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 106
    sget v0, Ldef/auu$l;->activity_sign:I

    return v0
.end method

.method public kb(I)V
    .locals 4

    .line 313
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/auu$m;->sign_continues_checkin:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 314
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXA:Landroid/widget/TextView;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-static {p1, v1}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 111
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXB:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 112
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXC:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 113
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXD:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 114
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXE:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->isEnabled()Z

    move-result p3

    if-eqz p3, :cond_0

    move p3, p1

    goto :goto_0

    :cond_0
    const p3, -0x333334

    :goto_0
    invoke-static {p2, p3}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 115
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXz:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 116
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXF:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXH:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 119
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mScrollView:Landroid/support/v4/widget/NestedScrollView;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bja;->avd()Z

    move-result p3

    if-eqz p3, :cond_1

    sget p3, Ldef/auu$f;->contentBackgroundWhite_custom:I

    goto :goto_1

    :cond_1
    sget p3, Ldef/auu$f;->contentBackgroundWhite:I

    :goto_1
    invoke-virtual {p2, p3}, Landroid/support/v4/widget/NestedScrollView;->setBackgroundResource(I)V

    .line 122
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->kc(I)V

    .line 124
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXG:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Ldef/auu$g;->item_line_space:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 126
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bXG:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acw()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .line 411
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/16 v1, 0x1bd3

    if-ne p1, v1, :cond_6

    if-eqz p3, :cond_6

    const-string v1, "status"

    .line 413
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x5185d186

    if-eq v3, v4, :cond_2

    const v4, -0x37b237e3

    if-eq v3, v4, :cond_1

    const v4, 0x5c4d208

    if-eq v3, v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "error"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const-string v3, "result"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const-string v3, "cancel"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    const-string v1, "share_media"

    .line 422
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "QQ"

    .line 423
    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "QZONE"

    .line 424
    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    const-string p3, "\u5206\u4eab\u53d6\u6d88\u4e86"

    .line 427
    invoke-static {p0, p3}, Ldef/bht;->c(Landroid/content/Context;Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 425
    :cond_5
    :goto_2
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p3, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acL()V

    goto :goto_3

    .line 418
    :pswitch_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5206\u4eab\u5931\u8d25"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "error_msg"

    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_3

    .line 415
    :pswitch_2
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->cYO:Ldef/bih;

    check-cast p3, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acL()V

    :cond_6
    :goto_3
    const/16 p3, 0x1bd4

    if-ne p1, p3, :cond_8

    .line 435
    iget p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->bWC:I

    if-eqz p1, :cond_7

    const/4 p2, 0x1

    :cond_7
    invoke-static {p0, p2}, Ldef/awd;->c(Landroid/app/Activity;Z)V

    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 1

    .line 441
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 442
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 448
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 449
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 451
    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 454
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 455
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 456
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 457
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 458
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 459
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 460
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->mWebView:Landroid/webkit/WebView;

    .line 462
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->acy()V

    .line 463
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->dismissDialog()V

    .line 464
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
