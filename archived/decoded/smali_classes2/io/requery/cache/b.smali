.class public Lio/requery/cache/b;
.super Ljava/lang/Object;
.source "EntityCacheBuilder.java"


# instance fields
.field private dEh:Z

.field private dEi:Z

.field private dEj:Ljavax/cache/CacheManager;

.field private final model:Lio/requery/meta/f;


# direct methods
.method public constructor <init>(Lio/requery/meta/f;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 44
    iput-object p1, p0, Lio/requery/cache/b;->model:Lio/requery/meta/f;

    return-void

    .line 42
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method


# virtual methods
.method public a(Ljavax/cache/CacheManager;)Lio/requery/cache/b;
    .locals 0

    .line 73
    iput-object p1, p0, Lio/requery/cache/b;->dEj:Ljavax/cache/CacheManager;

    return-object p0
.end method

.method public aGo()Lio/requery/f;
    .locals 4

    .line 81
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 82
    iget-boolean v1, p0, Lio/requery/cache/b;->dEh:Z

    if-eqz v1, :cond_0

    .line 83
    new-instance v1, Lio/requery/cache/f;

    invoke-direct {v1}, Lio/requery/cache/f;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_0
    iget-boolean v1, p0, Lio/requery/cache/b;->dEi:Z

    if-eqz v1, :cond_1

    .line 86
    iget-object v1, p0, Lio/requery/cache/b;->model:Lio/requery/meta/f;

    invoke-static {v1}, Lio/requery/cache/e;->a(Lio/requery/meta/f;)V

    .line 87
    new-instance v1, Lio/requery/cache/d;

    iget-object v2, p0, Lio/requery/cache/b;->model:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/cache/b;->dEj:Ljavax/cache/CacheManager;

    invoke-direct {v1, v2, v3}, Lio/requery/cache/d;-><init>(Lio/requery/meta/f;Ljavax/cache/CacheManager;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_1
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 90
    new-instance v0, Lio/requery/cache/a;

    invoke-direct {v0}, Lio/requery/cache/a;-><init>()V

    return-object v0

    .line 92
    :cond_2
    new-instance v1, Lio/requery/cache/c;

    invoke-direct {v1, v0}, Lio/requery/cache/c;-><init>(Ljava/util/List;)V

    return-object v1
.end method

.method public fY(Z)Lio/requery/cache/b;
    .locals 0

    .line 53
    iput-boolean p1, p0, Lio/requery/cache/b;->dEh:Z

    return-object p0
.end method

.method public fZ(Z)Lio/requery/cache/b;
    .locals 0

    .line 63
    iput-boolean p1, p0, Lio/requery/cache/b;->dEi:Z

    return-object p0
.end method
