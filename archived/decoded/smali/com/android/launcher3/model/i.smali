.class public Lcom/android/launcher3/model/i;
.super Ljava/lang/Object;
.source "LoaderTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field protected static final TAG:Ljava/lang/String; = "LoaderTask"

.field protected static final aex:Z = false


# instance fields
.field protected final CG:Lcom/android/launcher3/ad;

.field protected final CN:Lcom/android/launcher3/b;

.field protected final aeA:Lcom/android/launcher3/compat/m;

.field protected final aei:Lcom/android/launcher3/model/c;

.field protected final aey:Lcom/android/launcher3/model/h;

.field protected final aez:Lcom/android/launcher3/shortcuts/a;

.field protected mStopped:Z

.field protected final pk:Lcom/android/launcher3/t;

.field protected final xn:Lcom/android/launcher3/compat/s;

.field protected final xo:Lcom/android/launcher3/compat/i;

.field protected final zU:Lcom/android/launcher3/compat/b;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/b;Lcom/android/launcher3/model/c;Lcom/android/launcher3/model/h;)V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    .line 108
    iput-object p2, p0, Lcom/android/launcher3/model/i;->CN:Lcom/android/launcher3/b;

    .line 109
    iput-object p3, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    .line 110
    iput-object p4, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    .line 112
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->xo:Lcom/android/launcher3/compat/i;

    .line 113
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    .line 114
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    .line 115
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/compat/m;->ao(Landroid/content/Context;)Lcom/android/launcher3/compat/m;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->aeA:Lcom/android/launcher3/compat/m;

    .line 116
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->zU:Lcom/android/launcher3/compat/b;

    .line 117
    iget-object p1, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/i;->pk:Lcom/android/launcher3/t;

    return-void
.end method

.method public static a(Landroid/appwidget/AppWidgetProviderInfo;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 867
    iget-object v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 868
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private declared-synchronized rB()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/CancellationException;
        }
    .end annotation

    monitor-enter p0

    .line 131
    :try_start_0
    iget-boolean v0, p0, Lcom/android/launcher3/model/i;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 134
    monitor-exit p0

    return-void

    .line 132
    :cond_0
    :try_start_1
    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Loader stopped"

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 130
    monitor-exit p0

    throw v0
.end method

