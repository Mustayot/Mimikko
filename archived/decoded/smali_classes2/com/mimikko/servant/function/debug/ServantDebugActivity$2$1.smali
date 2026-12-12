.class Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;
.super Lcom/mimikko/common/network/c;
.source "ServantDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->a(Lcom/mimikko/common/bean/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/common/bean/e;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ServantDebugActivity"

    .line 396
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downLoadData onSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/common/bean/e;

    invoke-virtual {v2}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    invoke-static {}, Lcom/mimikko/servant/beans/ServantFileAction;->newBuilder()Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    iget v1, v1, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgG:I

    .line 398
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setLevel(I)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    iget-object v1, v1, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgH:Ljava/lang/String;

    .line 399
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setLanguage(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    iget-object v1, v1, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgE:Ljava/lang/String;

    .line 400
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setServantId(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object v0

    const-string v1, "language"

    .line 401
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setHandler(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object v0

    .line 402
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->build()Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object v0

    .line 403
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    iget-object v1, v1, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    .line 404
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/e;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    .line 403
    invoke-static {v1, p1, v2, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 409
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    .line 410
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->dgI:Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    iget-object p1, p1, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    invoke-virtual {p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dismissDialog()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 393
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
