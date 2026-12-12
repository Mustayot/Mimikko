.class Ldef/bsb$1;
.super Ljava/lang/Object;
.source "SelectGenerator.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsb;->a(Ldef/bsa;Lio/requery/query/element/n;)V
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
.field final synthetic dKB:Ldef/bsb;

.field final synthetic dKx:Ldef/bsa;


# direct methods
.method constructor <init>(Ldef/bsb;Ldef/bsa;)V
    .locals 0

    .line 43
    iput-object p1, p0, Ldef/bsb$1;->dKB:Ldef/bsb;

    iput-object p2, p0, Ldef/bsb$1;->dKx:Ldef/bsa;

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

    .line 46
    iget-object p1, p0, Ldef/bsb$1;->dKx:Ldef/bsa;

    invoke-interface {p1, p2}, Ldef/bsa;->Q(Lio/requery/query/l;)V

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 43
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/bsb$1;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
