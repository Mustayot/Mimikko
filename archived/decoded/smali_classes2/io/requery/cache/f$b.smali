.class Lio/requery/cache/f$b;
.super Ljava/util/HashMap;
.source "WeakEntityCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/cache/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/HashMap<",
        "Ljava/lang/Object;",
        "Ljava/lang/ref/Reference<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final referenceQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/requery/cache/f$b;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method

.method synthetic constructor <init>(Lio/requery/cache/f$1;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/requery/cache/f$b;-><init>()V

    return-void
.end method

.method private aGp()V
    .locals 2

    .line 70
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/requery/cache/f$b;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 71
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 73
    check-cast v0, Lio/requery/cache/f$a;

    invoke-virtual {v0}, Lio/requery/cache/f$a;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 74
    invoke-virtual {p0, v0}, Lio/requery/cache/f$b;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Lio/requery/cache/f$b;->aGp()V

    .line 59
    invoke-virtual {p0, p1}, Lio/requery/cache/f$b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/Reference;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public putValue(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Lio/requery/cache/f$b;->aGp()V

    .line 65
    new-instance v0, Lio/requery/cache/f$a;

    iget-object v1, p0, Lio/requery/cache/f$b;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, p2, v1}, Lio/requery/cache/f$a;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    invoke-virtual {p0, p1, v0}, Lio/requery/cache/f$b;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
