.class Ldef/brv$1;
.super Ljava/lang/Object;
.source "GroupByGenerator.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brv;->a(Ldef/bsa;Lio/requery/query/element/d;)V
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
.field final synthetic dKx:Ldef/bsa;

.field final synthetic dKy:Ldef/brv;


# direct methods
.method constructor <init>(Ldef/brv;Ldef/bsa;)V
    .locals 0

    .line 38
    iput-object p1, p0, Ldef/brv$1;->dKy:Ldef/brv;

    iput-object p2, p0, Ldef/brv$1;->dKx:Ldef/bsa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/query/l<",
            "*>;)V"
        }
    .end annotation

    .line 41
    iget-object p1, p0, Ldef/brv$1;->dKx:Ldef/bsa;

    invoke-interface {p1, p2}, Ldef/bsa;->P(Lio/requery/query/l;)V

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 38
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/brv$1;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
