.class Lio/requery/sql/av$2;
.super Ljava/lang/Object;
.source "QueryBuilder.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/av$a<",
        "Lio/requery/query/l<",
        "*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dJL:Lio/requery/sql/av;


# direct methods
.method constructor <init>(Lio/requery/sql/av;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lio/requery/sql/av$2;->dJL:Lio/requery/sql/av;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/query/l<",
            "*>;)V"
        }
    .end annotation

    .line 209
    sget-object v0, Lio/requery/sql/av$4;->dJM:[I

    invoke-interface {p2}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 214
    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 211
    :cond_0
    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 206
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Lio/requery/sql/av$2;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
