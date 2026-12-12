.class final Lcom/mimikko/user/beans/models/SignRecordEntity$10;
.super Ljava/lang/Object;
.source "SignRecordEntity.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/SignRecordEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "Lcom/mimikko/user/beans/models/SignRecordEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/user/beans/models/SignRecordEntity;
    .locals 1

    .line 180
    new-instance v0, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-direct {v0}, Lcom/mimikko/user/beans/models/SignRecordEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/mimikko/user/beans/models/SignRecordEntity$10;->get()Lcom/mimikko/user/beans/models/SignRecordEntity;

    move-result-object v0

    return-object v0
.end method
