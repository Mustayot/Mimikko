.class Ldef/brh$15;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->h(Ljava/lang/Object;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;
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

.field final synthetic dEd:[Lio/requery/meta/a;

.field final synthetic dHr:Ldef/brh;


# direct methods
.method constructor <init>(Ldef/brh;Ljava/lang/Object;[Lio/requery/meta/a;)V
    .locals 0

    .line 108
    iput-object p1, p0, Ldef/brh$15;->dHr:Ldef/brh;

    iput-object p2, p0, Ldef/brh$15;->dEb:Ljava/lang/Object;

    iput-object p3, p0, Ldef/brh$15;->dEd:[Lio/requery/meta/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Ldef/brh$15;->dHr:Ldef/brh;

    invoke-static {v0}, Ldef/brh;->a(Ldef/brh;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brh$15;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Ldef/brh$15;->dEd:[Lio/requery/meta/a;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
