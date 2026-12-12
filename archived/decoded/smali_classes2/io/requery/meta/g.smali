.class public Lio/requery/meta/g;
.super Ljava/lang/Object;
.source "EntityModelBuilder.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final types:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/requery/meta/g;->types:Ljava/util/Set;

    .line 40
    iput-object p1, p0, Lio/requery/meta/g;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aHn()Lio/requery/meta/f;
    .locals 3

    .line 57
    new-instance v0, Lio/requery/meta/i;

    iget-object v1, p0, Lio/requery/meta/g;->name:Ljava/lang/String;

    iget-object v2, p0, Lio/requery/meta/g;->types:Ljava/util/Set;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/i;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    return-object v0
.end method

.method public d(Lio/requery/meta/r;)Lio/requery/meta/g;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "*>;)",
            "Lio/requery/meta/g;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lio/requery/meta/g;->types:Ljava/util/Set;

    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
