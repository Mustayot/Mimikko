.class Lcom/mimikko/servant/function/appearance/b$1;
.super Lcom/mimikko/common/network/c;
.source "AppearanceListPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/appearance/b;->b(Lcom/mimikko/servant/beans/ServantAppearanceData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/servant/beans/VerifyAppearanceResponse;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dfX:Lcom/mimikko/servant/beans/ServantAppearanceData;

.field final synthetic dfY:Lcom/mimikko/servant/function/appearance/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/appearance/b;Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfY:Lcom/mimikko/servant/function/appearance/b;

    iput-object p3, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfX:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/VerifyAppearanceResponse;)V
    .locals 4

    const-string v0, "AppearanceListPresenter"

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestServantAppearance  data is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>()V

    .line 113
    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/appearance/b;->a(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setServantId(Ljava/lang/String;)V

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfX:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfX:Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getAppearanceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setTag(Ljava/lang/String;)V

    const-string v1, "servant_appearance"

    .line 115
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setHandler(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->getMd5Value()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setMd5(Ljava/lang/String;)V

    .line 117
    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/appearance/b;->b(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/appearance/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->getPath()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    .line 118
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->getMd5Value()Ljava/lang/String;

    move-result-object p1

    .line 117
    invoke-static {v1, v2, v3, v0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 123
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b$1;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/appearance/b;->c(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    invoke-interface {p1}, Lcom/mimikko/servant/function/appearance/a$b;->axt()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/appearance/b$1;->a(Lcom/mimikko/servant/beans/VerifyAppearanceResponse;)V

    return-void
.end method
