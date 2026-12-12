.class final Lkotlin/collections/ba;
.super Lkotlin/collections/d;
.source "SlidingWindow.kt"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lkotlin/collections/d<",
        "TT;>;",
        "Ljava/util/RandomAccess;"
    }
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
        "\u0000>\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u0000\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010(\n\u0002\u0008\u000c\u0008\u0002\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u0008\u0012\u0004\u0012\u0002H\u00010\u00022\u00060\u0003j\u0002`\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\u0013\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00028\u0000\u00a2\u0006\u0002\u0010\u0016J\u0016\u0010\u0017\u001a\u00028\u00002\u0006\u0010\u0018\u001a\u00020\u0006H\u0096\u0002\u00a2\u0006\u0002\u0010\u0019J\u0006\u0010\u001a\u001a\u00020\u001bJ\u000f\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u001dH\u0096\u0002J\u000e\u0010\u001e\u001a\u00020\u00142\u0006\u0010\u001f\u001a\u00020\u0006J\u0015\u0010 \u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\tH\u0014\u00a2\u0006\u0002\u0010!J\'\u0010 \u001a\u0008\u0012\u0004\u0012\u0002H\u00010\t\"\u0004\u0008\u0001\u0010\u00012\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\tH\u0015\u00a2\u0006\u0002\u0010#J9\u0010$\u001a\u00020\u0014\"\u0004\u0008\u0001\u0010\u0001*\u0008\u0012\u0004\u0012\u0002H\u00010\t2\u0006\u0010\u0015\u001a\u0002H\u00012\u0008\u0008\u0002\u0010%\u001a\u00020\u00062\u0008\u0008\u0002\u0010&\u001a\u00020\u0006H\u0002\u00a2\u0006\u0002\u0010\'J\u0015\u0010(\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\u001f\u001a\u00020\u0006H\u0083\u0008R\u0018\u0010\u0008\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR$\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u0006@RX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\r\"\u0004\u0008\u0011\u0010\u0007R\u000e\u0010\u0012\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    aMD = {
        "Lkotlin/collections/RingBuffer;",
        "T",
        "Lkotlin/collections/AbstractList;",
        "Ljava/util/RandomAccess;",
        "Lkotlin/collections/RandomAccess;",
        "capacity",
        "",
        "(I)V",
        "buffer",
        "",
        "",
        "[Ljava/lang/Object;",
        "getCapacity",
        "()I",
        "<set-?>",
        "size",
        "getSize",
        "setSize",
        "startIndex",
        "add",
        "",
        "element",
        "(Ljava/lang/Object;)V",
        "get",
        "index",
        "(I)Ljava/lang/Object;",
        "isFull",
        "",
        "iterator",
        "",
        "removeFirst",
        "n",
        "toArray",
        "()[Ljava/lang/Object;",
        "array",
        "([Ljava/lang/Object;)[Ljava/lang/Object;",
        "fill",
        "fromIndex",
        "toIndex",
        "([Ljava/lang/Object;Ljava/lang/Object;II)V",
        "forward",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final capacity:I

.field private final dNQ:[Ljava/lang/Object;

.field private dNR:I

.field private size:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 99
    invoke-direct {p0}, Lkotlin/collections/d;-><init>()V

    iput p1, p0, Lkotlin/collections/ba;->capacity:I

    .line 101
    iget p1, p0, Lkotlin/collections/ba;->capacity:I

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 104
    iget p1, p0, Lkotlin/collections/ba;->capacity:I

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    return-void

    .line 101
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ring buffer capacity should not be negative but it is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lkotlin/collections/ba;->capacity:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public static final synthetic a(Lkotlin/collections/ba;II)I
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2}, Lkotlin/collections/ba;->ct(II)I

    move-result p0

    return p0
.end method

