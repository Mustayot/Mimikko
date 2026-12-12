.class public final Lkotlin/io/b$a;
.super Lkotlin/collections/r;
.source "IOStreams.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/io/b;->b(Ljava/io/BufferedInputStream;)Lkotlin/collections/r;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\t\u0010\u0012\u001a\u00020\u0004H\u0096\u0002J\u0008\u0010\t\u001a\u00020\u0013H\u0016J\u0008\u0010\u0014\u001a\u00020\u0015H\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008\u00a8\u0006\u0016"
    }
    aMD = {
        "kotlin/io/ByteStreamsKt$iterator$1",
        "Lkotlin/collections/ByteIterator;",
        "(Ljava/io/BufferedInputStream;)V",
        "finished",
        "",
        "getFinished",
        "()Z",
        "setFinished",
        "(Z)V",
        "nextByte",
        "",
        "getNextByte",
        "()I",
        "setNextByte",
        "(I)V",
        "nextPrepared",
        "getNextPrepared",
        "setNextPrepared",
        "hasNext",
        "",
        "prepareNext",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private boG:I

.field private dOJ:Z

.field final synthetic dOK:Ljava/io/BufferedInputStream;

.field private finished:Z


# direct methods
.method constructor <init>(Ljava/io/BufferedInputStream;)V
    .locals 0

    .line 11
    iput-object p1, p0, Lkotlin/io/b$a;->dOK:Ljava/io/BufferedInputStream;

    invoke-direct {p0}, Lkotlin/collections/r;-><init>()V

    const/4 p1, -0x1

    .line 13
    iput p1, p0, Lkotlin/io/b$a;->boG:I

    return-void
.end method

.method private final aOe()V
    .locals 3

    .line 20
    iget-boolean v0, p0, Lkotlin/io/b$a;->dOJ:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lkotlin/io/b$a;->finished:Z

    if-nez v0, :cond_1

    .line 21
    iget-object v0, p0, Lkotlin/io/b$a;->dOK:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    iput v0, p0, Lkotlin/io/b$a;->boG:I

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lkotlin/io/b$a;->dOJ:Z

    .line 23
    iget v1, p0, Lkotlin/io/b$a;->boG:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lkotlin/io/b$a;->finished:Z

    :cond_1
    return-void
.end method


# virtual methods
.method public final aOb()I
    .locals 1

    .line 13
    iget v0, p0, Lkotlin/io/b$a;->boG:I

    return v0
.end method

.method public final aOc()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lkotlin/io/b$a;->dOJ:Z

    return v0
.end method

.method public final aOd()Z
    .locals 1

    .line 17
    iget-boolean v0, p0, Lkotlin/io/b$a;->finished:Z

    return v0
.end method

.method public final gC(Z)V
    .locals 0

    .line 15
    iput-boolean p1, p0, Lkotlin/io/b$a;->dOJ:Z

    return-void
.end method

.method public final gD(Z)V
    .locals 0

    .line 17
    iput-boolean p1, p0, Lkotlin/io/b$a;->finished:Z

    return-void
.end method

.method public hasNext()Z
    .locals 1

    .line 28
    invoke-direct {p0}, Lkotlin/io/b$a;->aOe()V

    .line 29
    iget-boolean v0, p0, Lkotlin/io/b$a;->finished:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public nextByte()B
    .locals 2

    .line 33
    invoke-direct {p0}, Lkotlin/io/b$a;->aOe()V

    .line 34
    iget-boolean v0, p0, Lkotlin/io/b$a;->finished:Z

    if-nez v0, :cond_0

    .line 36
    iget v0, p0, Lkotlin/io/b$a;->boG:I

    int-to-byte v0, v0

    const/4 v1, 0x0

    .line 37
    iput-boolean v1, p0, Lkotlin/io/b$a;->dOJ:Z

    return v0

    .line 35
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Input stream is over."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public final ry(I)V
    .locals 0

    .line 13
    iput p1, p0, Lkotlin/io/b$a;->boG:I

    return-void
.end method
