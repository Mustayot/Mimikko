.class Ldef/brr$18;
.super Ljava/lang/Object;
.source "SingleEntityStoreFromBlocking.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brr;->cH(Ljava/lang/Object;)Lrx/Single;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dHx:Ldef/brr;


# direct methods
.method constructor <init>(Ldef/brr;Ljava/lang/Object;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ldef/brr$18;->dHx:Ldef/brr;

    iput-object p2, p0, Ldef/brr$18;->dEb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Ldef/brr$18;->dHx:Ldef/brr;

    invoke-static {v0}, Ldef/brr;->a(Ldef/brr;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brr$18;->dEb:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/a;->bq(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
