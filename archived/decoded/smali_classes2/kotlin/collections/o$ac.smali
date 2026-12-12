.class final Lkotlin/collections/o$ac;
.super Ldef/bzt;
.source "_Arrays.kt"

# interfaces
.implements Ldef/bxo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/collections/o;->aR([B)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxo<",
        "Lkotlin/collections/r;",
        ">;"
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/collections/ByteIterator;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic receiver$0:[B


# direct methods
.method constructor <init>([B)V
    .locals 0

    iput-object p1, p0, Lkotlin/collections/o$ac;->receiver$0:[B

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lkotlin/collections/o$ac;->invoke()Lkotlin/collections/r;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/collections/r;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 9372
    iget-object v0, p0, Lkotlin/collections/o$ac;->receiver$0:[B

    invoke-static {v0}, Ldef/byt;->be([B)Lkotlin/collections/r;

    move-result-object v0

    return-object v0
.end method
