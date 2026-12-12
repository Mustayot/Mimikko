.class final Lkotlin/collections/o$ag;
.super Ldef/bzt;
.source "_Arrays.kt"

# interfaces
.implements Ldef/bxo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/collections/o;->S([F)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxo<",
        "Lkotlin/collections/af;",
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
        "Lkotlin/collections/FloatIterator;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic receiver$0:[F


# direct methods
.method constructor <init>([F)V
    .locals 0

    iput-object p1, p0, Lkotlin/collections/o$ag;->receiver$0:[F

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lkotlin/collections/o$ag;->invoke()Lkotlin/collections/af;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/collections/af;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 9400
    iget-object v0, p0, Lkotlin/collections/o$ag;->receiver$0:[F

    invoke-static {v0}, Ldef/byt;->ae([F)Lkotlin/collections/af;

    move-result-object v0

    return-object v0
.end method
