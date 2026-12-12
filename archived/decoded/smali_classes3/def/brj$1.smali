.class Ldef/brj$1;
.super Ljava/lang/Object;
.source "ReactorResult.java"

# interfaces
.implements Ldef/ckf;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brj;->aJr()Lreactor/core/publisher/Flux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ckf<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dHs:Ldef/brj;


# direct methods
.method constructor <init>(Ldef/brj;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ldef/brj$1;->dHs:Ldef/brj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public subscribe(Ldef/ckg;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ckg<",
            "-TE;>;)V"
        }
    .end annotation

    .line 51
    new-instance v0, Ldef/bqz;

    iget-object v1, p0, Ldef/brj$1;->dHs:Ldef/brj;

    invoke-direct {v0, v1, p1}, Ldef/bqz;-><init>(Lio/requery/query/aj;Ldef/ckg;)V

    invoke-interface {p1, v0}, Ldef/ckg;->onSubscribe(Ldef/ckh;)V

    return-void
.end method
