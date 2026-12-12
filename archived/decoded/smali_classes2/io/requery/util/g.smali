.class public Lio/requery/util/g;
.super Ljava/lang/Object;
.source "FilteringIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dLh:Ldef/btt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btt<",
            "-TE;>;"
        }
    .end annotation
.end field

.field private dLi:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private hasNext:Z

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ldef/btt;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "TE;>;",
            "Ldef/btt<",
            "-TE;>;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Iterator;

    iput-object p1, p0, Lio/requery/util/g;->iterator:Ljava/util/Iterator;

    .line 39
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/btt;

    iput-object p1, p0, Lio/requery/util/g;->dLh:Ldef/btt;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 3

    .line 44
    iget-boolean v0, p0, Lio/requery/util/g;->hasNext:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 47
    :cond_0
    iget-object v0, p0, Lio/requery/util/g;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 48
    iget-object v0, p0, Lio/requery/util/g;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 49
    iget-object v2, p0, Lio/requery/util/g;->dLh:Ldef/btt;

    invoke-interface {v2, v0}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 50
    iput-object v0, p0, Lio/requery/util/g;->dLi:Ljava/lang/Object;

    .line 51
    iput-boolean v1, p0, Lio/requery/util/g;->hasNext:Z

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 61
    iget-boolean v0, p0, Lio/requery/util/g;->hasNext:Z

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lio/requery/util/g;->dLi:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lio/requery/util/g;->dLi:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 64
    iput-boolean v1, p0, Lio/requery/util/g;->hasNext:Z

    return-object v0

    .line 67
    :cond_0
    iget-object v0, p0, Lio/requery/util/g;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 68
    iget-object v1, p0, Lio/requery/util/g;->dLh:Ldef/btt;

    invoke-interface {v1, v0}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 71
    :cond_1
    invoke-virtual {p0}, Lio/requery/util/g;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 78
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
