.class Lio/requery/query/aa$2;
.super Ljava/lang/Object;
.source "ModifiableResult.java"

# interfaces
.implements Lio/requery/util/d;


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
        "Lio/requery/util/d<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dGb:Lio/requery/query/aa;

.field final synthetic dGc:Ljava/util/Iterator;

.field final synthetic dGd:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lio/requery/query/aa;Ljava/util/Iterator;Ljava/util/Iterator;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lio/requery/query/aa$2;->dGb:Lio/requery/query/aa;

    iput-object p2, p0, Lio/requery/query/aa$2;->dGc:Ljava/util/Iterator;

    iput-object p3, p0, Lio/requery/query/aa$2;->dGd:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 81
    iget-object v0, p0, Lio/requery/query/aa$2;->dGc:Ljava/util/Iterator;

    instance-of v0, v0, Lio/requery/util/d;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lio/requery/query/aa$2;->dGc:Ljava/util/Iterator;

    check-cast v0, Lio/requery/util/d;

    .line 83
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_0
    return-void
.end method

.method public hasNext()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lio/requery/query/aa$2;->dGd:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lio/requery/query/aa$2;->dGd:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 99
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
