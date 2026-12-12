.class Ldef/bpv$11;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->c(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/util/concurrent/CompletionStage;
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
        "TK;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dEc:Ldef/bpv;

.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic dEg:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Iterable;Ljava/lang/Class;)V
    .locals 0

    .line 103
    iput-object p1, p0, Ldef/bpv$11;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$11;->dEe:Ljava/lang/Iterable;

    iput-object p3, p0, Ldef/bpv$11;->dEg:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aGn()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TK;>;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldef/bpv$11;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$11;->dEe:Ljava/lang/Iterable;

    iget-object v2, p0, Ldef/bpv$11;->dEg:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->a(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 103
    invoke-virtual {p0}, Ldef/bpv$11;->aGn()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
