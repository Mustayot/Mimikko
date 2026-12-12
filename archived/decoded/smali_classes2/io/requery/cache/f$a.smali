.class Lio/requery/cache/f$a;
.super Ljava/lang/ref/WeakReference;
.source "WeakEntityCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/cache/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/ref/WeakReference<",
        "TS;>;"
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TS;",
            "Ljava/lang/ref/ReferenceQueue<",
            "TS;>;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 43
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    iput-object p1, p0, Lio/requery/cache/f$a;->key:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method getKey()Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Lio/requery/cache/f$a;->key:Ljava/lang/Object;

    return-object v0
.end method
