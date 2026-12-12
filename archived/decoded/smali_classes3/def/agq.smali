.class public Ldef/agq;
.super Ljava/lang/Object;
.source "BitstreamWriter.java"


# instance fields
.field private final boK:Ljava/io/OutputStream;

.field private boL:[I

.field private boM:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    .line 36
    new-array v0, v0, [I

    iput-object v0, p0, Ldef/agq;->boL:[I

    .line 40
    iput-object p1, p0, Ldef/agq;->boK:Ljava/io/OutputStream;

    return-void
.end method

.method private Ou()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Ldef/agq;->boL:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v1, 0x7

    shl-int/2addr v0, v1

    iget-object v2, p0, Ldef/agq;->boL:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    const/4 v4, 0x6

    shl-int/2addr v2, v4

    or-int/2addr v0, v2

    iget-object v2, p0, Ldef/agq;->boL:[I

    const/4 v5, 0x2

    aget v2, v2, v5

    const/4 v6, 0x5

    shl-int/2addr v2, v6

    or-int/2addr v0, v2

    .line 58
    iget-object v2, p0, Ldef/agq;->boL:[I

    const/4 v7, 0x3

    aget v2, v2, v7

    const/4 v8, 0x4

    shl-int/2addr v2, v8

    or-int/2addr v0, v2

    iget-object v2, p0, Ldef/agq;->boL:[I

    aget v2, v2, v8

    shl-int/2addr v2, v7

    or-int/2addr v0, v2

    iget-object v2, p0, Ldef/agq;->boL:[I

    aget v2, v2, v6

    shl-int/2addr v2, v5

    or-int/2addr v0, v2

    .line 59
    iget-object v2, p0, Ldef/agq;->boL:[I

    aget v2, v2, v4

    shl-int/2addr v2, v3

    or-int/2addr v0, v2

    iget-object v2, p0, Ldef/agq;->boL:[I

    aget v1, v2, v1

    or-int/2addr v0, v1

    .line 60
    iget-object v1, p0, Ldef/agq;->boK:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method


# virtual methods
.method public Ov()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget v0, p0, Ldef/agq;->boM:I

    rsub-int/lit8 v0, v0, 0x8

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v1, v2, v0}, Ldef/agq;->h(JI)V

    return-void
.end method

.method public flush()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget v0, p0, Ldef/agq;->boM:I

    :goto_0
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 52
    iput v2, p0, Ldef/agq;->boM:I

    .line 53
    invoke-direct {p0}, Ldef/agq;->Ou()V

    return-void

    .line 50
    :cond_0
    iget-object v1, p0, Ldef/agq;->boL:[I

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public h(JI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-lt v0, p3, :cond_0

    return-void

    :cond_0
    sub-int v1, p3, v0

    add-int/lit8 v1, v1, -0x1

    shr-long v1, p1, v1

    long-to-int v1, v1

    and-int/lit8 v1, v1, 0x1

    .line 85
    invoke-virtual {p0, v1}, Ldef/agq;->ho(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public ho(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-static {p1}, Ldef/age;->print(I)V

    .line 70
    iget v0, p0, Ldef/agq;->boM:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Ldef/agq;->boM:I

    .line 72
    invoke-direct {p0}, Ldef/agq;->Ou()V

    .line 74
    :cond_0
    iget-object v0, p0, Ldef/agq;->boL:[I

    iget v1, p0, Ldef/agq;->boM:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/agq;->boM:I

    aput p1, v0, v1

    return-void
.end method

.method public writeByte(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Ldef/agq;->boK:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method
