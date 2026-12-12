.class public Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "WebShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;,
        Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/store/shopcenter"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WebShopActivity"

.field private static final ceW:Ljava/lang/String; = "The purchase is successful"

.field private static final cfb:Ljava/lang/String; = "https://prod.console.mimikko.cn/shop_v3/"


# instance fields
.field public ceV:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "WhichPage"
    .end annotation
.end field

.field private ceX:Z

.field private ceY:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/google/gson/n;",
            ">;>;"
        }
    .end annotation
.end field

.field private ceZ:Ldef/axr;

.field private cfa:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceV:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceX:Z

    return-void
.end method

.method private ZQ()V
    .locals 2

    .line 110
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/axr;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/axr;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceZ:Ldef/axr;

    .line 111
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceY:Lcom/mimikko/common/network/c;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceX:Z

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Ljava/lang/String;)Z
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->fX(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceX:Z

    return p1
.end method

.method private agB()Ljava/lang/String;
    .locals 1

    .line 54
    sget-boolean v0, Ldef/ath;->bIT:Z

    if-eqz v0, :cond_0

    const-string v0, "http://dev.bms2.mimikko.cn/shop_v2/"

    goto :goto_0

    :cond_0
    const-string v0, "http://www.mimikko.cn/client/web_store/shop_v3/"

    :goto_0
    return-object v0
.end method

.method private synthetic agD()V
    .locals 0

    .line 100
    invoke-static {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->u(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Ldef/axr;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceZ:Ldef/axr;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceY:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method private fX(Ljava/lang/String;)Z
    .locals 2

    .line 304
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->getPkg()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 306
    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->APP_NOT_EXIST:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    invoke-virtual {p0, v1, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    :cond_0
    return v0
.end method

.method public static synthetic lambda$QQsnzSvS-KdqARMAO8Evv3lhpVc(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->agD()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V
    .locals 4

    const-string v0, "javascript:shop."

    .line 314
    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$2;->cfe:[I

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    const-string p1, "%snotifyElmOfFailedOrder(\'%s\')"

    .line 340
    new-array p2, v1, [Ljava/lang/Object;

    aput-object v0, p2, v3

    const-string v0, "\u672a\u77e5\u9519\u8bef"

    aput-object v0, p2, v2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_0
    const-string p1, "%snotifyElmOfFailedOrder(\'%s\')"

    .line 337
    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    aput-object p2, v1, v2

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_1
    const-string p1, "%snotifyElmOfAlreadyOwnedItem()"

    .line 334
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_2
    const-string p1, "%snotifyElmOfTimedOutConnection()"

    .line 331
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_3
    const-string p1, "%snotifyElmOfNetworkError()"

    .line 328
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_4
    const-string p1, "%snotifyElmOfUserCancelledOrder()"

    .line 325
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_5
    const-string p1, "%snotifyElmOfSuccessfulOrder()"

    .line 322
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_6
    const-string p1, "%snotifyElmOfReceivedOrder()"

    .line 319
    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v3

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_7
    const-string p1, "%snotifyElmOfUnavailablePaymentMethod(\'%s\')"

    .line 316
    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    aput-object p2, v1, v2

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 343
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->iW(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public abY()V
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->awz()V

    .line 106
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->abY()V

    return-void
.end method

.method protected agC()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 153
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onActivityResult(IILandroid/content/Intent;)V

    if-nez p3, :cond_0

    return-void

    .line 158
    :cond_0
    sget p2, Lcom/pingplusplus/android/Pingpp;->REQUEST_CODE_PAYMENT:I

    if-ne p1, p2, :cond_3

    const/4 p1, 0x0

    .line 159
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceX:Z

    .line 160
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string p2, "pay_result"

    .line 164
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    return-void

    :cond_2
    const-string p3, "error_msg"

    .line 176
    invoke-virtual {p1, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "extra_msg"

    .line 178
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "WebShopActivity"

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult  result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", errorMsg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", extraMsg="

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$2;->cfd:[I

    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->ordinal()I

    move-result p2

    aget p1, p1, p2

    packed-switch p1, :pswitch_data_0

    .line 201
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, "\u672a\u77e5\u9519\u8bef"

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_0

    .line 198
    :pswitch_0
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, "app\u8fdb\u7a0b\u5f02\u5e38"

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_0

    .line 195
    :pswitch_1
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, "\u652f\u4ed8\u63d2\u4ef6\u672a\u5b89\u88c5"

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_0

    .line 192
    :pswitch_2
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->USER_CANCEL_BY_ONESELF:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :pswitch_3
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, "\u652f\u4ed8\u5931\u8d25"

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_0

    .line 182
    :pswitch_4
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->PURCHASING_SUCCESS:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    .line 183
    invoke-static {}, Lcom/mimikko/common/b;->Xo()Z

    move-result p1

    if-nez p1, :cond_3

    const-wide/16 p1, 0x0

    .line 184
    invoke-static {p1, p2}, Lcom/mimikko/common/b;->bW(J)V

    :cond_3
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 77
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const-string v0, "Vip"

    .line 78
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceV:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->cfa:Z

    .line 79
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onCreate(Landroid/os/Bundle;)V

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->avt()V

    .line 81
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    const/4 p1, 0x1

    .line 82
    invoke-static {p0, p1}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    .line 83
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ZQ()V

    .line 84
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0xb

    .line 85
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 86
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 87
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 88
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 89
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->cfa:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->agB()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?t="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "/#/?vip=1"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->agB()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?t="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->loadUrl(Ljava/lang/String;)V

    .line 96
    new-instance p1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;

    invoke-direct {p1, p0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->aW(Ljava/lang/Object;)V

    .line 97
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->awA()V

    .line 100
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$QQsnzSvS-KdqARMAO8Evv3lhpVc;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$QQsnzSvS-KdqARMAO8Evv3lhpVc;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 209
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onDestroy()V

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceY:Lcom/mimikko/common/network/c;

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ceY:Lcom/mimikko/common/network/c;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/network/c;->aG(Z)V

    :cond_0
    return-void
.end method
