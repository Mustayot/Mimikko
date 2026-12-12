.class final Lcom/mimikko/servant/models/ServantActionEntity$26;
.super Ljava/lang/Object;
.source "ServantActionEntity.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantActionEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "Lcom/mimikko/servant/models/ServantActionEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 463
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/servant/models/ServantActionEntity;
    .locals 1

    .line 466
    new-instance v0, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantActionEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 463
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantActionEntity$26;->get()Lcom/mimikko/servant/models/ServantActionEntity;

    move-result-object v0

    return-object v0
.end method
