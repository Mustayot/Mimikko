.class final Lcom/mimikko/user/beans/models/UserEntity$34;
.super Ljava/lang/Object;
.source "UserEntity.java"

# interfaces
.implements Lio/requery/proxy/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/UserEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/a<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 586
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/user/beans/models/UserEntity;)Ljava/lang/Boolean;
    .locals 0

    .line 589
    iget-boolean p1, p1, Lcom/mimikko/user/beans/models/UserEntity;->modifyUserName:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 586
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/UserEntity$34;->get(Lcom/mimikko/user/beans/models/UserEntity;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Lcom/mimikko/user/beans/models/UserEntity;)Z
    .locals 0

    .line 599
    iget-boolean p1, p1, Lcom/mimikko/user/beans/models/UserEntity;->modifyUserName:Z

    return p1
.end method

.method public bridge synthetic getBoolean(Ljava/lang/Object;)Z
    .locals 0

    .line 586
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/UserEntity$34;->getBoolean(Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/user/beans/models/UserEntity;Ljava/lang/Boolean;)V
    .locals 0

    .line 594
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p1, Lcom/mimikko/user/beans/models/UserEntity;->modifyUserName:Z

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 586
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/UserEntity$34;->set(Lcom/mimikko/user/beans/models/UserEntity;Ljava/lang/Boolean;)V

    return-void
.end method

.method public setBoolean(Lcom/mimikko/user/beans/models/UserEntity;Z)V
    .locals 0

    .line 604
    iput-boolean p2, p1, Lcom/mimikko/user/beans/models/UserEntity;->modifyUserName:Z

    return-void
.end method

.method public bridge synthetic setBoolean(Ljava/lang/Object;Z)V
    .locals 0

    .line 586
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/UserEntity$34;->setBoolean(Lcom/mimikko/user/beans/models/UserEntity;Z)V

    return-void
.end method
