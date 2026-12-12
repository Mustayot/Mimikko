.class Ldef/bpv$8;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->h(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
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
.field final synthetic aXV:Ljava/lang/Class;

.field final synthetic dEc:Ldef/bpv;

.field final synthetic dEf:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0

    .line 226
    iput-object p1, p0, Ldef/bpv$8;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$8;->aXV:Ljava/lang/Class;

    iput-object p3, p0, Ldef/bpv$8;->dEf:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 229
    iget-object v0, p0, Ldef/bpv$8;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$8;->aXV:Ljava/lang/Class;

    iget-object v2, p0, Ldef/bpv$8;->dEf:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
