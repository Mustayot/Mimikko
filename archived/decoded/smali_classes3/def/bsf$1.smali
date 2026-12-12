.class Ldef/bsf$1;
.super Ljava/lang/Object;
.source "UpsertMergeGenerator.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bsf;->a(Ldef/bsa;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/av$a<",
        "Lio/requery/meta/a<",
        "**>;>;"
    }
.end annotation


# instance fields
.field final synthetic dKM:Ldef/bsf;


# direct methods
.method constructor <init>(Ldef/bsf;)V
    .locals 0

    .line 89
    iput-object p1, p0, Ldef/bsf$1;->dKM:Ldef/bsf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 89
    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p0, p1, p2}, Ldef/bsf$1;->b(Lio/requery/sql/av;Lio/requery/meta/a;)V

    return-void
.end method

.method public b(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "**>;)V"
        }
    .end annotation

    .line 92
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " = val."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method
