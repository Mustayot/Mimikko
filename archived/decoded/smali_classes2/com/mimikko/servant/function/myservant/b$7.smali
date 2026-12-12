.class Lcom/mimikko/servant/function/myservant/b$7;
.super Lcom/mimikko/common/network/c;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/myservant/b;->l(Lcom/mimikko/servant/beans/VoicePackageInfo;)V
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

.field final synthetic dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    .line 839
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "MyServantPresenter"

    .line 846
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verfiyNicknamePackageFile valid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    invoke-virtual {p2}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/PackageInfo;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setId(Ljava/lang/String;)V

    .line 848
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    .line 849
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    goto :goto_0

    :cond_0
    const/4 p2, 0x3

    .line 851
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 852
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iget-object p3, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p3}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;

    move-result-object p3

    invoke-virtual {p3}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    .line 853
    invoke-static {v0}, Lcom/mimikko/servant/function/myservant/b;->e(Lcom/mimikko/servant/function/myservant/b;)Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v0

    .line 852
    invoke-static {p2, p3, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 854
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getNickNameId()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x4

    .line 855
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 858
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p2}, Lcom/mimikko/servant/function/myservant/b;->p(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object p2

    check-cast p2, Lcom/mimikko/servant/function/myservant/a$b;

    invoke-interface {p2, p1}, Lcom/mimikko/servant/function/myservant/a$b;->c(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    return-void
.end method

.method public static synthetic lambda$XHoOO-XrvHMuvhSZtrE0iLvnw-U(Lcom/mimikko/servant/function/myservant/b$7;Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/myservant/b$7;->a(Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;Ljava/lang/Boolean;)V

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

    const-string v0, "MyServantPresenter"

    .line 843
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verfiyNicknamePackageFile onSuccess data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/PackageInfo;

    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    new-instance v2, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;

    invoke-direct {v2, p0, v1, p1}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U;-><init>(Lcom/mimikko/servant/function/myservant/b$7;Lcom/mimikko/servant/beans/VoicePackageInfo;Lcom/mimikko/common/bean/c;)V

    .line 845
    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 864
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "MyServantPresenter"

    .line 865
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " verfiyNicknamePackageFile onEnd success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 867
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    .line 868
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->o(Lcom/mimikko/servant/function/myservant/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/myservant/a$b;

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$7;->dhF:Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-interface {p1, v0}, Lcom/mimikko/servant/function/myservant/a$b;->c(Lcom/mimikko/servant/beans/VoicePackageInfo;)V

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

    .line 839
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b$7;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
