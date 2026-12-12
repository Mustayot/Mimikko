.class public abstract Lcom/android/launcher3/util/k;
.super Ljava/lang/Object;
.source "ItemInfoMatcher.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)Lcom/android/launcher3/util/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/n<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/Boolean;",
            ")",
            "Lcom/android/launcher3/util/k;"
        }
    .end annotation

    .line 137
    new-instance v0, Lcom/android/launcher3/util/k$7;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/util/k$7;-><init>(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public static b(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Landroid/content/ComponentName;",
            ">;",
            "Landroid/os/UserHandle;",
            ")",
            "Lcom/android/launcher3/util/k;"
        }
    .end annotation

    .line 107
    new-instance v0, Lcom/android/launcher3/util/k$4;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/util/k$4;-><init>(Ljava/util/HashSet;Landroid/os/UserHandle;)V

    return-object v0
.end method

.method public static c(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")",
            "Lcom/android/launcher3/util/k;"
        }
    .end annotation

    .line 117
    new-instance v0, Lcom/android/launcher3/util/k$5;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/util/k$5;-><init>(Ljava/util/HashSet;Landroid/os/UserHandle;)V

    return-object v0
.end method

.method public static d(Ljava/util/HashSet;)Lcom/android/launcher3/util/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/shortcuts/f;",
            ">;)",
            "Lcom/android/launcher3/util/k;"
        }
    .end annotation

    .line 126
    new-instance v0, Lcom/android/launcher3/util/k$6;

    invoke-direct {v0, p0}, Lcom/android/launcher3/util/k$6;-><init>(Ljava/util/HashSet;)V

    return-object v0
.end method

.method public static e(Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;
    .locals 1

    .line 97
    new-instance v0, Lcom/android/launcher3/util/k$3;

    invoke-direct {v0, p0}, Lcom/android/launcher3/util/k$3;-><init>(Landroid/os/UserHandle;)V

    return-object v0
.end method


# virtual methods
.method public abstract a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z
.end method

.method public final b(Ljava/lang/Iterable;)Ljava/util/HashSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lcom/android/launcher3/aa;",
            ">;)",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/aa;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 44
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 45
    instance-of v2, v1, Lcom/android/launcher3/bb;

    if-eqz v2, :cond_1

    .line 46
    check-cast v1, Lcom/android/launcher3/bb;

    .line 47
    invoke-virtual {v1}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 48
    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 49
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 51
    :cond_1
    instance-of v2, v1, Lcom/android/launcher3/q;

    if-eqz v2, :cond_3

    .line 52
    check-cast v1, Lcom/android/launcher3/q;

    .line 53
    iget-object v1, v1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/bb;

    .line 54
    invoke-virtual {v2}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 55
    invoke-virtual {p0, v2, v3}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 56
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 59
    :cond_3
    instance-of v2, v1, Lcom/android/launcher3/af;

    if-eqz v2, :cond_0

    .line 60
    check-cast v1, Lcom/android/launcher3/af;

    .line 61
    iget-object v2, v1, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    if-eqz v2, :cond_0

    .line 62
    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public f(Lcom/android/launcher3/util/k;)Lcom/android/launcher3/util/k;
    .locals 1

    .line 75
    new-instance v0, Lcom/android/launcher3/util/k$1;

    invoke-direct {v0, p0, p0, p1}, Lcom/android/launcher3/util/k$1;-><init>(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;)V

    return-object v0
.end method

.method public g(Lcom/android/launcher3/util/k;)Lcom/android/launcher3/util/k;
    .locals 1

    .line 88
    new-instance v0, Lcom/android/launcher3/util/k$2;

    invoke-direct {v0, p0, p0, p1}, Lcom/android/launcher3/util/k$2;-><init>(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;)V

    return-object v0
.end method
