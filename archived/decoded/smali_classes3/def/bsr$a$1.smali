.class Ldef/bsr$a$1;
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

    .line 136
    iput-object p1, p0, Ldef/bsr$a$1;->dLe:Ldef/bsr$a;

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

    .line 139
    instance-of v0, p2, Lio/requery/meta/a;

    if-eqz v0, :cond_2

    .line 140
    check-cast p2, Lio/requery/meta/a;

    .line 141
    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 142
    invoke-interface {p2}, Lio/requery/meta/a;->aGz()Lio/requery/ReferentialAction;

    move-result-object v0

    sget-object v1, Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "replace would cause cascade"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 145
    :cond_1
    :goto_0
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    :cond_2
    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 136
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsr$a$1;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
