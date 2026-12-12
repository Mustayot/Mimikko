.class Lcom/mimikko/servant/function/myservant/b$6;
.super Lcom/mimikko/common/network/c;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/myservant/b;->k(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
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
.field final synthetic dhE:Lcom/mimikko/servant/function/myservant/b;

.field final synthetic dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 794
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;Ljava/lang/Boolean;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "MyServantPresenter"

    .line 803
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verifyVoicePackageFile valid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 805
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/PackageInfo;->getLevel()I

    move-result v0

    .line 806
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getLanguage()Ljava/lang/String;

    move-result-object p1

    .line 807
    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    .line 808
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v2}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    const-string v3, "MyServantPresenter"

    .line 809
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " verifyVoicePackageFile level = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " cLevel = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " lan = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " cLan "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    .line 812
    invoke-virtual {p2, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 814
    invoke-virtual {p2, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    if-ne v0, v1, :cond_1

    const/4 p1, 0x4

    .line 816
    invoke-virtual {p2, p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 819
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1, p2}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method public static synthetic lambda$yra2-3cbN5OkT6toyHZDiFr3xJE(Lcom/mimikko/servant/function/myservant/b$6;Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/b$6;->a(Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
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

    .line 798
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {v1}, Lcom/mimikko/servant/beans/PackageInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setId(Ljava/lang/String;)V

    const-string v0, "MyServantPresenter"

    .line 799
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verifyVoicePackageFile onSuccess data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "MyServantPresenter"

    .line 800
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verifyVoicePackageFile onSuccess vpkInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 801
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;

    invoke-direct {v2, p0, p1, v1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;-><init>(Lcom/mimikko/servant/function/myservant/b$6;Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    .line 802
    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 825
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "MyServantPresenter"

    .line 826
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verifyVoicePackageFile onEnd success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 828
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 829
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$6;->dhG:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-static {p1, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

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

    .line 794
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b$6;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
