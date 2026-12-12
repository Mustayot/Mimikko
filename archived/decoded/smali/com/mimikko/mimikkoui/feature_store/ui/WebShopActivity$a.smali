.class Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;
.super Ljava/lang/Object;
.source "WebShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

.field private cff:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Landroid/content/Context;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cff:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private synthetic agE()V
    .locals 2

    .line 234
    invoke-static {}, Lcom/mimikko/common/b;->Xl()V

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v1, Lcom/mimikko/common/network/ErrorCode$Error;->AUTH:Lcom/mimikko/common/network/ErrorCode$Error;

    invoke-virtual {v1}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/common/network/ErrorCode;->n(Landroid/content/Context;I)V

    .line 236
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->finish()V

    return-void
.end method

.method private synthetic b(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 290
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->freeOfCharge:Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 291
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 295
    :cond_1
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->getChannel()I

    move-result p1

    .line 296
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->b(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Ldef/axr;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, p2, p1, v1, p3}, Ldef/axr;->b(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object p1

    const-string p2, "WebShopActivity"

    .line 297
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "buyCommodityObservable "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->c(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Lcom/mimikko/common/network/c;

    move-result-object p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/trello/rxlifecycle2/android/ActivityEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/ActivityEvent;

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->b(Lcom/trello/rxlifecycle2/android/ActivityEvent;)Ldef/bnu;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic c(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 274
    :cond_1
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/PaymentMethods;->getChannel()I

    move-result p1

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    .line 276
    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->b(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Ldef/axr;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, p2, p1, v1, p3}, Ldef/axr;->a(Ljava/lang/String;III)Lio/reactivex/Observable;

    move-result-object p1

    const-string p2, "WebShopActivity"

    .line 277
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "buySubscription "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->c(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;)Lcom/mimikko/common/network/c;

    move-result-object p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/trello/rxlifecycle2/android/ActivityEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/ActivityEvent;

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->b(Lcom/trello/rxlifecycle2/android/ActivityEvent;)Ldef/bnu;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic fY(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, "WebShopActivity"

    const-string v0, "viewBannerLink: uuid == null"

    .line 253
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 256
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/commodityRecommendation"

    .line 257
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "commodityBannerId"

    .line 258
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cff:Ljava/lang/ref/WeakReference;

    .line 259
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic fZ(Ljava/lang/String;)V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cff:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/jungle/mediaplayer/b;->s(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$AVtXDE2i_pZbYiBjSmfIDCZTt10(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->fZ(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$NeCiwpG3iY2lOeHI1FrXS8Ffcng(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->b(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic lambda$eeZx6fGQEHgJjTAKV44FZH4FkoI(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->fY(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$lfA6jm5lepnpRKdFPLJzDkKPubE(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->c(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic lambda$ll-qvUsSAosAp1jDO2n-5RXfi6c(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->agE()V

    return-void
.end method


# virtual methods
.method public buyCommodity(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buyCommodity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$NeCiwpG3iY2lOeHI1FrXS8Ffcng;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$NeCiwpG3iY2lOeHI1FrXS8Ffcng;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public buySubscription(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buySubscription "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$lfA6jm5lepnpRKdFPLJzDkKPubE;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$lfA6jm5lepnpRKdFPLJzDkKPubE;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getToken()Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    const-string v1, "getToken"

    .line 226
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    invoke-static {}, Lcom/mimikko/common/b;->getToken()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public invalidTokenFound()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    const-string v1, "invalidTokenFound"

    .line 232
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$ll-qvUsSAosAp1jDO2n-5RXfi6c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$ll-qvUsSAosAp1jDO2n-5RXfi6c;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public playPreviewVideo(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playPreviewVideo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$AVtXDE2i_pZbYiBjSmfIDCZTt10;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$AVtXDE2i_pZbYiBjSmfIDCZTt10;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public viewBannerLink(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebShopActivity"

    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "viewBannerLink "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$eeZx6fGQEHgJjTAKV44FZH4FkoI;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$WebShopActivity$a$eeZx6fGQEHgJjTAKV44FZH4FkoI;-><init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
