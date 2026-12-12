.class public Lio/requery/query/element/b;
.super Ljava/lang/Object;
.source "ExistsElement.java"

# interfaces
.implements Lio/requery/query/k;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/k<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dGo:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private dGp:Lio/requery/query/al;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/al<",
            "*>;"
        }
    .end annotation
.end field

.field private dGq:Z


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aIv()Lio/requery/query/al;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/al<",
            "*>;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lio/requery/query/element/b;->dGp:Lio/requery/query/al;

    return-object v0
.end method

.method public aIw()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lio/requery/query/element/b;->dGq:Z

    return v0
.end method

.method public c(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/al<",
            "*>;)TE;"
        }
    .end annotation

    .line 40
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/al;

    iput-object p1, p0, Lio/requery/query/element/b;->dGp:Lio/requery/query/al;

    .line 41
    iget-object p1, p0, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    return-object p1
.end method

.method public d(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/al<",
            "*>;)TE;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lio/requery/query/element/b;->dGq:Z

    .line 47
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/al;

    iput-object p1, p0, Lio/requery/query/element/b;->dGp:Lio/requery/query/al;

    .line 48
    iget-object p1, p0, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 61
    instance-of v0, p1, Lio/requery/query/element/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 62
    check-cast p1, Lio/requery/query/element/b;

    .line 63
    iget-object v0, p0, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    iget-object v2, p1, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lio/requery/query/element/b;->dGq:Z

    iget-boolean p1, p1, Lio/requery/query/element/b;->dGq:Z

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    .line 70
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/query/element/b;->dGo:Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lio/requery/query/element/b;->dGq:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
