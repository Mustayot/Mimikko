.class Lio/requery/sql/av$1;
.super Ljava/lang/Object;
.source "QueryBuilder.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/av;->I(Ljava/lang/Iterable;)Lio/requery/sql/av;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/av$a<",
        "Lio/requery/meta/r<",
        "*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dJL:Lio/requery/sql/av;


# direct methods
.method constructor <init>(Lio/requery/sql/av;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lio/requery/sql/av$1;->dJL:Lio/requery/sql/av;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/r<",
            "*>;)V"
        }
    .end annotation

    .line 140
    iget-object p1, p0, Lio/requery/sql/av$1;->dJL:Lio/requery/sql/av;

    invoke-interface {p2}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 137
    check-cast p2, Lio/requery/meta/r;

    invoke-virtual {p0, p1, p2}, Lio/requery/sql/av$1;->a(Lio/requery/sql/av;Lio/requery/meta/r;)V

    return-void
.end method
