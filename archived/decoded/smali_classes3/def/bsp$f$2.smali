.class Ldef/bsp$f$2;
.super Ljava/lang/Object;
.source "PostgresSQL.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsp$f;->a(Ldef/bsa;Ljava/util/Map;)V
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

.field final synthetic dKx:Ldef/bsa;

.field final synthetic dLc:Ldef/bsp$f;


# direct methods
.method constructor <init>(Ldef/bsp$f;Ldef/bsa;Ljava/util/Map;)V
    .locals 0

    .line 216
    iput-object p1, p0, Ldef/bsp$f$2;->dLc:Ldef/bsp$f;

    iput-object p2, p0, Ldef/bsp$f$2;->dKx:Ldef/bsa;

    iput-object p3, p0, Ldef/bsp$f$2;->dKO:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 1

    const-string v0, "?"

    .line 219
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 220
    iget-object p1, p0, Ldef/bsp$f$2;->dKx:Ldef/bsa;

    invoke-interface {p1}, Ldef/bsa;->aKY()Lio/requery/sql/f;

    move-result-object p1

    iget-object v0, p0, Ldef/bsp$f$2;->dKO:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/f;->c(Lio/requery/query/l;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 216
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsp$f$2;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
