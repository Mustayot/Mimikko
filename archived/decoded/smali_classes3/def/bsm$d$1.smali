.class Ldef/bsm$d$1;
.super Ljava/lang/Object;
.source "Oracle.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsm$d;->b(Ldef/bsa;Ljava/util/Map;)V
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
.field final synthetic dKO:Ljava/util/Map;

.field final synthetic dKZ:Ldef/bsa;

.field final synthetic dLa:Ldef/bsm$d;


# direct methods
.method constructor <init>(Ldef/bsm$d;Ldef/bsa;Ljava/util/Map;)V
    .locals 0

    .line 92
    iput-object p1, p0, Ldef/bsm$d$1;->dLa:Ldef/bsm$d;

    iput-object p2, p0, Ldef/bsm$d$1;->dKZ:Ldef/bsa;

    iput-object p3, p0, Ldef/bsm$d$1;->dKO:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 2

    const-string v0, "? "

    .line 95
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 96
    iget-object v0, p0, Ldef/bsm$d$1;->dKZ:Ldef/bsa;

    invoke-interface {v0}, Ldef/bsa;->aKY()Lio/requery/sql/f;

    move-result-object v0

    iget-object v1, p0, Ldef/bsm$d$1;->dKO:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lio/requery/sql/f;->c(Lio/requery/query/l;Ljava/lang/Object;)V

    .line 97
    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 92
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsm$d$1;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
