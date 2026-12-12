.class Ldef/brt$2;
.super Ljava/lang/Object;
.source "DefaultOutput.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brt;->R(Lio/requery/query/l;)V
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

    .line 210
    iput-object p1, p0, Ldef/brt$2;->dKp:Ldef/brt;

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

    .line 213
    iget-object p1, p0, Ldef/brt$2;->dKp:Ldef/brt;

    invoke-virtual {p1, p2}, Ldef/brt;->Q(Lio/requery/query/l;)V

    return-void
.end method

.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 210
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p1, p2}, Ldef/brt$2;->a(Lio/requery/sql/av;Lio/requery/query/l;)V

    return-void
.end method
