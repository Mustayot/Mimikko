.class public Ldef/gu;
.super Ldef/gs;
.source "FolderBadgeInfo.java"


# static fields
.field private static final RY:I


# instance fields
.field private RZ:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Ldef/gs;-><init>(Lcom/android/launcher3/util/u;)V

    return-void
.end method


# virtual methods
.method public b(Ldef/gs;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 39
    :cond_0
    iget v0, p0, Ldef/gu;->RZ:I

    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Ldef/gu;->RZ:I

    .line 40
    iget p1, p0, Ldef/gu;->RZ:I

    const/4 v0, 0x0

    const/16 v1, 0x3e7

    invoke-static {p1, v0, v1}, Lcom/android/launcher3/bf;->c(III)I

    move-result p1

    iput p1, p0, Ldef/gu;->RZ:I

    return-void
.end method

.method public c(Ldef/gs;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 48
    :cond_0
    iget v0, p0, Ldef/gu;->RZ:I

    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Ldef/gu;->RZ:I

    .line 49
    iget p1, p0, Ldef/gu;->RZ:I

    const/4 v0, 0x0

    const/16 v1, 0x3e7

    invoke-static {p1, v0, v1}, Lcom/android/launcher3/bf;->c(III)I

    move-result p1

    iput p1, p0, Ldef/gu;->RZ:I

    return-void
.end method

.method public hd()Z
    .locals 1

    .line 60
    iget v0, p0, Ldef/gu;->RZ:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public oH()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
