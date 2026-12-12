.class Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;
.super Lcom/mimikko/common/network/c;
.source "ServantDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/debug/ServantDebugActivity;->oI(I)V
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
.field final synthetic dgE:Ljava/lang/String;

.field final synthetic dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

.field final synthetic dgG:I

.field final synthetic dgH:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iput p2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgG:I

    iput-object p3, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgH:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgE:Ljava/lang/String;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/servant/beans/PackageInfo;",
            ">;)V"
        }
    .end annotation

    .line 393
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    invoke-static {v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->b(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)Ldef/bky;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getId()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    invoke-interface {v0, p1, v1}, Ldef/bky;->F(Ljava/lang/String;I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;)V

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    .line 412
    invoke-virtual {v1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->agL()Ldef/bnu;

    move-result-object v1

    .line 393
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 417
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 419
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dismissDialog()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 390
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
