.class Lio/requery/query/aa$1;
.super Ljava/lang/Object;
.source "ModifiableResult.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/query/aa;->aHJ()Lio/requery/util/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btt<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dGb:Lio/requery/query/aa;


# direct methods
.method constructor <init>(Lio/requery/query/aa;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lio/requery/query/aa$1;->dGb:Lio/requery/query/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lio/requery/query/aa$1;->dGb:Lio/requery/query/aa;

    invoke-static {v0}, Lio/requery/query/aa;->a(Lio/requery/query/aa;)Lio/requery/proxy/c;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/proxy/c;->aHq()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
