.class final Lcom/mimikko/user/beans/models/UserEntity$22;
.super Ljava/lang/Object;
.source "UserEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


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
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        "Ljava/util/Date;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 374
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/UserEntity$22;->get(Lcom/mimikko/user/beans/models/UserEntity;)Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/user/beans/models/UserEntity;)Ljava/util/Date;
    .locals 0

    .line 377
    iget-object p1, p1, Lcom/mimikko/user/beans/models/UserEntity;->signintime:Ljava/util/Date;

    return-object p1
.end method

.method public set(Lcom/mimikko/user/beans/models/UserEntity;Ljava/util/Date;)V
    .locals 0

    .line 382
    iput-object p2, p1, Lcom/mimikko/user/beans/models/UserEntity;->signintime:Ljava/util/Date;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 374
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    check-cast p2, Ljava/util/Date;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/UserEntity$22;->set(Lcom/mimikko/user/beans/models/UserEntity;Ljava/util/Date;)V

    return-void
.end method
