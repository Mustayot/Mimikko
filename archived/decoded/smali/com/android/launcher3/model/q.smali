.class public Lcom/android/launcher3/model/q;
.super Ljava/lang/Object;
.source "WidgetsModel.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetsModel"


# instance fields
.field protected final afi:Lcom/android/launcher3/util/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/model/l;",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation
.end field

.field protected pl:Lcom/android/launcher3/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Lcom/android/launcher3/util/r;

    invoke-direct {v0}, Lcom/android/launcher3/util/r;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V
    .locals 8
    .param p2    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 55
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 57
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 60
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 61
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v3

    .line 65
    invoke-static {v0}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v4

    .line 66
    invoke-virtual {v4, p2}, Lcom/android/launcher3/compat/b;->d(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    .line 67
    sget-boolean v6, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v6, :cond_0

    .line 68
    new-instance v6, Lcom/android/launcher3/model/p;

    .line 69
    invoke-static {v0, v5}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v5

    invoke-direct {v6, v5, v2, v3}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;)V

    .line 68
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 71
    :cond_0
    new-instance v6, Lcom/android/launcher3/model/p;

    .line 72
    invoke-static {v0, v5}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v5

    .line 73
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    invoke-direct {v6, v5, v2, v3, v7}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;Landroid/os/UserHandle;)V

    .line 71
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 78
    :cond_1
    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/i;->e(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object v0

    .line 78
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/compat/q;

    .line 80
    new-instance v3, Lcom/android/launcher3/model/p;

    invoke-direct {v3, v2}, Lcom/android/launcher3/model/p;-><init>(Lcom/android/launcher3/compat/q;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 82
    :cond_2
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/launcher3/model/q;->a(Ljava/util/ArrayList;Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 84
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/Exception;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 94
    :goto_2
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object p1

    invoke-virtual {p1, v1, p2}, Lcom/android/launcher3/bh;->a(Ljava/util/ArrayList;Lcom/android/launcher3/util/u;)V

    return-void

    .line 90
    :cond_3
    throw v0
.end method

.method protected declared-synchronized a(Ljava/util/ArrayList;Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V
    .locals 6
    .param p3    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/p;",
            ">;",
            "Lcom/android/launcher3/ad;",
            "Lcom/android/launcher3/util/u;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    .line 107
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    if-nez p3, :cond_0

    .line 111
    iget-object p3, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    invoke-virtual {p3}, Lcom/android/launcher3/util/r;->clear()V

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 115
    iget-object v2, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    invoke-virtual {v2}, Lcom/android/launcher3/util/r;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/l;

    .line 116
    iget-object v4, v3, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    iget-object v5, p3, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v1, v3

    :cond_2
    if-eqz v1, :cond_4

    .line 124
    iget-object v2, v1, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v2, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/util/r;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 127
    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 128
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/model/p;

    .line 129
    iget-object v3, v2, Lcom/android/launcher3/model/p;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p3, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v2, v2, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    iget-object v3, p3, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    .line 130
    invoke-virtual {v2, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 131
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 137
    :cond_4
    :goto_1
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object p3

    .line 138
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 141
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/model/p;

    .line 142
    iget-object v3, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v3, :cond_6

    .line 144
    iget-object v3, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget v3, v3, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    iget-object v4, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget v4, v4, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 145
    iget-object v4, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget v4, v4, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    iget-object v5, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget v5, v5, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 146
    iget v5, p3, Lcom/android/launcher3/y;->numColumns:I

    if-gt v3, v5, :cond_5

    iget v3, p3, Lcom/android/launcher3/y;->numRows:I

    if-le v4, v3, :cond_6

    goto :goto_2

    .line 156
    :cond_6
    iget-object v3, p0, Lcom/android/launcher3/model/q;->pl:Lcom/android/launcher3/d;

    if-nez v3, :cond_7

    .line 157
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/d;->J(Landroid/content/Context;)Lcom/android/launcher3/d;

    move-result-object v3

    iput-object v3, p0, Lcom/android/launcher3/model/q;->pl:Lcom/android/launcher3/d;

    .line 159
    :cond_7
    iget-object v3, p0, Lcom/android/launcher3/model/q;->pl:Lcom/android/launcher3/d;

    iget-object v4, v2, Lcom/android/launcher3/model/p;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Lcom/android/launcher3/d;->a(Landroid/content/ComponentName;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_2

    .line 167
    :cond_8
    iget-object v3, v2, Lcom/android/launcher3/model/p;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 168
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/model/l;

    if-nez v4, :cond_9

    .line 170
    new-instance v4, Lcom/android/launcher3/model/l;

    invoke-direct {v4, v3}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    .line 171
    iget-object v5, v2, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    iput-object v5, v4, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 172
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 173
    :cond_9
    iget-object v3, v4, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    invoke-virtual {v1, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 175
    iget-object v3, v2, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    iput-object v3, v4, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 177
    :cond_a
    :goto_3
    iget-object v3, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    invoke-virtual {v3, v4, v2}, Lcom/android/launcher3/util/r;->addToList(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 181
    :cond_b
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    .line 182
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/launcher3/model/l;

    const/4 v0, 0x1

    .line 183
    invoke-virtual {p1, p3, v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/model/l;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 185
    :cond_c
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 106
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized rH()Lcom/android/launcher3/util/r;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/model/l;",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/q;->afi:Lcom/android/launcher3/util/r;

    invoke-virtual {v0}, Lcom/android/launcher3/util/r;->clone()Lcom/android/launcher3/util/r;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
