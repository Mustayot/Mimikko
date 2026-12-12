.class final Ldef/ahs;
.super Ldef/ait;
.source "AutoValue_ViewScrollChangeEvent.java"


# instance fields
.field private final bpr:I

.field private final bps:I

.field private final scrollX:I

.field private final scrollY:I

.field private final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;IIII)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ldef/ait;-><init>()V

    if-eqz p1, :cond_0

    .line 24
    iput-object p1, p0, Ldef/ahs;->view:Landroid/view/View;

    .line 25
    iput p2, p0, Ldef/ahs;->scrollX:I

    .line 26
    iput p3, p0, Ldef/ahs;->scrollY:I

    .line 27
    iput p4, p0, Ldef/ahs;->bpr:I

    .line 28
    iput p5, p0, Ldef/ahs;->bps:I

    return-void

    .line 22
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null view"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public OD()Landroid/view/View;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 34
    iget-object v0, p0, Ldef/ahs;->view:Landroid/view/View;

    return-object v0
.end method

.method public OO()I
    .locals 1

    .line 39
    iget v0, p0, Ldef/ahs;->scrollX:I

    return v0
.end method

.method public OP()I
    .locals 1

    .line 44
    iget v0, p0, Ldef/ahs;->scrollY:I

    return v0
.end method

.method public OQ()I
    .locals 1

    .line 49
    iget v0, p0, Ldef/ahs;->bpr:I

    return v0
.end method

.method public OR()I
    .locals 1

    .line 54
    iget v0, p0, Ldef/ahs;->bps:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 73
    :cond_0
    instance-of v1, p1, Ldef/ait;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 74
    check-cast p1, Ldef/ait;

    .line 75
    iget-object v1, p0, Ldef/ahs;->view:Landroid/view/View;

    invoke-virtual {p1}, Ldef/ait;->OD()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Ldef/ahs;->scrollX:I

    .line 76
    invoke-virtual {p1}, Ldef/ait;->OO()I

    move-result v3

    if-ne v1, v3, :cond_1

    iget v1, p0, Ldef/ahs;->scrollY:I

    .line 77
    invoke-virtual {p1}, Ldef/ait;->OP()I

    move-result v3

    if-ne v1, v3, :cond_1

    iget v1, p0, Ldef/ahs;->bpr:I

    .line 78
    invoke-virtual {p1}, Ldef/ait;->OQ()I

    move-result v3

    if-ne v1, v3, :cond_1

    iget v1, p0, Ldef/ahs;->bps:I

    .line 79
    invoke-virtual {p1}, Ldef/ait;->OR()I

    move-result p1

    if-ne v1, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 3

    .line 88
    iget-object v0, p0, Ldef/ahs;->view:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    .line 90
    iget v2, p0, Ldef/ahs;->scrollX:I

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    .line 92
    iget v2, p0, Ldef/ahs;->scrollY:I

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    .line 94
    iget v2, p0, Ldef/ahs;->bpr:I

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    .line 96
    iget v1, p0, Ldef/ahs;->bps:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewScrollChangeEvent{view="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/ahs;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", scrollX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ahs;->scrollX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", scrollY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ahs;->scrollY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oldScrollX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ahs;->bpr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oldScrollY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ahs;->bps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
