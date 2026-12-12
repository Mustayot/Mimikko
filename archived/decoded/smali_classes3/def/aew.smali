.class public Ldef/aew;
.super Ljava/lang/Object;
.source "BitWriterBuffer.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private aFQ:Ljava/nio/ByteBuffer;

.field bkV:I

.field position:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Ldef/aew;->position:I

    .line 12
    iput-object p1, p0, Ldef/aew;->aFQ:Ljava/nio/ByteBuffer;

    .line 13
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    iput p1, p0, Ldef/aew;->bkV:I

    return-void
.end method


# virtual methods
.method public aS(II)V
    .locals 5

    .line 20
    iget v0, p0, Ldef/aew;->position:I

    rem-int/lit8 v0, v0, 0x8

    rsub-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    if-gt p2, v0, :cond_2

    .line 22
    iget-object v2, p0, Ldef/aew;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Ldef/aew;->bkV:I

    iget v4, p0, Ldef/aew;->position:I

    div-int/lit8 v4, v4, 0x8

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-gez v2, :cond_0

    add-int/lit16 v2, v2, 0x100

    :cond_0
    sub-int/2addr v0, p2

    shl-int/2addr p1, v0

    add-int/2addr v2, p1

    .line 25
    iget-object p1, p0, Ldef/aew;->aFQ:Ljava/nio/ByteBuffer;

    iget v0, p0, Ldef/aew;->bkV:I

    iget v3, p0, Ldef/aew;->position:I

    div-int/lit8 v3, v3, 0x8

    add-int/2addr v0, v3

    const/16 v3, 0x7f

    if-le v2, v3, :cond_1

    add-int/lit16 v2, v2, -0x100

    :cond_1
    int-to-byte v2, v2

    invoke-virtual {p1, v0, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 26
    iget p1, p0, Ldef/aew;->position:I

    add-int/2addr p1, p2

    iput p1, p0, Ldef/aew;->position:I

    goto :goto_0

    :cond_2
    sub-int/2addr p2, v0

    shr-int v2, p1, p2

    .line 29
    invoke-virtual {p0, v2, v0}, Ldef/aew;->aS(II)V

    shl-int v0, v1, p2

    sub-int/2addr v0, v1

    and-int/2addr p1, v0

    .line 30
    invoke-virtual {p0, p1, p2}, Ldef/aew;->aS(II)V

    .line 32
    :goto_0
    iget-object p1, p0, Ldef/aew;->aFQ:Ljava/nio/ByteBuffer;

    iget p2, p0, Ldef/aew;->bkV:I

    iget v0, p0, Ldef/aew;->position:I

    div-int/lit8 v0, v0, 0x8

    add-int/2addr p2, v0

    iget v0, p0, Ldef/aew;->position:I

    rem-int/lit8 v0, v0, 0x8

    if-lez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method
