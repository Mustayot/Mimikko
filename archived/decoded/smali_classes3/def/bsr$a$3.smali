.class Ldef/bsr$a$3;
.super Ljava/lang/Object;
.source "SQLite.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsr$a;->a(Ldef/bsa;Ljava/util/Map;)V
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
.field final synthetic dLe:Ldef/bsr$a;


# direct methods
.method constructor <init>(Ldef/bsr$a;)V
    .locals 0

    .line 153
    iput-object p1, p0, Ldef/bsr$a$3;->dLe:Ldef/bsr$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/query/l<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "next"

    .line 156
    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p1, v0, p2}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 153
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsr$a$3;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