.method public static final synthetic a(Lkotlin/collections/ba;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lkotlin/collections/ba;->setSize(I)V

    return-void
.end method

.method static synthetic a(Lkotlin/collections/ba;[Ljava/lang/Object;Ljava/lang/Object;IIILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    .line 205
    array-length p4, p1

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lkotlin/collections/ba;->b([Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

.method public static final synthetic a(Lkotlin/collections/ba;)[Ljava/lang/Object;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 99
    iget-object p0, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    return-object p0
.end method

.method public static final synthetic b(Lkotlin/collections/ba;)I
    .locals 0

    .line 99
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result p0

    return p0
.end method

.method public static final synthetic b(Lkotlin/collections/ba;I)V
    .locals 0

    .line 99
    iput p1, p0, Lkotlin/collections/ba;->dNR:I

    return-void
.end method

.method private final b([Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0
    .param p1    # [Ljava/lang/Object;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;TT;II)V"
        }
    .end annotation

    :goto_0
    if-ge p3, p4, :cond_0

    .line 207
    aput-object p2, p1, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static final synthetic c(Lkotlin/collections/ba;)I
    .locals 0

    .line 99
    iget p0, p0, Lkotlin/collections/ba;->dNR:I

    return p0
.end method

.method private final ct(II)I
    .locals 0

    add-int/2addr p1, p2

    .line 202
    invoke-virtual {p0}, Lkotlin/collections/ba;->getCapacity()I

    move-result p2

    rem-int/2addr p1, p2

    return p1
.end method

.method private setSize(I)V
    .locals 0

    .line 107
    iput p1, p0, Lkotlin/collections/ba;->size:I

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lkotlin/collections/ba;->isFull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 173
    iget-object v0, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    iget v1, p0, Lkotlin/collections/ba;->dNR:I

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v2

    add-int/2addr v1, v2

    .line 212
    invoke-virtual {p0}, Lkotlin/collections/ba;->getCapacity()I

    move-result v2

    rem-int/2addr v1, v2

    aput-object p1, v0, v1

    .line 174
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/collections/ba;->setSize(I)V

    return-void

    .line 170
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ring buffer is full"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 111
    sget-object v0, Lkotlin/collections/d;->dNn:Lkotlin/collections/d$a;

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lkotlin/collections/d$a;->cr(II)V

    .line 113
    iget-object v0, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    iget v1, p0, Lkotlin/collections/ba;->dNR:I

    add-int/2addr v1, p1

    .line 211
    invoke-virtual {p0}, Lkotlin/collections/ba;->getCapacity()I

    move-result p1

    rem-int/2addr v1, p1

    aget-object p1, v0, v1

    return-object p1
.end method

.method public final getCapacity()I
    .locals 1

    .line 99
    iget v0, p0, Lkotlin/collections/ba;->capacity:I

    return v0
.end method

.method public getSize()I
    .locals 1

    .line 107
    iget v0, p0, Lkotlin/collections/ba;->size:I

    return v0
.end method

.method public final isFull()Z
    .locals 2

    .line 116
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    iget v1, p0, Lkotlin/collections/ba;->capacity:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 118
    new-instance v0, Lkotlin/collections/ba$a;

    invoke-direct {v0, p0}, Lkotlin/collections/ba$a;-><init>(Lkotlin/collections/ba;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public final rx(I)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_5

    .line 182
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v2

    if-gt p1, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_4

    if-lez p1, :cond_3

    .line 185
    iget v0, p0, Lkotlin/collections/ba;->dNR:I

    add-int v2, v0, p1

    .line 213
    invoke-virtual {p0}, Lkotlin/collections/ba;->getCapacity()I

    move-result v3

    rem-int/2addr v2, v3

    const/4 v3, 0x0

    if-le v0, v2, :cond_2

    .line 189
    iget-object v4, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    iget v5, p0, Lkotlin/collections/ba;->capacity:I

    invoke-direct {p0, v4, v3, v0, v5}, Lkotlin/collections/ba;->b([Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 190
    iget-object v0, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    invoke-direct {p0, v0, v3, v1, v2}, Lkotlin/collections/ba;->b([Ljava/lang/Object;Ljava/lang/Object;II)V

    goto :goto_2

    .line 192
    :cond_2
    iget-object v1, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    invoke-direct {p0, v1, v3, v0, v2}, Lkotlin/collections/ba;->b([Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 195
    :goto_2
    iput v2, p0, Lkotlin/collections/ba;->dNR:I

    .line 196
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-direct {p0, v0}, Lkotlin/collections/ba;->setSize(I)V

    :cond_3
    return-void

    .line 182
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "n shouldn\'t be greater than the buffer size: n = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", size = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0

    .line 181
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "n shouldn\'t be negative but it is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 162
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lkotlin/collections/ba;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 5
    .param p1    # [Ljava/lang/Object;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "array"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    array-length v0, p1

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "java.util.Arrays.copyOf(this, newSize)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    :cond_0
    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    .line 142
    iget v1, p0, Lkotlin/collections/ba;->dNR:I

    const/4 v2, 0x0

    move v3, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 144
    iget v4, p0, Lkotlin/collections/ba;->capacity:I

    if-ge v3, v4, :cond_1

    .line 145
    iget-object v4, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    aget-object v4, v4, v3

    aput-object v4, p1, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ge v1, v0, :cond_2

    .line 152
    iget-object v3, p0, Lkotlin/collections/ba;->dNQ:[Ljava/lang/Object;

    aget-object v3, v3, v2

    aput-object v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 156
    :cond_2
    array-length v0, p1

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v1

    if-le v0, v1, :cond_3

    invoke-virtual {p0}, Lkotlin/collections/ba;->size()I

    move-result v0

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_3
    if-eqz p1, :cond_4

    return-object p1

    .line 158
    :cond_4
    new-instance p1, Lkotlin/an;

    const-string v0, "null cannot be cast to non-null type kotlin.Array<T>"

    invoke-direct {p1, v0}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
.end method
