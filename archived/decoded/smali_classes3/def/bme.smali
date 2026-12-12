.class public Ldef/bme;
.super Ljava/lang/Object;
.source "UserInfoConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Lcom/mimikko/user/beans/UserInformation;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ldef/bme;->d(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {p0, p1}, Ldef/bme;->h(Lcom/mimikko/user/beans/UserInformation;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/user/beans/UserInformation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/user/beans/UserInformation;"
        }
    .end annotation

    .line 38
    :try_start_0
    invoke-static {p2, p1}, Lcom/mimikko/common/utils/g;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;
    :try_end_0
    .catch Lcom/google/gson/u; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 40
    invoke-virtual {p1}, Lcom/google/gson/u;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;"
        }
    .end annotation

    .line 17
    const-class v0, Lcom/mimikko/user/beans/UserInformation;

    return-object v0
.end method

.method public getPersistedSize()Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getPersistedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 22
    const-class v0, Ljava/lang/String;

    return-object v0
.end method

.method public h(Lcom/mimikko/user/beans/UserInformation;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-static {p1}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
