.class final Lcom/mimikko/user/beans/models/ThemeInfoEntity$14;
.super Ljava/lang/Object;
.source "ThemeInfoEntity.java"

# interfaces
.implements Ldef/btu;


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
        "Ldef/btu<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/user/beans/models/ThemeInfoEntity;
    .locals 1

    .line 268
    new-instance v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-direct {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 265
    invoke-virtual {p0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$14;->get()Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    move-result-object v0

    return-object v0
.end method
