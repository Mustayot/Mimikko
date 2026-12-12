.class Ldef/bpv$7;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->p(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dEc:Ldef/bpv;

.field final synthetic dEe:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Iterable;)V
    .locals 0

    .line 216
    iput-object p1, p0, Ldef/bpv$7;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$7;->dEe:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 219
    iget-object v0, p0, Ldef/bpv$7;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$7;->dEe:Ljava/lang/Iterable;

    invoke-interface {v0, v1}, Lio/requery/a;->h(Ljava/lang/Iterable;)Ljava/lang/Void;

    return-void
.end method
