.class public Lcom/android/launcher3/shortcuts/b;
.super Ljava/lang/Object;
.source "ShortcutCache.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x18
.end annotation


# static fields
.field private static final CACHE_SIZE:I = 0x1e


# instance fields
.field private final ajh:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Lcom/android/launcher3/shortcuts/f;",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation
.end field

.field private final aji:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/android/launcher3/shortcuts/f;",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/b;->ajh:Landroid/util/LruCache;

    .line 41
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/b;->aji:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/shortcuts/f;Lcom/android/launcher3/shortcuts/e;)V
    .locals 1

    .line 67
    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isPinned()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/b;->aji:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/b;->ajh:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public c(Lcom/android/launcher3/shortcuts/f;)Lcom/android/launcher3/shortcuts/e;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/b;->aji:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/b;->aji:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/shortcuts/e;

    return-object p1

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/b;->ajh:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/shortcuts/e;

    return-object p1
.end method

.method public w(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/shortcuts/e;

    .line 53
    invoke-static {v0}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/b;->ajh:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/b;->aji:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method
