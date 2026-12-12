.class Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;
.super Lcom/mimikko/common/network/c;
.source "WebShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->ZQ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/google/gson/n;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Landroid/content/Context;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/google/gson/n;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 121
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 126
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/n;

    const-string v2, "credential"

    invoke-virtual {v1, v2}, Lcom/google/gson/n;->ck(Ljava/lang/String;)Lcom/google/gson/k;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 127
    invoke-virtual {v1}, Lcom/google/gson/k;->HH()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 136
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/n;

    invoke-virtual {p1}, Lcom/google/gson/n;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/pingplusplus/android/Pingpp;->createPayment(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    .line 129
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {v1, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Z)Z

    const-string v0, "The purchase is successful"

    .line 130
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/n;

    const-string v1, "app"

    invoke-virtual {p1, v1}, Lcom/google/gson/n;->ck(Ljava/lang/String;)Lcom/google/gson/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/k;->Hw()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 131
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->PURCHASING_SUCCESS:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    goto :goto_1

    .line 133
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string v1, "\u8d2d\u4e70\u5931\u8d25"

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    :goto_1
    return-void

    .line 122
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Z)Z

    .line 123
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string v1, "\u652f\u4ed8\u5931\u8d25"

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Z)Z

    if-nez p1, :cond_0

    .line 144
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->OTHER_REASON:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string v1, "\u672a\u77e5\u539f\u56e0"

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;Z)Z

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->cfc:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;->PROCESS_IS_RUNNING:Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;->a(Lcom/mimikko/mimikkoui/feature_store/ui/ShopJsMethods;Ljava/lang/String;)V

    const-string v0, "WebShopActivitymObserver start, isBusy = true"

    .line 116
    invoke-static {v0}, Ldef/bjm;->d(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 111
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
