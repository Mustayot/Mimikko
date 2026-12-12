.class public Ldef/ckr;
.super Ljava/lang/Object;
.source "BasicMarkerFactory.java"

# interfaces
.implements Ldef/ckj;


# instance fields
.field private final efF:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ldef/ckn;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Ldef/ckr;->efF:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public pH(Ljava/lang/String;)Ldef/ckn;
    .locals 2

    if-eqz p1, :cond_1

    .line 67
    iget-object v0, p0, Ldef/ckr;->efF:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ckn;

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Ldef/ckq;

    invoke-direct {v0, p1}, Ldef/ckq;-><init>(Ljava/lang/String;)V

    .line 70
    iget-object v1, p0, Ldef/ckr;->efF:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ckn;

    if-eqz p1, :cond_0

    move-object v0, p1

    :cond_0
    return-object v0

    .line 64
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Marker name cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pI(Ljava/lang/String;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 85
    :cond_0
    iget-object v0, p0, Ldef/ckr;->efF:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public pJ(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 92
    :cond_0
    iget-object v1, p0, Ldef/ckr;->efF:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public pK(Ljava/lang/String;)Ldef/ckn;
    .locals 1

    .line 96
    new-instance v0, Ldef/ckq;

    invoke-direct {v0, p1}, Ldef/ckq;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
