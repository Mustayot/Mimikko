.class Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;
.super Lcom/mimikko/common/network/c;
.source "UserTitleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/usertitle/UserTitleActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UpdateUserInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/content/Context;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UpdateUserInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "UserTitleActivity"

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " update userInfo data : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UpdateUserInfo;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UpdateUserInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p1

    .line 232
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getExtraInfo()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->h(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/UserTitle;

    .line 235
    new-instance v3, Lcom/mimikko/common/bean/e;

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UserTitle;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UserTitle;->getIconUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Lcom/mimikko/common/bean/e;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 237
    :cond_0
    invoke-virtual {p1, v0}, Lcom/mimikko/user/beans/UserInformation;->setTitleList(Ljava/util/List;)V

    .line 238
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->f(Lcom/mimikko/user/beans/UserInformation;)V

    .line 239
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30006

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 240
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->i(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ldef/blo;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0xc8

    invoke-interface {p1, v0, v1}, Ldef/blo;->ce(II)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->j(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Lcom/mimikko/common/network/c;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 223
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
