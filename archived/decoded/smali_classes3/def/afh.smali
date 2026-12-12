.class public Ldef/afh;
.super Ldef/aeu;
.source "SLConfigDescriptor.java"


# annotations
.annotation runtime Ldef/aez;
    Nb = {
        0x6
    }
.end annotation


# instance fields
.field blE:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ldef/aeu;-><init>()V

    return-void
.end method


# virtual methods
.method public ML()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public MM()Ljava/nio/ByteBuffer;
    .locals 2

    const/4 v0, 0x3

    .line 81
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x6

    .line 82
    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    const/4 v1, 0x1

    .line 83
    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 84
    iget v1, p0, Ldef/afh;->blE:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    return-object v0
.end method

.method public Nr()I
    .locals 1

    .line 64
    iget v0, p0, Ldef/afh;->blE:I

    return v0
.end method

.method public V(Ljava/nio/ByteBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/afh;->blE:I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 102
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 106
    :cond_1
    check-cast p1, Ldef/afh;

    .line 108
    iget v2, p0, Ldef/afh;->blE:I

    iget p1, p1, Ldef/afh;->blE:I

    if-eq v2, p1, :cond_2

    return v1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method public gX(I)V
    .locals 0

    .line 68
    iput p1, p0, Ldef/afh;->blE:I

    return-void
.end method

.method public hashCode()I
    .locals 1

    .line 117
    iget v0, p0, Ldef/afh;->blE:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SLConfigDescriptor"

    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{predefined="

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/afh;->blE:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
