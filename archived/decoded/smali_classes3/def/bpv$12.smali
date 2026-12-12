.class Ldef/bpv$12;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->bE(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dEc:Ldef/bpv;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Object;)V
    .locals 0

    .line 113
    iput-object p1, p0, Ldef/bpv$12;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$12;->dEb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Ldef/bpv$12;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$12;->dEb:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/a;->bp(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
