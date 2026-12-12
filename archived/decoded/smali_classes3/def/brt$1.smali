.class Ldef/brt$1;
.super Ljava/lang/Object;
.source "DefaultOutput.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brt;->aLa()V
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
.field final synthetic dKp:Ldef/brt;


# direct methods
.method constructor <init>(Ldef/brt;)V
    .locals 0

    .line 105
    iput-object p1, p0, Ldef/brt$1;->dKp:Ldef/brt;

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

    .line 108
    instance-of v0, p2, Lio/requery/query/element/m;

    if-eqz v0, :cond_0

    .line 109
    iget-object p1, p0, Ldef/brt$1;->dKp:Ldef/brt;

    invoke-static {p1, p2}, Ldef/brt;->a(Ldef/brt;Lio/requery/query/l;)V

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Ldef/brt$1;->dKp:Ldef/brt;

    invoke-static {v0}, Ldef/brt;->a(Ldef/brt;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 112
    iget-object v0, p0, Ldef/brt$1;->dKp:Ldef/brt;

    invoke-static {v0}, Ldef/brt;->b(Ldef/brt;)Ldef/brt$a;

    move-result-object v0

    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ldef/brt$a;->a(Lio/requery/sql/av;Ljava/lang/String;)V

    goto :goto_0

    .line 114
    :cond_1
    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 105
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/brt$1;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
