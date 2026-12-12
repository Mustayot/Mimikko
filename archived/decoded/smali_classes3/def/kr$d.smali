.class abstract Ldef/kr$d;
.super Ljava/lang/Object;
.source "SpinedBuffer.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "T_ARR:",
        "Ljava/lang/Object;",
        "T_CONS:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final asm:I

.field asn:I

.field aso:I

.field asp:[J

.field asq:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT_ARR;"
        }
    .end annotation
.end field

.field asr:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT_ARR;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 83
    iput v0, p0, Ldef/kr$d;->asm:I

    .line 84
    iget v0, p0, Ldef/kr$d;->asm:I

    const/4 v1, 0x1

    shl-int v0, v1, v0

    invoke-virtual {p0, v0}, Ldef/kr$d;->bY(I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(I)V
    .locals 3

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_0

    const/4 v0, 0x4

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    .line 78
    invoke-static {p1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p1

    rsub-int/lit8 p1, p1, 0x20

    .line 77
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ldef/kr$d;->asm:I

    .line 79
    iget p1, p0, Ldef/kr$d;->asm:I

    shl-int p1, v1, p1

    invoke-virtual {p0, p1}, Ldef/kr$d;->bY(I)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    return-void

    .line 75
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal Capacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private vr()V
    .locals 3

    .line 129
    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    if-nez v0, :cond_0

    const/16 v0, 0x8

    .line 130
    invoke-virtual {p0, v0}, Ldef/kr$d;->bZ(I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    .line 131
    new-array v0, v0, [J

    iput-object v0, p0, Ldef/kr$d;->asp:[J

    .line 132
    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    aput-object v2, v0, v1

    :cond_0
    return-void
.end method


# virtual methods
.method final V(J)V
    .locals 9

    .line 137
    invoke-virtual {p0}, Ldef/kr$d;->vq()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    .line 139
    invoke-direct {p0}, Ldef/kr$d;->vr()V

    .line 140
    iget v2, p0, Ldef/kr$d;->aso:I

    :goto_0
    add-int/lit8 v2, v2, 0x1

    cmp-long v3, p1, v0

    if-lez v3, :cond_1

    .line 141
    iget-object v3, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    array-length v3, v3

    if-lt v2, v3, :cond_0

    .line 142
    iget-object v3, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    array-length v3, v3

    mul-int/lit8 v3, v3, 0x2

    .line 143
    iget-object v4, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    .line 144
    iget-object v4, p0, Ldef/kr$d;->asp:[J

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    iput-object v3, p0, Ldef/kr$d;->asp:[J

    .line 146
    :cond_0
    invoke-virtual {p0, v2}, Ldef/kr$d;->ce(I)I

    move-result v3

    .line 147
    iget-object v4, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    invoke-virtual {p0, v3}, Ldef/kr$d;->bY(I)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v4, v2

    .line 148
    iget-object v4, p0, Ldef/kr$d;->asp:[J

    iget-object v5, p0, Ldef/kr$d;->asp:[J

    add-int/lit8 v6, v2, -0x1

    aget-wide v7, v5, v6

    iget-object v5, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v5, v5, v6

    invoke-virtual {p0, v5}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v7, v5

    aput-wide v7, v4, v2

    int-to-long v3, v3

    add-long/2addr v0, v3

    goto :goto_0

    :cond_1
    return-void
.end method

.method W(J)I
    .locals 6

    .line 159
    iget v0, p0, Ldef/kr$d;->aso:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 160
    iget v0, p0, Ldef/kr$d;->asn:I

    int-to-long v2, v0

    cmp-long v0, p1, v2

    if-gez v0, :cond_0

    return v1

    .line 163
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 166
    :cond_1
    invoke-virtual {p0}, Ldef/kr$d;->count()J

    move-result-wide v2

    cmp-long v0, p1, v2

    if-gez v0, :cond_4

    .line 169
    :goto_0
    iget v0, p0, Ldef/kr$d;->aso:I

    if-gt v1, v0, :cond_3

    .line 170
    iget-object v0, p0, Ldef/kr$d;->asp:[J

    aget-wide v2, v0, v1

    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    cmp-long v0, p1, v2

    if-gez v0, :cond_2

    return v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 173
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_4
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method b(Ljava/lang/Object;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT_ARR;I)V"
        }
    .end annotation

    int-to-long v0, p2

    .line 178
    invoke-virtual {p0}, Ldef/kr$d;->count()J

    move-result-wide v2

    add-long/2addr v2, v0

    .line 179
    invoke-virtual {p0, p1}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-gtz v6, :cond_3

    cmp-long v4, v2, v0

    if-ltz v4, :cond_3

    .line 183
    iget v0, p0, Ldef/kr$d;->aso:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 184
    iget-object v0, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    iget v2, p0, Ldef/kr$d;->asn:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_0
    move v0, p2

    const/4 p2, 0x0

    .line 187
    :goto_0
    iget v2, p0, Ldef/kr$d;->aso:I

    if-ge p2, v2, :cond_1

    .line 188
    iget-object v2, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v2, v2, p2

    iget-object v3, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v3, v3, p2

    invoke-virtual {p0, v3}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v2, v1, p1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 189
    iget-object v2, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v2, v2, p2

    invoke-virtual {p0, v2}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 191
    :cond_1
    iget p2, p0, Ldef/kr$d;->asn:I

    if-lez p2, :cond_2

    .line 192
    iget-object p2, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    iget v2, p0, Ldef/kr$d;->asn:I

    invoke-static {p2, v1, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2
    :goto_1
    return-void

    .line 180
    :cond_3
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "does not fit"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract bY(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT_ARR;"
        }
    .end annotation
.end method

.method protected abstract bZ(I)[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)[TT_ARR;"
        }
    .end annotation
.end method

.method ce(I)I
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    iget v1, p0, Ldef/kr$d;->asm:I

    add-int/2addr v1, p1

    sub-int/2addr v1, v0

    const/16 p1, 0x1e

    .line 118
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_1

    .line 116
    :cond_1
    :goto_0
    iget p1, p0, Ldef/kr$d;->asm:I

    :goto_1
    shl-int p1, v0, p1

    return p1
.end method

.method public clear()V
    .locals 2

    .line 221
    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    aget-object v0, v0, v1

    iput-object v0, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    .line 224
    iput-object v0, p0, Ldef/kr$d;->asp:[J

    .line 226
    :cond_0
    iput v1, p0, Ldef/kr$d;->asn:I

    .line 227
    iput v1, p0, Ldef/kr$d;->aso:I

    return-void
.end method

.method public count()J
    .locals 5

    .line 107
    iget v0, p0, Ldef/kr$d;->aso:I

    if-nez v0, :cond_0

    iget v0, p0, Ldef/kr$d;->asn:I

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/kr$d;->asp:[J

    iget v1, p0, Ldef/kr$d;->aso:I

    aget-wide v1, v0, v1

    iget v0, p0, Ldef/kr$d;->asn:I

    int-to-long v3, v0

    add-long/2addr v1, v3

    move-wide v0, v1

    :goto_0
    return-wide v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 100
    iget v0, p0, Ldef/kr$d;->aso:I

    if-nez v0, :cond_0

    iget v0, p0, Ldef/kr$d;->asn:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation
.end method

.method vq()J
    .locals 5

    .line 123
    iget v0, p0, Ldef/kr$d;->aso:I

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    .line 124
    invoke-virtual {p0, v0}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/kr$d;->asp:[J

    iget v1, p0, Ldef/kr$d;->aso:I

    aget-wide v1, v0, v1

    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    iget v3, p0, Ldef/kr$d;->aso:I

    aget-object v0, v0, v3

    .line 125
    invoke-virtual {p0, v0}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v0

    int-to-long v3, v0

    add-long/2addr v1, v3

    move-wide v0, v1

    :goto_0
    return-wide v0
.end method

.method vs()V
    .locals 4

    .line 155
    invoke-virtual {p0}, Ldef/kr$d;->vq()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ldef/kr$d;->V(J)V

    return-void
.end method

.method public vt()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT_ARR;"
        }
    .end annotation

    .line 197
    invoke-virtual {p0}, Ldef/kr$d;->count()J

    move-result-wide v0

    .line 199
    invoke-static {v0, v1}, Ldef/kn;->R(J)V

    long-to-int v0, v0

    .line 201
    invoke-virtual {p0, v0}, Ldef/kr$d;->bY(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 202
    invoke-virtual {p0, v0, v1}, Ldef/kr$d;->b(Ljava/lang/Object;I)V

    return-object v0
.end method

.method vu()V
    .locals 2

    .line 207
    iget v0, p0, Ldef/kr$d;->asn:I

    iget-object v1, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    invoke-virtual {p0, v1}, Ldef/kr$d;->w(Ljava/lang/Object;)I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 208
    invoke-direct {p0}, Ldef/kr$d;->vr()V

    .line 209
    iget v0, p0, Ldef/kr$d;->aso:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    iget v1, p0, Ldef/kr$d;->aso:I

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    if-nez v0, :cond_1

    .line 210
    :cond_0
    invoke-virtual {p0}, Ldef/kr$d;->vs()V

    :cond_1
    const/4 v0, 0x0

    .line 211
    iput v0, p0, Ldef/kr$d;->asn:I

    .line 212
    iget v0, p0, Ldef/kr$d;->aso:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/kr$d;->aso:I

    .line 213
    iget-object v0, p0, Ldef/kr$d;->asr:[Ljava/lang/Object;

    iget v1, p0, Ldef/kr$d;->aso:I

    aget-object v0, v0, v1

    iput-object v0, p0, Ldef/kr$d;->asq:Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method protected abstract w(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT_ARR;)I"
        }
    .end annotation
.end method
