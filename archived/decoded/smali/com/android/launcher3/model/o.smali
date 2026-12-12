.class public Lcom/android/launcher3/model/o;
.super Lcom/android/launcher3/model/b;
.source "UserLockStateChangedTask.java"


# instance fields
.field private final xA:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Landroid/os/UserHandle;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 9

    .line 53
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 54
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p3

    iget-object v0, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    invoke-virtual {p3, v0}, Lcom/android/launcher3/compat/s;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result p3

    .line 55
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v0

    .line 57
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    if-eqz p3, :cond_1

    .line 59
    iget-object v3, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    .line 60
    invoke-virtual {v0, v2, v3}, Lcom/android/launcher3/shortcuts/a;->h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v3

    .line 61
    invoke-virtual {v0}, Lcom/android/launcher3/shortcuts/a;->sn()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 62
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/shortcuts/e;

    .line 63
    invoke-static {v4}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 74
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 75
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 77
    iget-object v5, p2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v5}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/aa;

    .line 78
    iget v7, v6, Lcom/android/launcher3/aa;->ze:I

    const/4 v8, 0x6

    if-ne v7, v8, :cond_2

    iget-object v7, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    iget-object v8, v6, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    .line 79
    invoke-virtual {v7, v8}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 80
    check-cast v6, Lcom/android/launcher3/bb;

    if-eqz p3, :cond_4

    .line 82
    invoke-static {v6}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v7

    .line 83
    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/shortcuts/e;

    if-nez v8, :cond_3

    .line 87
    invoke-virtual {v4, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 90
    :cond_3
    iget v7, v6, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 v7, v7, -0x21

    iput v7, v6, Lcom/android/launcher3/bb;->pt:I

    .line 91
    invoke-virtual {v6, v8, p1}, Lcom/android/launcher3/bb;->b(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    .line 92
    iget-object v7, v6, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    invoke-static {v8, p1, v7}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, v6, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    goto :goto_2

    .line 95
    :cond_4
    iget v7, v6, Lcom/android/launcher3/bb;->pt:I

    or-int/lit8 v7, v7, 0x20

    iput v7, v6, Lcom/android/launcher3/bb;->pt:I

    .line 97
    :goto_2
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 100
    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    invoke-virtual {p0, v3, p1}, Lcom/android/launcher3/model/o;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 101
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 102
    invoke-static {v4}, Lcom/android/launcher3/util/k;->d(Ljava/util/HashSet;)Lcom/android/launcher3/util/k;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/o;->d(Lcom/android/launcher3/util/k;)V

    .line 106
    :cond_6
    iget-object p1, p2, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {p1}, Lcom/android/launcher3/util/r;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 107
    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 108
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/b;

    iget-object v1, v1, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    iget-object v3, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    invoke-virtual {v1, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 109
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_3

    :cond_8
    if-eqz p3, :cond_9

    .line 114
    iget-object p1, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    iget-object p3, p0, Lcom/android/launcher3/model/o;->xA:Landroid/os/UserHandle;

    .line 115
    invoke-virtual {v0, p3}, Lcom/android/launcher3/shortcuts/a;->d(Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p3

    .line 114
    invoke-virtual {p2, v2, p1, p3}, Lcom/android/launcher3/model/c;->a(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    .line 117
    :cond_9
    invoke-virtual {p0, p2}, Lcom/android/launcher3/model/o;->a(Lcom/android/launcher3/model/c;)V

    return-void
.end method
