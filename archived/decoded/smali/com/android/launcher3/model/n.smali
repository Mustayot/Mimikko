.class public Lcom/android/launcher3/model/n;
.super Lcom/android/launcher3/model/b;
.source "ShortcutsChangedTask.java"


# instance fields
.field private final afc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation
.end field

.field private final afd:Z

.field private final mPackageName:Ljava/lang/String;

.field private final xA:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;",
            "Landroid/os/UserHandle;",
            "Z)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/launcher3/model/n;->mPackageName:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Lcom/android/launcher3/model/n;->afc:Ljava/util/List;

    .line 51
    iput-object p3, p0, Lcom/android/launcher3/model/n;->xA:Landroid/os/UserHandle;

    .line 52
    iput-boolean p4, p0, Lcom/android/launcher3/model/n;->afd:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 7

    .line 57
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 58
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object p3

    .line 59
    iget-object v0, p0, Lcom/android/launcher3/model/n;->afc:Ljava/util/List;

    invoke-virtual {p3, v0}, Lcom/android/launcher3/shortcuts/a;->u(Ljava/util/List;)V

    .line 62
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 63
    new-instance v1, Lcom/android/launcher3/util/r;

    invoke-direct {v1}, Lcom/android/launcher3/util/r;-><init>()V

    .line 64
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 66
    iget-object v3, p2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 67
    iget v5, v4, Lcom/android/launcher3/aa;->ze:I

    const/4 v6, 0x6

    if-ne v5, v6, :cond_0

    .line 68
    check-cast v4, Lcom/android/launcher3/bb;

    .line 69
    invoke-virtual {v4}, Lcom/android/launcher3/bb;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/launcher3/model/n;->mPackageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v4, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    iget-object v6, p0, Lcom/android/launcher3/model/n;->xA:Landroid/os/UserHandle;

    invoke-virtual {v5, v6}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 70
    invoke-static {v4}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Lcom/android/launcher3/util/r;->addToList(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    invoke-virtual {v4}, Lcom/android/launcher3/bb;->mu()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 76
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 77
    invoke-virtual {v1}, Lcom/android/launcher3/util/r;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 79
    iget-object v4, p0, Lcom/android/launcher3/model/n;->mPackageName:Ljava/lang/String;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Lcom/android/launcher3/model/n;->xA:Landroid/os/UserHandle;

    invoke-virtual {p3, v4, v5, v2}, Lcom/android/launcher3/shortcuts/a;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p3

    .line 81
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_2
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/shortcuts/e;

    .line 82
    invoke-static {v2}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v4

    .line 83
    invoke-virtual {v1, v4}, Lcom/android/launcher3/util/r;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 84
    invoke-virtual {v2}, Lcom/android/launcher3/shortcuts/e;->isPinned()Z

    move-result v6

    if-nez v6, :cond_3

    .line 90
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 93
    :cond_3
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/bb;

    .line 94
    invoke-virtual {v5, v2, p1}, Lcom/android/launcher3/bb;->b(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    .line 95
    iget-object v6, v5, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    invoke-static {v2, p1, v6}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v5, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 97
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 105
    :cond_4
    invoke-virtual {v1}, Lcom/android/launcher3/util/r;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 107
    iget-object p1, p0, Lcom/android/launcher3/model/n;->xA:Landroid/os/UserHandle;

    invoke-virtual {p0, v3, p1}, Lcom/android/launcher3/model/n;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 108
    invoke-virtual {v1}, Lcom/android/launcher3/util/r;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    .line 109
    invoke-static {v0}, Lcom/android/launcher3/util/k;->d(Ljava/util/HashSet;)Lcom/android/launcher3/util/k;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/n;->d(Lcom/android/launcher3/util/k;)V

    .line 112
    :cond_5
    iget-boolean p1, p0, Lcom/android/launcher3/model/n;->afd:Z

    if-eqz p1, :cond_6

    .line 114
    iget-object p1, p0, Lcom/android/launcher3/model/n;->mPackageName:Ljava/lang/String;

    iget-object p3, p0, Lcom/android/launcher3/model/n;->xA:Landroid/os/UserHandle;

    iget-object v0, p0, Lcom/android/launcher3/model/n;->afc:Ljava/util/List;

    invoke-virtual {p2, p1, p3, v0}, Lcom/android/launcher3/model/c;->a(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    .line 115
    invoke-virtual {p0, p2}, Lcom/android/launcher3/model/n;->a(Lcom/android/launcher3/model/c;)V

    :cond_6
    return-void
.end method
