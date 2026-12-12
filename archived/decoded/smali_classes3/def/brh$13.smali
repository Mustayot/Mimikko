.class Ldef/brh$13;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->e(Ljava/lang/Iterable;Ljava/lang/Class;)Lreactor/core/publisher/Mono;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Iterable<",
        "TK;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic dEg:Ljava/lang/Class;

.field final synthetic dHr:Ldef/brh;


# direct methods
.method constructor <init>(Ldef/brh;Ljava/lang/Iterable;Ljava/lang/Class;)V
    .locals 0

    .line 88
    iput-object p1, p0, Ldef/brh$13;->dHr:Ldef/brh;

    iput-object p2, p0, Ldef/brh$13;->dEe:Ljava/lang/Iterable;

    iput-object p3, p0, Ldef/brh$13;->dEg:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aJq()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TK;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Ldef/brh$13;->dHr:Ldef/brh;

    invoke-static {v0}, Ldef/brh;->a(Ldef/brh;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brh$13;->dEe:Ljava/lang/Iterable;

    iget-object v2, p0, Ldef/brh$13;->dEg:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->a(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Ldef/brh$13;->aJq()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
