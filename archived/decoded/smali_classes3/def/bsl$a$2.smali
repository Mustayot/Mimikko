.class Ldef/bsl$a$2;
.super Ljava/lang/Object;
.source "MySQL.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsl$a;->a(Ldef/bsa;Ljava/util/Map;)V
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

.field final synthetic dKW:Ldef/bsl$a;

.field final synthetic dKx:Ldef/bsa;


# direct methods
.method constructor <init>(Ldef/bsl$a;Ldef/bsa;Ljava/util/Map;)V
    .locals 0

    .line 96
    iput-object p1, p0, Ldef/bsl$a$2;->dKW:Ldef/bsl$a;

    iput-object p2, p0, Ldef/bsl$a$2;->dKx:Ldef/bsa;

    iput-object p3, p0, Ldef/bsl$a$2;->dKO:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 1

    const-string v0, "?"

    .line 99
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 100
    iget-object p1, p0, Ldef/bsl$a$2;->dKx:Ldef/bsa;

    invoke-interface {p1}, Ldef/bsa;->aKY()Lio/requery/sql/f;

    move-result-object p1

    iget-object v0, p0, Ldef/bsl$a$2;->dKO:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/f;->c(Lio/requery/query/l;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 96
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsl$a$2;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
