.class Lio/requery/cache/e;
.super Ljava/lang/Object;
.source "SerializationContext.java"


# static fields
.field private static final dEn:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    sput-object v0, Lio/requery/cache/e;->dEn:Lio/requery/util/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lio/requery/meta/f;)V
    .locals 3

    .line 28
    invoke-interface {p0}, Lio/requery/meta/f;->aHm()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    .line 29
    sget-object v1, Lio/requery/cache/e;->dEn:Lio/requery/util/b;

    invoke-interface {v0}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static an(Ljava/lang/Class;)Lio/requery/meta/r;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation

    .line 35
    sget-object v0, Lio/requery/cache/e;->dEn:Lio/requery/util/b;

    invoke-virtual {v0, p0}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/meta/r;

    if-eqz p0, :cond_0

    return-object p0

    .line 37
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method
