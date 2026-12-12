.class public Lcom/android/launcher3/model/k;
.super Lcom/android/launcher3/model/b;
.source "PackageInstallStateChangedTask.java"


# instance fields
.field private final aeN:Lcom/android/launcher3/compat/m$a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/compat/m$a;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 7

    .line 52
    iget-object v0, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v0, v0, Lcom/android/launcher3/compat/m$a;->state:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 56
    :try_start_0
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 57
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iget-object p3, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget-object p3, p3, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p3, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    .line 58
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/android/launcher3/util/j;->aP(Landroid/content/Context;)Lcom/android/launcher3/util/j;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/android/launcher3/util/j;->b(Landroid/content/pm/ApplicationInfo;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 59
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object p1

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->onPackageAdded(Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void

    .line 68
    :cond_1
    monitor-enter p3

    const/4 p1, 0x0

    .line 70
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 71
    :goto_0
    invoke-virtual {p3}, Lcom/android/launcher3/b;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v1, v2, :cond_4

    .line 72
    invoke-virtual {p3, v1}, Lcom/android/launcher3/b;->K(I)Lcom/android/launcher3/e;

    move-result-object v2

    .line 73
    invoke-virtual {v2}, Lcom/android/launcher3/e;->iQ()Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 74
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget-object v5, v5, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 75
    instance-of v4, v2, Lcom/android/launcher3/az;

    if-eqz v4, :cond_3

    .line 76
    move-object v4, v2

    check-cast v4, Lcom/android/launcher3/az;

    .line 77
    iget-object v5, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v5, v5, Lcom/android/launcher3/compat/m$a;->state:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 78
    iget-object p1, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget p1, p1, Lcom/android/launcher3/compat/m$a;->progress:I

    iput p1, v4, Lcom/android/launcher3/az;->level:I

    move-object p1, v4

    goto :goto_1

    .line 80
    :cond_2
    iget-object v4, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v4, v4, Lcom/android/launcher3/compat/m$a;->state:I

    if-ne v4, v3, :cond_3

    .line 81
    invoke-virtual {p3, v2}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/e;)V

    .line 82
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-eqz p1, :cond_5

    .line 89
    new-instance v1, Lcom/android/launcher3/model/k$1;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/model/k$1;-><init>(Lcom/android/launcher3/model/k;Lcom/android/launcher3/az;)V

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/k;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 96
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 97
    new-instance p1, Lcom/android/launcher3/model/k$2;

    invoke-direct {p1, p0, v0}, Lcom/android/launcher3/model/k$2;-><init>(Lcom/android/launcher3/model/k;Ljava/util/ArrayList;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/k;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 104
    :cond_6
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 106
    monitor-enter p2

    .line 107
    :try_start_2
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 108
    iget-object p3, p2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {p3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_7
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 109
    instance-of v1, v0, Lcom/android/launcher3/bb;

    if-eqz v1, :cond_7

    .line 110
    check-cast v0, Lcom/android/launcher3/bb;

    .line 111
    invoke-virtual {v0}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    .line 112
    invoke-virtual {v0}, Lcom/android/launcher3/bb;->ms()Z

    move-result v2

    if-eqz v2, :cond_7

    if-eqz v1, :cond_7

    iget-object v2, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget-object v2, v2, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    .line 113
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 114
    iget-object v1, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v1, v1, Lcom/android/launcher3/compat/m$a;->progress:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/bb;->aw(I)V

    .line 115
    iget-object v1, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v1, v1, Lcom/android/launcher3/compat/m$a;->state:I

    if-ne v1, v3, :cond_8

    .line 117
    iget v1, v0, Lcom/android/launcher3/bb;->status:I

    and-int/lit8 v1, v1, -0x5

    iput v1, v0, Lcom/android/launcher3/bb;->status:I

    .line 119
    :cond_8
    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 124
    :cond_9
    iget-object p3, p2, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_a
    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/af;

    .line 125
    iget-object v1, v0, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget-object v2, v2, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 126
    iget-object v1, p0, Lcom/android/launcher3/model/k;->aeN:Lcom/android/launcher3/compat/m$a;

    iget v1, v1, Lcom/android/launcher3/compat/m$a;->progress:I

    iput v1, v0, Lcom/android/launcher3/af;->Co:I

    .line 127
    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 131
    :cond_b
    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_c

    .line 132
    new-instance p3, Lcom/android/launcher3/model/k$3;

    invoke-direct {p3, p0, p1}, Lcom/android/launcher3/model/k$3;-><init>(Lcom/android/launcher3/model/k;Ljava/util/HashSet;)V

    invoke-virtual {p0, p3}, Lcom/android/launcher3/model/k;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 139
    :cond_c
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 104
    :try_start_3
    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method
