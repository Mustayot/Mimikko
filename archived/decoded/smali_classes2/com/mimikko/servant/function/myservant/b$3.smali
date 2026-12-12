.class Lcom/mimikko/servant/function/myservant/b$3;
.super Lcom/mimikko/common/network/c;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/myservant/b;->g(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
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
.field final synthetic dhE:Lcom/mimikko/servant/function/myservant/b;

.field final synthetic dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 434
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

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

    const-string v0, "MyServantPresenter"

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestNicknameVoicePackage onSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>()V

    .line 439
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setNickName(Ljava/lang/String;)V

    .line 440
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLevel()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setLevel(I)V

    .line 441
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getLanguage()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setLanguage(Ljava/lang/String;)V

    .line 442
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/myservant/b;->h(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setServantId(Ljava/lang/String;)V

    const-string v1, "language"

    .line 443
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setHandler(Ljava/lang/String;)V

    .line 444
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/myservant/b;->i(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {v1}, Lcom/mimikko/servant/function/myservant/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/e;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {v1, p1, v2, v0}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method public a(ZLcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 1

    .line 450
    invoke-super {p0, p1, p2}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    if-eqz p2, :cond_0

    .line 451
    invoke-virtual {p2}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result p1

    const/16 p2, 0x71

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    .line 452
    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->j(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 453
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p2}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$3;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/myservant/b;->f(Lcom/mimikko/servant/function/myservant/b;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/mimikko/servant/function/myservant/a$b;->ah(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 434
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b$3;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
