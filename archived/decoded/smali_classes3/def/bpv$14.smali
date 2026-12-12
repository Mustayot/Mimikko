.class Ldef/bpv$14;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->n(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Ljava/lang/Iterable<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dEc:Ldef/bpv;

.field final synthetic dEe:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Iterable;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ldef/bpv$14;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$14;->dEe:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aGn()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Ldef/bpv$14;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$14;->dEe:Ljava/lang/Iterable;

    invoke-interface {v0, v1}, Lio/requery/a;->f(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 134
    invoke-virtual {p0}, Ldef/bpv$14;->aGn()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
