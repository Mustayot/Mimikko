.class final Lcom/mimikko/servant/models/ServantEntity$16;
.super Ljava/lang/Object;
.source "ServantEntity.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/models/ServantEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "Lcom/mimikko/servant/models/ServantEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/servant/models/ServantEntity;
    .locals 1

    .line 273
    new-instance v0, Lcom/mimikko/servant/models/ServantEntity;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 270
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantEntity$16;->get()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v0

    return-object v0
.end method
