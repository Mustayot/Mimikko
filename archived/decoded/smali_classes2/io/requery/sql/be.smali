.class Lio/requery/sql/be;
.super Ljava/lang/Object;
.source "SelectOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/element/l<",
        "Lio/requery/query/aj<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field private final dJE:Lio/requery/sql/bb;

.field private final dJh:Lio/requery/sql/ay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/ay<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Lio/requery/sql/ay;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Lio/requery/sql/ay<",
            "TE;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lio/requery/sql/be;->dJE:Lio/requery/sql/bb;

    .line 35
    iput-object p2, p0, Lio/requery/sql/be;->dJh:Lio/requery/sql/ay;

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lio/requery/sql/be;->d(Lio/requery/query/element/k;)Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public d(Lio/requery/query/element/k;)Lio/requery/query/aj;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "Lio/requery/query/aj<",
            "TE;>;>;)",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 40
    new-instance v0, Lio/requery/sql/bf;

    iget-object v1, p0, Lio/requery/sql/be;->dJE:Lio/requery/sql/bb;

    iget-object v2, p0, Lio/requery/sql/be;->dJh:Lio/requery/sql/ay;

    invoke-direct {v0, v1, p1, v2}, Lio/requery/sql/bf;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/ay;)V

    return-object v0
.end method