.method private rE()V
    .locals 5

    .line 785
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 786
    iget-object v1, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v1

    .line 787
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v2}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    .line 788
    instance-of v4, v3, Lcom/android/launcher3/bb;

    if-eqz v4, :cond_1

    .line 789
    check-cast v3, Lcom/android/launcher3/bb;

    .line 790
    invoke-virtual {v3}, Lcom/android/launcher3/bb;->mr()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 791
    invoke-virtual {v3}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 793
    :cond_1
    instance-of v4, v3, Lcom/android/launcher3/af;

    if-eqz v4, :cond_0

    .line 794
    check-cast v3, Lcom/android/launcher3/af;

    const/4 v4, 0x2

    .line 795
    invoke-virtual {v3, v4}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 796
    iget-object v3, v3, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 800
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 801
    iget-object v1, p0, Lcom/android/launcher3/model/i;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/t;->b(Ljava/util/Set;)V

    return-void

    :catchall_0
    move-exception v0

    .line 800
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private rG()V
    .locals 5

    .line 853
    iget-object v0, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {v0}, Lcom/android/launcher3/util/r;->clear()V

    .line 854
    iget-object v0, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, p0, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {v1}, Lcom/android/launcher3/shortcuts/a;->so()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/launcher3/model/c;->acZ:Z

    .line 855
    iget-object v0, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-boolean v0, v0, Lcom/android/launcher3/model/c;->acZ:Z

    if-eqz v0, :cond_1

    .line 856
    iget-object v0, p0, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 857
    iget-object v2, p0, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/compat/s;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 858
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    .line 859
    invoke-virtual {v2, v1}, Lcom/android/launcher3/shortcuts/a;->d(Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    .line 860
    iget-object v3, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1, v2}, Lcom/android/launcher3/model/c;->a(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method protected declared-synchronized rA()V
    .locals 3

    monitor-enter p0

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/model/h;->r(Ljava/lang/Object;)Lcom/android/launcher3/util/p;

    move-result-object v0

    .line 127
    :goto_0
    iget-boolean v1, p0, Lcom/android/launcher3/model/i;->mStopped:Z

    if-nez v1, :cond_0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/p;->D(J)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 123
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized rC()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 222
    :try_start_0
    iput-boolean v0, p0, Lcom/android/launcher3/model/i;->mStopped:Z

    .line 223
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 221
    monitor-exit p0

    throw v0
.end method

.method protected rD()V
    .locals 45

    move-object/from16 v1, p0

    .line 231
    iget-object v2, v1, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 232
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    .line 233
    new-instance v10, Lcom/android/launcher3/util/t;

    invoke-direct {v10, v2}, Lcom/android/launcher3/util/t;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-virtual {v10}, Lcom/android/launcher3/util/t;->isSafeMode()Z

    move-result v11

    .line 235
    invoke-static {}, Lcom/android/launcher3/bf;->mx()Z

    move-result v12

    .line 236
    new-instance v13, Lcom/android/launcher3/util/r;

    invoke-direct {v13}, Lcom/android/launcher3/util/r;-><init>()V

    .line 240
    :try_start_0
    invoke-static {v2}, Ldef/hg;->aH(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    goto :goto_0

    :catch_0
    const/4 v3, 0x1

    :goto_0
    if-nez v3, :cond_0

    .line 246
    sget-boolean v4, Lcom/android/launcher3/model/f;->aci:Z

    if-eqz v4, :cond_0

    .line 247
    invoke-static {v2}, Lcom/android/launcher3/model/f;->aC(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    if-eqz v3, :cond_1

    const-string v3, "LoaderTask"

    const-string v4, "loadWorkspace: resetting launcher database"

    .line 253
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "create_empty_db"

    .line 254
    invoke-static {v9, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_1
    const-string v3, "LoaderTask"

    const-string v4, "loadWorkspace: loading default favorites"

    .line 258
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "load_default_favorites"

    .line 259
    invoke-static {v9, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    .line 262
    iget-object v8, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v8

    .line 263
    :try_start_1
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v3}, Lcom/android/launcher3/model/c;->clear()V

    .line 265
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aeA:Lcom/android/launcher3/compat/m;

    .line 266
    invoke-virtual {v3}, Lcom/android/launcher3/compat/m;->oP()Ljava/util/HashMap;

    move-result-object v7

    .line 267
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/android/launcher3/LauncherModel;->Y(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 269
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 270
    new-instance v5, Lcom/android/launcher3/model/g;

    sget-object v4, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v3, v9

    move-object v14, v5

    move-object/from16 v5, v16

    move-object v15, v6

    move-object/from16 v6, v17

    move-object/from16 v20, v7

    move-object/from16 v7, v18

    move-object/from16 v16, v8

    move-object/from16 v8, v19

    :try_start_2
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    iget-object v4, v1, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-direct {v14, v3, v4}, Lcom/android/launcher3/model/g;-><init>(Landroid/database/Cursor;Lcom/android/launcher3/ad;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    const-string v3, "appWidgetId"

    .line 276
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "appWidgetProvider"

    .line 278
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "spanX"

    .line 281
    invoke-virtual {v14, v5}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "spanY"

    .line 282
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "rank"

    .line 284
    invoke-virtual {v14, v7}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v8, "options"

    .line 286
    invoke-virtual {v14, v8}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    move-object/from16 v21, v9

    .line 289
    iget-object v9, v14, Lcom/android/launcher3/model/g;->adN:Landroid/util/LongSparseArray;

    move-object/from16 v22, v2

    .line 290
    new-instance v2, Landroid/util/LongSparseArray;

    invoke-direct {v2}, Landroid/util/LongSparseArray;-><init>()V

    move/from16 v23, v7

    .line 291
    new-instance v7, Landroid/util/LongSparseArray;

    invoke-direct {v7}, Landroid/util/LongSparseArray;-><init>()V

    move-object/from16 v24, v13

    .line 292
    iget-object v13, v1, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    move/from16 v25, v12

    if-eqz v17, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, Landroid/os/UserHandle;

    move-object/from16 v26, v13

    .line 293
    iget-object v13, v1, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    move/from16 v27, v5

    move/from16 v28, v6

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v5

    .line 294
    invoke-virtual {v9, v5, v6, v12}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 295
    iget-object v13, v1, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v2, v5, v6, v13}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 297
    iget-object v13, v1, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v13

    if-eqz v13, :cond_3

    move-object/from16 v29, v9

    .line 301
    iget-object v9, v1, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    move/from16 v30, v13

    const/4 v13, 0x0

    .line 302
    invoke-virtual {v9, v13, v12}, Lcom/android/launcher3/shortcuts/a;->h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v9

    .line 303
    iget-object v12, v1, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {v12}, Lcom/android/launcher3/shortcuts/a;->sn()Z

    move-result v12

    if-eqz v12, :cond_2

    .line 304
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/shortcuts/e;

    .line 305
    invoke-static {v12}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v13

    invoke-interface {v15, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_2
    const/16 v30, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v29, v9

    move/from16 v30, v13

    .line 315
    :cond_4
    :goto_3
    invoke-static/range {v30 .. v30}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v7, v5, v6, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    move/from16 v12, v25

    move-object/from16 v13, v26

    move/from16 v5, v27

    move/from16 v6, v28

    move-object/from16 v9, v29

    goto :goto_1

    :cond_5
    move/from16 v27, v5

    move/from16 v28, v6

    .line 323
    new-instance v5, Lcom/android/launcher3/folder/c;

    iget-object v6, v1, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    .line 324
    invoke-virtual {v6}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    const/4 v12, 0x0

    .line 325
    :goto_4
    iget-boolean v6, v1, Lcom/android/launcher3/model/i;->mStopped:Z

    if-nez v6, :cond_37

    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->moveToNext()Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_37

    .line 327
    :try_start_4
    iget-object v6, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_27
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v6, :cond_6

    :try_start_5
    const-string v6, "User has been deleted"

    .line 329
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v38, v2

    move/from16 v31, v3

    move/from16 v32, v4

    move-object v13, v7

    move/from16 v41, v8

    move-object/from16 v33, v12

    move-object/from16 v7, v20

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    move-object/from16 v44, v15

    move-object v15, v5

    move-object/from16 v5, v44

    goto/16 :goto_2d

    :catch_1
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v31, v3

    move/from16 v32, v4

    move-object/from16 v43, v5

    move-object/from16 v42, v7

    move/from16 v41, v8

    goto/16 :goto_3c

    .line 334
    :cond_6
    :try_start_6
    iget v6, v14, Lcom/android/launcher3/model/g;->ze:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_27
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    packed-switch v6, :pswitch_data_0

    :pswitch_0
    move-object/from16 v38, v2

    move/from16 v31, v3

    move/from16 v32, v4

    move-object/from16 v43, v5

    move-object/from16 v42, v7

    move/from16 v41, v8

    move-object/from16 v33, v12

    move-object v5, v15

    move-object/from16 v7, v20

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    :goto_5
    const/4 v8, 0x1

    goto/16 :goto_3a

    .line 570
    :pswitch_1
    :try_start_7
    iget v6, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v9, 0x5

    if-ne v6, v9, :cond_7

    const/4 v6, 0x1

    goto :goto_6

    :cond_7
    const/4 v6, 0x0

    .line 573
    :goto_6
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v9

    .line 574
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v13
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_d
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move/from16 v31, v3

    .line 577
    :try_start_8
    invoke-static {v13}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_c
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move/from16 v32, v4

    const/4 v4, 0x1

    .line 579
    :try_start_9
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v17

    xor-int/lit8 v17, v17, 0x1

    const/4 v4, 0x2

    .line 581
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v4
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_b
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const/16 v18, 0x1

    xor-int/lit8 v4, v4, 0x1

    if-nez v12, :cond_8

    move-object/from16 v33, v12

    .line 585
    :try_start_a
    iget-object v12, v1, Lcom/android/launcher3/model/i;->zU:Lcom/android/launcher3/compat/b;

    invoke-virtual {v12}, Lcom/android/launcher3/compat/b;->oK()Ljava/util/HashMap;

    move-result-object v12
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_7

    :catch_2
    move-exception v0

    move-object/from16 v38, v2

    move-object/from16 v43, v5

    move-object/from16 v42, v7

    move/from16 v41, v8

    move-object v5, v15

    move-object/from16 v7, v20

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    move-object/from16 v12, v33

    goto/16 :goto_3d

    :cond_8
    move-object/from16 v33, v12

    :goto_7
    move-object/from16 v34, v15

    .line 587
    :try_start_b
    new-instance v15, Lcom/android/launcher3/util/b;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object/from16 v35, v7

    .line 589
    :try_start_c
    invoke-static {v13}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move-object/from16 v36, v5

    :try_start_d
    iget-object v5, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-direct {v15, v7, v5}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 587
    invoke-virtual {v12, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    .line 592
    invoke-static {v5}, Lcom/android/launcher3/model/i;->a(Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result v7
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    if-nez v11, :cond_9

    if-nez v6, :cond_9

    if-eqz v4, :cond_9

    if-nez v7, :cond_9

    .line 595
    :try_start_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Deleting widget that isn\'t installed anymore: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    move/from16 v37, v8

    move-object/from16 v7, v20

    move/from16 v4, v27

    move/from16 v5, v28

    goto/16 :goto_d

    :cond_9
    if-eqz v7, :cond_b

    .line 600
    new-instance v3, Lcom/android/launcher3/af;

    iget-object v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {v3, v9, v5}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 606
    iget v5, v14, Lcom/android/launcher3/model/g;->aef:I

    and-int/lit8 v5, v5, -0x9

    and-int/lit8 v5, v5, -0x3

    if-nez v4, :cond_a

    if-eqz v17, :cond_a

    or-int/lit8 v5, v5, 0x4

    .line 618
    :cond_a
    iput v5, v3, Lcom/android/launcher3/af;->Cn:I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    move/from16 v37, v8

    move-object/from16 v7, v20

    :goto_8
    const/16 v4, 0x20

    goto/16 :goto_b

    :catch_3
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v41, v8

    move-object/from16 v7, v20

    goto/16 :goto_10

    :cond_b
    :try_start_f
    const-string v4, "LoaderTask"

    .line 620
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Widget restore pending id="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    move/from16 v37, v8

    :try_start_10
    iget-wide v7, v14, Lcom/android/launcher3/model/g;->id:J

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " appWidgetId="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " status ="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v14, Lcom/android/launcher3/model/g;->aef:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    new-instance v4, Lcom/android/launcher3/af;

    invoke-direct {v4, v9, v3}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 625
    iget v5, v14, Lcom/android/launcher3/model/g;->aef:I

    iput v5, v4, Lcom/android/launcher3/af;->Cn:I

    .line 626
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_7
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    move-object/from16 v7, v20

    :try_start_11
    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    const/16 v8, 0x8

    .line 628
    invoke-virtual {v14, v8}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v9

    if-eqz v9, :cond_c

    goto :goto_9

    :cond_c
    if-eqz v5, :cond_d

    .line 632
    iget v3, v4, Lcom/android/launcher3/af;->Cn:I

    or-int/2addr v3, v8

    iput v3, v4, Lcom/android/launcher3/af;->Cn:I

    goto :goto_9

    :cond_d
    if-nez v11, :cond_e

    .line 635
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unrestored widget removed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    move/from16 v4, v27

    move/from16 v5, v28

    goto :goto_c

    :cond_e
    :goto_9
    if-nez v5, :cond_f

    const/4 v3, 0x0

    goto :goto_a

    .line 640
    :cond_f
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_a
    iput v3, v4, Lcom/android/launcher3/af;->Co:I

    move-object v3, v4

    goto/16 :goto_8

    .line 642
    :goto_b
    invoke-virtual {v3, v4}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 644
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rp()Landroid/content/Intent;

    move-result-object v4

    iput-object v4, v3, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    .line 647
    :cond_10
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_6
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    move/from16 v4, v27

    .line 648
    :try_start_12
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v5

    iput v5, v3, Lcom/android/launcher3/af;->spanX:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    move/from16 v5, v28

    .line 649
    :try_start_13
    invoke-virtual {v14, v5}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v8

    iput v8, v3, Lcom/android/launcher3/af;->spanY:I

    .line 650
    iget-object v8, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v8, v3, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    .line 652
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rv()Z

    move-result v8

    if-nez v8, :cond_11

    const-string v3, "Widget found where container != CONTAINER_DESKTOP nor CONTAINER_HOTSEAT - ignoring!"

    .line 653
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    :goto_c
    move/from16 v27, v4

    move/from16 v28, v5

    move-object/from16 v20, v7

    move/from16 v3, v31

    move/from16 v4, v32

    move-object/from16 v15, v34

    move-object/from16 v7, v35

    move-object/from16 v5, v36

    move/from16 v8, v37

    goto/16 :goto_4

    :cond_11
    if-nez v6, :cond_13

    .line 659
    iget-object v6, v3, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 660
    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v6

    .line 661
    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    iget v8, v3, Lcom/android/launcher3/af;->Cn:I

    iget v9, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eq v8, v9, :cond_13

    .line 663
    :cond_12
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v8

    const-string v9, "appWidgetProvider"

    .line 664
    invoke-virtual {v8, v9, v6}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object v6

    const-string v8, "restored"

    iget v9, v3, Lcom/android/launcher3/af;->Cn:I

    .line 667
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 666
    invoke-virtual {v6, v8, v9}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object v6

    .line 668
    invoke-virtual {v6}, Lcom/android/launcher3/util/d;->commit()I

    .line 672
    :cond_13
    iget v6, v3, Lcom/android/launcher3/af;->Cn:I

    if-eqz v6, :cond_14

    .line 674
    iget-object v6, v3, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 675
    new-instance v8, Lcom/android/launcher3/model/l;

    invoke-direct {v8, v6}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    iput-object v8, v3, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    .line 676
    iget-object v6, v3, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    iget-object v8, v3, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    iput-object v8, v6, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 677
    iget-object v6, v1, Lcom/android/launcher3/model/i;->pk:Lcom/android/launcher3/t;

    iget-object v8, v3, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    const/4 v9, 0x0

    invoke-virtual {v6, v8, v9}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/model/l;Z)V

    .line 681
    :cond_14
    iget-object v6, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v3, v6}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_4
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    :goto_d
    move-object/from16 v38, v2

    move/from16 v39, v4

    move/from16 v40, v5

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    move/from16 v41, v37

    const/4 v8, 0x1

    goto/16 :goto_3b

    :catch_4
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v39, v4

    move/from16 v40, v5

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    goto/16 :goto_15

    :catch_5
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v39, v4

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    goto :goto_f

    :catch_6
    move-exception v0

    goto :goto_e

    :catch_7
    move-exception v0

    move-object/from16 v7, v20

    :goto_e
    move-object/from16 v38, v2

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    :goto_f
    move/from16 v40, v28

    goto/16 :goto_15

    :catch_8
    move-exception v0

    move-object/from16 v7, v20

    move-object/from16 v38, v2

    move/from16 v41, v8

    :goto_10
    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    goto/16 :goto_19

    :catch_9
    move-exception v0

    goto :goto_11

    :catch_a
    move-exception v0

    move-object/from16 v35, v7

    :goto_11
    move-object/from16 v7, v20

    move-object/from16 v38, v2

    move-object/from16 v43, v5

    move/from16 v41, v8

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    move-object/from16 v5, v34

    goto :goto_14

    :catch_b
    move-exception v0

    goto :goto_13

    :catch_c
    move-exception v0

    goto :goto_12

    :catch_d
    move-exception v0

    move/from16 v31, v3

    :goto_12
    move/from16 v32, v4

    :goto_13
    move-object/from16 v35, v7

    move-object/from16 v33, v12

    move-object/from16 v7, v20

    move-object/from16 v38, v2

    move-object/from16 v43, v5

    move/from16 v41, v8

    move-object v5, v15

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    :goto_14
    move-object/from16 v42, v35

    goto/16 :goto_3d

    :pswitch_2
    move/from16 v31, v3

    move/from16 v32, v4

    move-object/from16 v36, v5

    move-object/from16 v35, v7

    move/from16 v37, v8

    move-object/from16 v33, v12

    move-object/from16 v34, v15

    move-object/from16 v7, v20

    move/from16 v4, v27

    move/from16 v5, v28

    .line 547
    :try_start_14
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-wide v8, v14, Lcom/android/launcher3/model/g;->id:J

    invoke-virtual {v3, v8, v9}, Lcom/android/launcher3/model/c;->z(J)Lcom/android/launcher3/q;

    move-result-object v3

    .line 548
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 551
    iget v6, v14, Lcom/android/launcher3/model/g;->adV:I

    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    const/4 v6, 0x1

    .line 552
    iput v6, v3, Lcom/android/launcher3/q;->spanX:I

    .line 553
    iput v6, v3, Lcom/android/launcher3/q;->spanY:I
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_e
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    move/from16 v6, v37

    .line 554
    :try_start_15
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v8

    iput v8, v3, Lcom/android/launcher3/q;->wV:I

    .line 557
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V

    .line 559
    iget-object v8, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v3, v8}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_f
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    move-object/from16 v38, v2

    move/from16 v39, v4

    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    goto/16 :goto_5

    :catch_e
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v39, v4

    move/from16 v40, v5

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v12, v33

    :goto_15
    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    move/from16 v41, v37

    goto/16 :goto_3d

    :pswitch_3
    move/from16 v31, v3

    move/from16 v32, v4

    move-object/from16 v36, v5

    move-object/from16 v35, v7

    move v6, v8

    move-object/from16 v33, v12

    move-object/from16 v34, v15

    move-object/from16 v7, v20

    move/from16 v4, v27

    move/from16 v5, v28

    .line 338
    :try_start_16
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rp()Landroid/content/Intent;

    move-result-object v3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_26
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    if-nez v3, :cond_15

    :try_start_17
    const-string v3, "Invalid or null intent"

    .line 340
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_f
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    :goto_16
    move-object/from16 v38, v2

    move/from16 v39, v4

    :goto_17
    move/from16 v40, v5

    move/from16 v41, v6

    move/from16 v9, v23

    move-object/from16 v4, v24

    :goto_18
    move-object/from16 v5, v34

    move-object/from16 v13, v35

    move-object/from16 v15, v36

    goto/16 :goto_2d

    :catch_f
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v39, v4

    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v12, v33

    :goto_19
    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    goto/16 :goto_3d

    .line 344
    :cond_15
    :try_start_18
    iget-wide v8, v14, Lcom/android/launcher3/model/g;->aee:J

    invoke-virtual {v2, v8, v9}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_16

    const/16 v8, 0x8

    goto :goto_1a

    :cond_16
    const/4 v8, 0x0

    .line 346
    :goto_1a
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_26
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    if-nez v9, :cond_17

    .line 347
    :try_start_19
    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v12
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_f
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    goto :goto_1b

    :cond_17
    :try_start_1a
    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 349
    :goto_1b
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v13

    iget-object v15, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v13, v15}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_26
    .catchall {:try_start_1a .. :try_end_1a} :catchall_0

    if-nez v13, :cond_19

    .line 350
    :try_start_1b
    iget v13, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v15, 0x1

    if-ne v13, v15, :cond_18

    const-string v3, "Legacy shortcuts are only allowed for default user"

    .line 351
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    goto :goto_16

    .line 353
    :cond_18
    iget v13, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eqz v13, :cond_19

    const-string v3, "Restore from managed profile not supported"

    .line 355
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_f
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    goto :goto_16

    .line 359
    :cond_19
    :try_start_1c
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_26
    .catchall {:try_start_1c .. :try_end_1c} :catchall_0

    if-eqz v13, :cond_1a

    :try_start_1d
    iget v13, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v15, 0x1

    if-eq v13, v15, :cond_1a

    const-string v3, "Only legacy shortcuts can have null package"

    .line 361
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_f
    .catchall {:try_start_1d .. :try_end_1d} :catchall_0

    goto :goto_16

    .line 367
    :cond_1a
    :try_start_1e
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_26
    .catchall {:try_start_1e .. :try_end_1e} :catchall_0

    if-nez v13, :cond_1c

    :try_start_1f
    iget-object v13, v1, Lcom/android/launcher3/model/i;->xo:Lcom/android/launcher3/compat/i;

    iget-object v15, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 368
    invoke-virtual {v13, v12, v15}, Lcom/android/launcher3/compat/i;->g(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v13
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_0

    if-eqz v13, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v13, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v13, 0x1

    :goto_1d
    if-eqz v9, :cond_20

    if-eqz v13, :cond_20

    .line 375
    :try_start_20
    iget-object v15, v1, Lcom/android/launcher3/model/i;->xo:Lcom/android/launcher3/compat/i;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_12
    .catchall {:try_start_20 .. :try_end_20} :catchall_0

    move-object/from16 v38, v2

    :try_start_21
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v15, v9, v2}, Lcom/android/launcher3/compat/i;->d(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    move-result v2
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_11
    .catchall {:try_start_21 .. :try_end_21} :catchall_0

    if-eqz v2, :cond_1d

    .line 377
    :try_start_22
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_10
    .catchall {:try_start_22 .. :try_end_22} :catchall_0

    goto/16 :goto_23

    :catch_10
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    goto :goto_20

    :cond_1d
    const/4 v2, 0x2

    .line 379
    :try_start_23
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 382
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v10, v12, v2}, Lcom/android/launcher3/util/t;->l(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_1e

    const/4 v2, 0x0

    .line 384
    iput v2, v14, Lcom/android/launcher3/model/g;->aef:I

    .line 385
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v9

    const-string v15, "intent"
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_11
    .catchall {:try_start_23 .. :try_end_23} :catchall_0

    move/from16 v39, v4

    .line 387
    :try_start_24
    invoke-virtual {v3, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    .line 385
    invoke-virtual {v9, v15, v4}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object v2

    .line 387
    invoke-virtual {v2}, Lcom/android/launcher3/util/d;->commit()I

    .line 388
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    goto :goto_24

    :cond_1e
    move/from16 v39, v4

    const-string v2, "Unable to find a launch target"

    .line 390
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    goto/16 :goto_17

    :cond_1f
    move/from16 v39, v4

    .line 396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid component removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_13
    .catchall {:try_start_24 .. :try_end_24} :catchall_0

    goto/16 :goto_17

    :catch_11
    move-exception v0

    goto :goto_1e

    :catch_12
    move-exception v0

    move-object/from16 v38, v2

    :goto_1e
    move/from16 v39, v4

    :goto_1f
    move-object v2, v0

    :goto_20
    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    :goto_21
    move-object/from16 v12, v33

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    :goto_22
    const/4 v8, 0x1

    goto/16 :goto_3e

    :cond_20
    move-object/from16 v38, v2

    :goto_23
    move/from16 v39, v4

    .line 404
    :goto_24
    :try_start_25
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_0

    if-nez v2, :cond_26

    if-nez v13, :cond_26

    .line 408
    :try_start_26
    iget v2, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_14
    .catchall {:try_start_26 .. :try_end_26} :catchall_0

    if-eqz v2, :cond_23

    :try_start_27
    const-string v2, "LoaderTask"

    .line 411
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "package not yet restored: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    .line 413
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v4

    if-eqz v4, :cond_21

    goto/16 :goto_27

    .line 415
    :cond_21
    invoke-virtual {v7, v12}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 417
    iget v4, v14, Lcom/android/launcher3/model/g;->aef:I

    or-int/2addr v2, v4

    iput v2, v14, Lcom/android/launcher3/model/g;->aef:I

    .line 418
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/util/d;->commit()I

    goto/16 :goto_27

    .line 420
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unrestored app removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_13
    .catchall {:try_start_27 .. :try_end_27} :catchall_0

    goto/16 :goto_17

    :catch_13
    move-exception v0

    goto :goto_1f

    .line 423
    :cond_23
    :try_start_28
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v10, v12, v2}, Lcom/android/launcher3/util/t;->j(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_24

    or-int/lit8 v8, v8, 0x2

    move-object/from16 v4, v24

    :goto_25
    const/4 v2, 0x1

    goto :goto_28

    :cond_24
    if-nez v25, :cond_25

    const-string v2, "LoaderTask"

    .line 431
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Missing pkg, will check later: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_14
    .catchall {:try_start_28 .. :try_end_28} :catchall_0

    move-object/from16 v4, v24

    :try_start_29
    invoke-virtual {v4, v2, v12}, Lcom/android/launcher3/util/r;->addToList(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_25

    :cond_25
    move-object/from16 v4, v24

    .line 437
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid package removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_15
    .catchall {:try_start_29 .. :try_end_29} :catchall_0

    move/from16 v40, v5

    move/from16 v41, v6

    move/from16 v9, v23

    goto/16 :goto_18

    :catch_14
    move-exception v0

    move-object/from16 v4, v24

    :goto_26
    move-object v2, v0

    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    goto/16 :goto_21

    :cond_26
    :goto_27
    move-object/from16 v4, v24

    const/4 v2, 0x0

    .line 442
    :goto_28
    :try_start_2a
    iget v9, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_24
    .catchall {:try_start_2a .. :try_end_2a} :catchall_0

    and-int/lit8 v9, v9, 0x10

    if-eqz v9, :cond_27

    const/4 v13, 0x0

    :cond_27
    if-eqz v13, :cond_28

    .line 449
    :try_start_2b
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_15
    .catchall {:try_start_2b .. :try_end_2b} :catchall_0

    goto :goto_29

    :catch_15
    move-exception v0

    goto :goto_26

    .line 452
    :cond_28
    :goto_29
    :try_start_2c
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rv()Z

    move-result v9
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_24
    .catchall {:try_start_2c .. :try_end_2c} :catchall_0

    if-nez v9, :cond_29

    move/from16 v9, v23

    .line 453
    :try_start_2d
    invoke-virtual {v14, v9}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v13
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_17
    .catchall {:try_start_2d .. :try_end_2d} :catchall_0

    move-object/from16 v15, v36

    :try_start_2e
    invoke-virtual {v15, v13}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v13
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_16
    .catchall {:try_start_2e .. :try_end_2e} :catchall_0

    if-nez v13, :cond_2a

    move/from16 v40, v5

    const/4 v13, 0x1

    goto :goto_2b

    :catch_16
    move-exception v0

    move-object v2, v0

    move/from16 v40, v5

    :goto_2a
    move/from16 v41, v6

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v12, v33

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    goto/16 :goto_22

    :catch_17
    move-exception v0

    move-object v2, v0

    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    goto/16 :goto_21

    :cond_29
    move/from16 v9, v23

    move-object/from16 v15, v36

    :cond_2a
    move/from16 v40, v5

    const/4 v13, 0x0

    .line 455
    :goto_2b
    :try_start_2f
    iget v5, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_23
    .catchall {:try_start_2f .. :try_end_2f} :catchall_0

    if-eqz v5, :cond_2b

    .line 457
    :try_start_30
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->f(Landroid/content/Intent;)Lcom/android/launcher3/bb;

    move-result-object v2
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_18
    .catchall {:try_start_30 .. :try_end_30} :catchall_0

    :goto_2c
    move/from16 v41, v6

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    goto/16 :goto_33

    :catch_18
    move-exception v0

    move-object v2, v0

    goto :goto_2a

    .line 458
    :cond_2b
    :try_start_31
    iget v5, v14, Lcom/android/launcher3/model/g;->ze:I
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_23
    .catchall {:try_start_31 .. :try_end_31} :catchall_0

    if-nez v5, :cond_2c

    .line 460
    :try_start_32
    invoke-virtual {v14, v3, v2, v13}, Lcom/android/launcher3/model/g;->a(Landroid/content/Intent;ZZ)Lcom/android/launcher3/bb;

    move-result-object v2
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_18
    .catchall {:try_start_32 .. :try_end_32} :catchall_0

    goto :goto_2c

    .line 462
    :cond_2c
    :try_start_33
    iget v2, v14, Lcom/android/launcher3/model/g;->ze:I
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_23
    .catchall {:try_start_33 .. :try_end_33} :catchall_0

    const/4 v5, 0x6

    if-ne v2, v5, :cond_30

    .line 465
    :try_start_34
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-static {v3, v2}, Lcom/android/launcher3/shortcuts/f;->c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v2
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_1f
    .catchall {:try_start_34 .. :try_end_34} :catchall_0

    move/from16 v41, v6

    .line 466
    :try_start_35
    iget-wide v5, v14, Lcom/android/launcher3/model/g;->aee:J
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_1e
    .catchall {:try_start_35 .. :try_end_35} :catchall_0

    move-object/from16 v13, v35

    :try_start_36
    invoke-virtual {v13, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_1d
    .catchall {:try_start_36 .. :try_end_36} :catchall_0

    if-eqz v5, :cond_2f

    move-object/from16 v5, v34

    .line 468
    :try_start_37
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/shortcuts/e;
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_1c
    .catchall {:try_start_37 .. :try_end_37} :catchall_0

    if-nez v2, :cond_2d

    :try_start_38
    const-string v2, "Pinned shortcut not found"

    .line 471
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_19
    .catchall {:try_start_38 .. :try_end_38} :catchall_0

    :goto_2d
    move-object/from16 v24, v4

    move-object/from16 v20, v7

    move/from16 v23, v9

    move-object v7, v13

    move/from16 v3, v31

    move/from16 v4, v32

    move-object/from16 v12, v33

    move-object/from16 v2, v38

    move/from16 v27, v39

    move/from16 v28, v40

    move/from16 v8, v41

    move-object/from16 v44, v15

    move-object v15, v5

    move-object/from16 v5, v44

    goto/16 :goto_4

    :catch_19
    move-exception v0

    move-object v2, v0

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    goto/16 :goto_31

    .line 474
    :cond_2d
    :try_start_39
    new-instance v3, Lcom/android/launcher3/bb;
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_1c
    .catchall {:try_start_39 .. :try_end_39} :catchall_0

    move-object/from16 v6, v22

    :try_start_3a
    invoke-direct {v3, v2, v6}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_1b
    .catchall {:try_start_3a .. :try_end_3a} :catchall_0

    move-object/from16 v42, v13

    .line 476
    :try_start_3b
    new-instance v13, Lcom/android/launcher3/model/i$1;

    invoke-direct {v13, v1, v14, v3}, Lcom/android/launcher3/model/i$1;-><init>(Lcom/android/launcher3/model/i;Lcom/android/launcher3/model/g;Lcom/android/launcher3/bb;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_1a
    .catchall {:try_start_3b .. :try_end_3b} :catchall_0

    move-object/from16 v43, v15

    const/4 v15, 0x1

    .line 485
    :try_start_3c
    invoke-static {v2, v6, v15, v13}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;ZLcom/android/launcher3/util/w;)Landroid/graphics/Bitmap;

    move-result-object v13

    iput-object v13, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 488
    invoke-virtual {v2}, Lcom/android/launcher3/shortcuts/e;->getPackage()Ljava/lang/String;

    move-result-object v2

    iget-object v13, v3, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 487
    invoke-virtual {v10, v2, v13}, Lcom/android/launcher3/util/t;->k(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 489
    iget v2, v3, Lcom/android/launcher3/bb;->pt:I

    or-int/lit8 v2, v2, 0x4

    iput v2, v3, Lcom/android/launcher3/bb;->pt:I

    .line 491
    :cond_2e
    iget-object v2, v3, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    move-object/from16 v44, v3

    move-object v3, v2

    move-object/from16 v2, v44

    goto/16 :goto_33

    :catch_1a
    move-exception v0

    goto :goto_2e

    :catch_1b
    move-exception v0

    move-object/from16 v42, v13

    :goto_2e
    move-object/from16 v43, v15

    goto :goto_30

    :catch_1c
    move-exception v0

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    goto :goto_30

    :cond_2f
    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    .line 494
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rq()Lcom/android/launcher3/bb;

    move-result-object v2

    .line 495
    iget v13, v2, Lcom/android/launcher3/bb;->pt:I

    const/16 v15, 0x20

    or-int/2addr v13, v15

    iput v13, v2, Lcom/android/launcher3/bb;->pt:I
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_20
    .catchall {:try_start_3c .. :try_end_3c} :catchall_0

    goto/16 :goto_33

    :catch_1d
    move-exception v0

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    goto :goto_30

    :catch_1e
    move-exception v0

    goto :goto_2f

    :catch_1f
    move-exception v0

    move/from16 v41, v6

    :goto_2f
    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    :goto_30
    move-object v2, v0

    :goto_31
    move-object/from16 v12, v33

    goto/16 :goto_22

    :cond_30
    move/from16 v41, v6

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    .line 498
    :try_start_3d
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rq()Lcom/android/launcher3/bb;

    move-result-object v2

    .line 501
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_3d} :catch_21
    .catchall {:try_start_3d .. :try_end_3d} :catchall_0

    if-nez v13, :cond_31

    :try_start_3e
    iget-object v13, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 502
    invoke-virtual {v10, v12, v13}, Lcom/android/launcher3/util/t;->k(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v13
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3e} :catch_20
    .catchall {:try_start_3e .. :try_end_3e} :catchall_0

    if-eqz v13, :cond_31

    or-int/lit8 v8, v8, 0x4

    goto :goto_32

    :catch_20
    move-exception v0

    goto :goto_30

    .line 509
    :cond_31
    :goto_32
    :try_start_3f
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v13
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_3f} :catch_21
    .catchall {:try_start_3f .. :try_end_3f} :catchall_0

    if-eqz v13, :cond_32

    .line 510
    :try_start_40
    invoke-virtual {v3}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v13

    if-eqz v13, :cond_32

    .line 511
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v13

    const-string v15, "android.intent.action.MAIN"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_32

    .line 512
    invoke-virtual {v3}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v13

    const-string v15, "android.intent.category.LAUNCHER"

    invoke-interface {v13, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_32

    const/high16 v13, 0x10200000

    .line 513
    invoke-virtual {v3, v13}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_40} :catch_20
    .catchall {:try_start_40 .. :try_end_40} :catchall_0

    :cond_32
    :goto_33
    if-eqz v2, :cond_36

    .line 520
    :try_start_41
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 522
    iput-object v3, v2, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 523
    invoke-virtual {v14, v9}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v13

    iput v13, v2, Lcom/android/launcher3/bb;->zh:I

    const/4 v13, 0x1

    .line 524
    iput v13, v2, Lcom/android/launcher3/bb;->spanX:I

    .line 525
    iput v13, v2, Lcom/android/launcher3/bb;->spanY:I

    .line 526
    iget v13, v2, Lcom/android/launcher3/bb;->pt:I

    or-int/2addr v8, v13

    iput v8, v2, Lcom/android/launcher3/bb;->pt:I

    if-eqz v11, :cond_33

    .line 527
    invoke-static {v6, v3}, Lcom/android/launcher3/bf;->f(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 528
    iget v3, v2, Lcom/android/launcher3/bb;->pt:I
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_41} :catch_21
    .catchall {:try_start_41 .. :try_end_41} :catchall_0

    const/4 v8, 0x1

    or-int/2addr v3, v8

    :try_start_42
    iput v3, v2, Lcom/android/launcher3/bb;->pt:I

    goto :goto_34

    :cond_33
    const/4 v8, 0x1

    .line 531
    :goto_34
    iget v3, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eqz v3, :cond_35

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_35

    .line 532
    invoke-virtual {v7, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_34

    .line 534
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/bb;->aw(I)V

    goto :goto_35

    .line 536
    :cond_34
    iget v3, v2, Lcom/android/launcher3/bb;->status:I

    and-int/lit8 v3, v3, -0x5

    iput v3, v2, Lcom/android/launcher3/bb;->status:I

    .line 540
    :cond_35
    :goto_35
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v2, v3}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V

    goto :goto_3a

    :catch_21
    move-exception v0

    goto :goto_38

    :cond_36
    const/4 v8, 0x1

    .line 542
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Unexpected null ShortcutInfo"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_42} :catch_22
    .catchall {:try_start_42 .. :try_end_42} :catchall_0

    :catch_22
    move-exception v0

    goto :goto_39

    :catch_23
    move-exception v0

    move/from16 v41, v6

    move-object/from16 v43, v15

    move-object/from16 v6, v22

    move-object/from16 v5, v34

    move-object/from16 v42, v35

    goto :goto_38

    :catch_24
    move-exception v0

    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    goto :goto_37

    :catch_25
    move-exception v0

    goto :goto_36

    :catch_26
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v39, v4

    :goto_36
    move/from16 v40, v5

    move/from16 v41, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    :goto_37
    move-object/from16 v5, v34

    move-object/from16 v42, v35

    move-object/from16 v43, v36

    :goto_38
    const/4 v8, 0x1

    :goto_39
    move-object v2, v0

    move-object/from16 v12, v33

    goto :goto_3e

    :goto_3a
    move-object/from16 v12, v33

    :goto_3b
    move-object/from16 v24, v4

    move-object v15, v5

    move-object/from16 v22, v6

    move-object/from16 v20, v7

    move/from16 v23, v9

    move/from16 v3, v31

    move/from16 v4, v32

    move-object/from16 v2, v38

    move/from16 v27, v39

    move/from16 v28, v40

    move/from16 v8, v41

    move-object/from16 v7, v42

    move-object/from16 v5, v43

    goto/16 :goto_4

    :catch_27
    move-exception v0

    move-object/from16 v38, v2

    move/from16 v31, v3

    move/from16 v32, v4

    move-object/from16 v43, v5

    move-object/from16 v42, v7

    move/from16 v41, v8

    move-object/from16 v33, v12

    :goto_3c
    move-object v5, v15

    move-object/from16 v7, v20

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move/from16 v39, v27

    move/from16 v40, v28

    :goto_3d
    const/4 v8, 0x1

    move-object v2, v0

    :goto_3e
    :try_start_43
    const-string v3, "LoaderTask"

    const-string v13, "Desktop items loading interrupted"

    .line 688
    invoke-static {v3, v13, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_0

    goto :goto_3b

    :cond_37
    move-object v5, v15

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    .line 692
    :try_start_44
    invoke-static {v14}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 696
    iget-boolean v2, v1, Lcom/android/launcher3/model/i;->mStopped:Z

    if-eqz v2, :cond_38

    .line 697
    iget-object v2, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v2}, Lcom/android/launcher3/model/c;->clear()V

    .line 698
    monitor-exit v16

    return-void

    .line 702
    :cond_38
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rs()Z

    move-result v2

    if-eqz v2, :cond_3a

    const-string v2, "delete_empty_folders"

    move-object/from16 v3, v21

    .line 705
    invoke-static {v3, v2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const-string v7, "value"

    .line 707
    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 708
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 709
    iget-object v9, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    iget-object v10, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v10, v10, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v10, v7, v8}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 710
    iget-object v9, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v9, v7, v8}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 711
    iget-object v9, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v9, v7, v8}, Lcom/android/launcher3/util/n;->remove(J)V

    goto :goto_3f

    :cond_39
    const-string v2, "remove_ghost_widgets"

    .line 715
    invoke-static {v3, v2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    .line 721
    :cond_3a
    invoke-static {v6}, Lcom/android/launcher3/InstallShortcutReceiver;->N(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v2

    .line 722
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3b
    :goto_40
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/shortcuts/f;

    .line 723
    iget-object v7, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v7, v7, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/MutableInt;

    if-eqz v7, :cond_3c

    .line 724
    iget v7, v7, Landroid/util/MutableInt;->value:I

    if-nez v7, :cond_3b

    .line 725
    :cond_3c
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3b

    .line 727
    iget-object v7, v1, Lcom/android/launcher3/model/i;->aez:Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {v7, v5}, Lcom/android/launcher3/shortcuts/a;->a(Lcom/android/launcher3/shortcuts/f;)V

    goto :goto_40

    .line 731
    :cond_3d
    new-instance v2, Lcom/android/launcher3/folder/c;

    iget-object v3, v1, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    .line 732
    invoke-virtual {v3}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    .line 734
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_41
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_41

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/q;

    .line 735
    iget-object v7, v5, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    sget-object v8, Lcom/android/launcher3/folder/Folder;->YZ:Ljava/util/Comparator;

    invoke-static {v7, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 736
    invoke-virtual {v2, v5}, Lcom/android/launcher3/folder/c;->b(Lcom/android/launcher3/q;)V

    .line 739
    iget-object v5, v5, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :cond_3e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_40

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/bb;

    .line 740
    iget-boolean v9, v8, Lcom/android/launcher3/bb;->zj:Z

    if-eqz v9, :cond_3f

    iget v9, v8, Lcom/android/launcher3/bb;->ze:I

    if-nez v9, :cond_3f

    iget v9, v8, Lcom/android/launcher3/bb;->zh:I

    .line 742
    invoke-virtual {v2, v9}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v9

    if-eqz v9, :cond_3f

    .line 743
    iget-object v9, v1, Lcom/android/launcher3/model/i;->pk:Lcom/android/launcher3/t;

    const/4 v10, 0x0

    invoke-virtual {v9, v8, v10}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_42

    :cond_3f
    const/4 v10, 0x0

    :goto_42
    const/16 v8, 0x9

    if-lt v7, v8, :cond_3e

    goto :goto_41

    :cond_40
    const/4 v10, 0x0

    goto :goto_41

    .line 753
    :cond_41
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->ru()V

    if-nez v25, :cond_42

    .line 754
    invoke-virtual {v4}, Lcom/android/launcher3/util/r;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_42

    .line 755
    new-instance v2, Lcom/android/launcher3/model/SdCardAvailableReceiver;

    iget-object v3, v1, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-direct {v2, v3, v4}, Lcom/android/launcher3/model/SdCardAvailableReceiver;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/r;)V

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/os/Handler;

    .line 759
    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v5, 0x0

    .line 755
    invoke-virtual {v6, v2, v3, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 763
    :cond_42
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 764
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_43
    :goto_43
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 765
    iget-wide v7, v4, Lcom/android/launcher3/aa;->tG:J

    .line 766
    iget-wide v4, v4, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v9, -0x64

    cmp-long v11, v4, v9

    if-nez v11, :cond_43

    .line 767
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 768
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_43

    .line 773
    :cond_44
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eqz v3, :cond_45

    .line 774
    iget-object v3, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 775
    iget-object v2, v1, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v6, v2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 777
    :cond_45
    monitor-exit v16

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 692
    invoke-static {v14}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 693
    throw v2

    :catchall_1
    move-exception v0

    move-object/from16 v16, v8

    :goto_44
    move-object v2, v0

    .line 777
    monitor-exit v16
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_2

    throw v2

    :catchall_2
    move-exception v0

    goto :goto_44

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method protected rF()V
    .locals 8

    .line 807
    iget-object v0, p0, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v0

    .line 810
    iget-object v1, p0, Lcom/android/launcher3/model/i;->CN:Lcom/android/launcher3/b;

    invoke-virtual {v1}, Lcom/android/launcher3/b;->clear()V

    .line 811
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 814
    iget-object v2, p0, Lcom/android/launcher3/model/i;->xo:Lcom/android/launcher3/compat/i;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 822
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 825
    :cond_0
    iget-object v3, p0, Lcom/android/launcher3/model/i;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v3, v1}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v3

    const/4 v4, 0x0

    .line 827
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 828
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/compat/f;

    .line 830
    iget-object v6, p0, Lcom/android/launcher3/model/i;->CN:Lcom/android/launcher3/b;

    new-instance v7, Lcom/android/launcher3/e;

    invoke-direct {v7, v5, v1, v3}, Lcom/android/launcher3/e;-><init>(Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;Z)V

    invoke-virtual {v6, v7, v5}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 833
    :cond_1
    iget-object v3, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v3}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2, v1}, Lcom/android/launcher3/util/q;->a(Landroid/content/Context;Ljava/util/List;Landroid/os/UserHandle;)V

    goto :goto_0

    :cond_2
    :goto_2
    return-void

    .line 845
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/model/i;->CN:Lcom/android/launcher3/b;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    return-void
.end method

.method public run()V
    .locals 4

    .line 138
    monitor-enter p0

    .line 140
    :try_start_0
    iget-boolean v0, p0, Lcom/android/launcher3/model/i;->mStopped:Z

    if-eqz v0, :cond_0

    .line 141
    monitor-exit p0

    return-void

    .line 143
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 145
    :try_start_1
    iget-object v0, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/android/launcher3/model/i;)Lcom/android/launcher3/LauncherModel$c;

    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v1, 0x0

    .line 148
    :try_start_2
    iget-object v2, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kC()V

    .line 150
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rD()V

    .line 152
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 154
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    invoke-virtual {v2}, Lcom/android/launcher3/model/h;->rw()V

    .line 161
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rA()V

    .line 163
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 167
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rF()V

    .line 170
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 171
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    invoke-virtual {v2}, Lcom/android/launcher3/model/h;->ry()V

    .line 173
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 175
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rE()V

    .line 182
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rA()V

    .line 184
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 188
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rG()V

    .line 190
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 192
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    invoke-virtual {v2}, Lcom/android/launcher3/model/h;->rx()V

    .line 196
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rA()V

    .line 197
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 201
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    iget-object v3, p0, Lcom/android/launcher3/model/i;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2, v3, v1}, Lcom/android/launcher3/model/q;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V

    .line 203
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 205
    iget-object v2, p0, Lcom/android/launcher3/model/i;->aey:Lcom/android/launcher3/model/h;

    invoke-virtual {v2}, Lcom/android/launcher3/model/h;->rz()V

    .line 209
    invoke-virtual {p0}, Lcom/android/launcher3/model/i;->rA()V

    .line 210
    invoke-direct {p0}, Lcom/android/launcher3/model/i;->rB()V

    .line 212
    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel$c;->commit()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_3

    .line 213
    :try_start_3
    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel$c;->close()V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catchall_0
    move-exception v2

    goto :goto_0

    :catch_0
    move-exception v1

    .line 145
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    .line 213
    :try_start_5
    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel$c;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel$c;->close()V

    :cond_2
    :goto_1
    throw v2
    :try_end_6
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    :cond_3
    :goto_2
    return-void

    :catchall_1
    move-exception v0

    .line 143
    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0
.end method
