.class Lcom/mimikko/servant/utils/e$2;
.super Lcom/mimikko/common/network/c;
.source "ServantNetworkHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/utils/e;->oN(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/servant/beans/PackageInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dks:Lcom/mimikko/servant/utils/e;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/utils/e;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/mimikko/servant/utils/e$2;->dks:Lcom/mimikko/servant/utils/e;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/mimikko/servant/utils/e$2;->dks:Lcom/mimikko/servant/utils/e;

    invoke-static {v0}, Lcom/mimikko/servant/utils/e;->a(Lcom/mimikko/servant/utils/e;)Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getLevel()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    return-void
.end method

.method public static synthetic lambda$82laFsb3LVPRXMK7n5Gfbvgaf3M(Lcom/mimikko/servant/utils/e$2;Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/e$2;->a(Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/servant/beans/PackageInfo;",
            ">;)V"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/mimikko/servant/utils/e$2;->dks:Lcom/mimikko/servant/utils/e;

    invoke-static {v0}, Lcom/mimikko/servant/utils/e;->a(Lcom/mimikko/servant/utils/e;)Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/utils/-$$Lambda$e$2$82laFsb3LVPRXMK7n5Gfbvgaf3M;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/utils/-$$Lambda$e$2$82laFsb3LVPRXMK7n5Gfbvgaf3M;-><init>(Lcom/mimikko/servant/utils/e$2;Lcom/mimikko/common/bean/c;)V

    .line 78
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 87
    iget-object p1, p0, Lcom/mimikko/servant/utils/e$2;->dks:Lcom/mimikko/servant/utils/e;

    invoke-static {p1}, Lcom/mimikko/servant/utils/e;->a(Lcom/mimikko/servant/utils/e;)Lcom/mimikko/servant/utils/f;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 72
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/utils/e$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
