.class Lio/requery/sql/bd;
.super Ljava/lang/Object;
.source "SelectCountOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/query/element/l<",
        "Lio/requery/query/an<",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final dJE:Lio/requery/sql/bb;

.field private final dJY:Lio/requery/sql/bp;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lio/requery/sql/bd;->dJE:Lio/requery/sql/bb;

    .line 33
    new-instance v0, Lio/requery/sql/bp;

    invoke-direct {v0, p1}, Lio/requery/sql/bp;-><init>(Lio/requery/sql/bb;)V

    iput-object v0, p0, Lio/requery/sql/bd;->dJY:Lio/requery/sql/bp;

    return-void
.end method

.method static synthetic a(Lio/requery/sql/bd;)Lio/requery/sql/bb;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/requery/sql/bd;->dJE:Lio/requery/sql/bb;

    return-object p0
.end method

.method static synthetic b(Lio/requery/sql/bd;)Lio/requery/sql/bp;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/requery/sql/bd;->dJY:Lio/requery/sql/bp;

    return-object p0
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lio/requery/sql/bd;->c(Lio/requery/query/element/k;)Lio/requery/query/an;

    move-result-object p1

    return-object p1
.end method

.method public c(Lio/requery/query/element/k;)Lio/requery/query/an;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Lio/requery/sql/bd$1;

    iget-object v1, p0, Lio/requery/sql/bd;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->aJW()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lio/requery/sql/bd$1;-><init>(Lio/requery/sql/bd;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V

    return-object v0
.end method
