.class final Lcom/mimikko/user/beans/models/ThemeInfoEntity$13;
.super Ljava/lang/Object;
.source "ThemeInfoEntity.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/ThemeInfoEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        "Lio/requery/proxy/i<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/i;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ")",
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ">;"
        }
    .end annotation

    .line 274
    invoke-static {p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->access$600(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 271
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$13;->apply(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/i;

    move-result-object p1

    return-object p1
.end method
