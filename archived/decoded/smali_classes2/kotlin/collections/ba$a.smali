.class public final Lkotlin/collections/ba$a;
.super Lkotlin/collections/b;
.source "SlidingWindow.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/collections/ba;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/collections/b<",
        "TT;>;"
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
        "\u0000\u001b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0006\u001a\u00020\u0007H\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    aMD = {
        "kotlin/collections/RingBuffer$iterator$1",
        "Lkotlin/collections/AbstractIterator;",
        "(Lkotlin/collections/RingBuffer;)V",
        "count",
        "",
        "index",
        "computeNext",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private count:I

.field final synthetic dNS:Lkotlin/collections/ba;

.field private index:I


# direct methods
.method constructor <init>(Lkotlin/collections/ba;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lkotlin/collections/ba$a;->dNS:Lkotlin/collections/ba;

    invoke-direct {p0}, Lkotlin/collections/b;-><init>()V

    .line 119
    invoke-virtual {p1}, Lkotlin/collections/ba;->size()I

    move-result v0

    iput v0, p0, Lkotlin/collections/ba$a;->count:I

    .line 120
    invoke-static {p1}, Lkotlin/collections/ba;->c(Lkotlin/collections/ba;)I

    move-result p1

    iput p1, p0, Lkotlin/collections/ba$a;->index:I

    return-void
.end method


# virtual methods
.method protected aNe()V
    .locals 2

    .line 123
    iget v0, p0, Lkotlin/collections/ba$a;->count:I

    if-nez v0, :cond_0

    .line 124
    invoke-virtual {p0}, Lkotlin/collections/ba$a;->done()V

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lkotlin/collections/ba$a;->dNS:Lkotlin/collections/ba;

    invoke-static {v0}, Lkotlin/collections/ba;->a(Lkotlin/collections/ba;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lkotlin/collections/ba$a;->index:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lkotlin/collections/ba$a;->cR(Ljava/lang/Object;)V

    .line 128
    iget-object v0, p0, Lkotlin/collections/ba$a;->dNS:Lkotlin/collections/ba;

    iget v1, p0, Lkotlin/collections/ba$a;->index:I

    add-int/lit8 v1, v1, 0x1

    .line 211
    invoke-virtual {v0}, Lkotlin/collections/ba;->getCapacity()I

    move-result v0

    rem-int/2addr v1, v0

    iput v1, p0, Lkotlin/collections/ba$a;->index:I

    .line 129
    iget v0, p0, Lkotlin/collections/ba$a;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkotlin/collections/ba$a;->count:I

    :goto_0
    return-void
.end method
