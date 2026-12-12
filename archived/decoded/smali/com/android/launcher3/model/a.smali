.class public Lcom/android/launcher3/model/a;
.super Lcom/android/launcher3/model/b;
.source "AddWorkspaceItemsTask.java"


# instance fields
.field protected final acE:Lcom/android/launcher3/util/w;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/w<",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lcom/android/launcher3/aa;",
            "Ljava/lang/Object;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/util/w;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/w<",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lcom/android/launcher3/aa;",
            "Ljava/lang/Object;",
            ">;>;>;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/android/launcher3/model/a;->acE:Lcom/android/launcher3/util/w;

    return-void
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Ljava/util/ArrayList;Ljava/util/ArrayList;II)Landroid/util/Pair;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/ad;",
            "Lcom/android/launcher3/model/c;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    .line 240
    new-instance v2, Landroid/util/LongSparseArray;

    invoke-direct {v2}, Landroid/util/LongSparseArray;-><init>()V

    .line 243
    monitor-enter p2

    .line 244
    :try_start_0
    iget-object v3, v1, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 245
    iget-wide v5, v4, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v7, -0x64

    cmp-long v9, v5, v7

    if-nez v9, :cond_0

    .line 246
    iget-wide v5, v4, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v2, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    if-nez v5, :cond_1

    .line 248
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 249
    iget-wide v6, v4, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v2, v6, v7, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 251
    :cond_1
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 254
    :cond_2
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x0

    const/4 v1, 0x2

    .line 258
    new-array v1, v1, [I

    const/4 v5, 0x0

    .line 261
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 263
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/4 v12, 0x1

    xor-int/2addr v6, v12

    if-ge v6, v11, :cond_3

    .line 265
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 267
    invoke-virtual {v2, v3, v4}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/ArrayList;

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object v8, v1

    move/from16 v9, p5

    move/from16 v10, p6

    .line 266
    invoke-virtual/range {v5 .. v10}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v5

    move-wide v15, v3

    move v3, v5

    move-wide v4, v15

    goto :goto_1

    :cond_3
    move-wide v4, v3

    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_6

    move-wide v5, v4

    const/4 v4, 0x1

    :goto_2
    if-ge v4, v11, :cond_5

    .line 273
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    .line 275
    invoke-virtual {v2, v13, v14}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/ArrayList;

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object v8, v1

    move/from16 v9, p5

    move/from16 v10, p6

    .line 274
    invoke-virtual/range {v5 .. v10}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v4, v4, 0x1

    move-wide v5, v13

    goto :goto_2

    :cond_5
    move-wide v13, v5

    goto :goto_3

    :cond_6
    move-wide v13, v4

    :goto_3
    if-nez v3, :cond_8

    .line 285
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "generate_new_screen_id"

    invoke-static {v3, v4}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "value"

    .line 287
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    .line 290
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v3, p4

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 295
    invoke-virtual {v2, v13, v14}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/util/ArrayList;

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object v8, v1

    move/from16 v9, p5

    move/from16 v10, p6

    .line 294
    invoke-virtual/range {v5 .. v10}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    .line 296
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Can\'t find space to add the item"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 299
    :cond_8
    :goto_4
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    .line 254
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 25

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    .line 61
    iget-object v0, v8, Lcom/android/launcher3/model/a;->acE:Lcom/android/launcher3/util/w;

    invoke-virtual {v0}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 62
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 65
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 67
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 68
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 69
    new-instance v13, Landroid/util/ArrayMap;

    invoke-direct {v13}, Landroid/util/ArrayMap;-><init>()V

    .line 74
    invoke-static {v10}, Lcom/android/launcher3/LauncherModel;->Y(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v14

    .line 75
    monitor-enter p2

    .line 77
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 78
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v15, 0x1

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 79
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/launcher3/aa;

    .line 80
    iget v4, v3, Lcom/android/launcher3/aa;->ze:I

    if-eqz v4, :cond_2

    iget v4, v3, Lcom/android/launcher3/aa;->ze:I

    if-ne v4, v15, :cond_3

    .line 83
    :cond_2
    invoke-virtual {v3}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v4

    iget-object v5, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v8, v9, v4, v5}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/model/c;Landroid/content/Intent;Landroid/os/UserHandle;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    .line 88
    :cond_3
    iget v4, v3, Lcom/android/launcher3/aa;->ze:I

    if-nez v4, :cond_7

    .line 89
    instance-of v4, v3, Lcom/android/launcher3/e;

    if-eqz v4, :cond_4

    .line 90
    check-cast v3, Lcom/android/launcher3/e;

    invoke-virtual {v3}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v3

    .line 93
    :cond_4
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    iget-object v5, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v4, v5}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 95
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    instance-of v4, v4, Landroid/content/pm/LauncherActivityInfo;

    if-nez v4, :cond_5

    goto :goto_0

    .line 99
    :cond_5
    iget-object v4, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v13, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/util/q$a;

    if-nez v4, :cond_6

    .line 101
    new-instance v4, Lcom/android/launcher3/util/q$a;

    iget-object v5, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {v4, v10, v5, v9}, Lcom/android/launcher3/util/q$a;-><init>(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/launcher3/model/c;)V

    .line 102
    iget-object v5, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v13, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    :cond_6
    check-cast v3, Lcom/android/launcher3/bb;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v4, v3, v2}, Lcom/android/launcher3/util/q$a;->a(Lcom/android/launcher3/bb;Landroid/content/pm/LauncherActivityInfo;)Lcom/android/launcher3/aa;

    move-result-object v3

    :cond_7
    if-eqz v3, :cond_1

    .line 109
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 113
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/android/launcher3/aa;

    .line 115
    iget v6, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v5, v7, Lcom/android/launcher3/aa;->spanY:I

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v14

    move/from16 v16, v5

    move-object v5, v12

    move-object v15, v7

    move/from16 v7, v16

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Ljava/util/ArrayList;Ljava/util/ArrayList;II)Landroid/util/Pair;

    move-result-object v1

    .line 117
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    .line 118
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, [I

    .line 121
    instance-of v2, v15, Lcom/android/launcher3/bb;

    if-nez v2, :cond_b

    instance-of v2, v15, Lcom/android/launcher3/q;

    if-nez v2, :cond_b

    instance-of v2, v15, Lcom/android/launcher3/af;

    if-eqz v2, :cond_9

    goto :goto_2

    .line 124
    :cond_9
    instance-of v2, v15, Lcom/android/launcher3/e;

    if-eqz v2, :cond_a

    .line 125
    move-object v7, v15

    check-cast v7, Lcom/android/launcher3/e;

    invoke-virtual {v7}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v7

    move-object v15, v7

    goto :goto_2

    .line 127
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unexpected info type"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_b
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/model/a;->jz()Lcom/android/launcher3/model/j;

    move-result-object v17

    const-wide/16 v19, -0x64

    const/4 v2, 0x0

    aget v23, v1, v2

    const/4 v2, 0x1

    aget v24, v1, v2

    move-object/from16 v18, v15

    invoke-virtual/range {v17 .. v24}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    .line 136
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v15, 0x1

    goto :goto_1

    .line 138
    :cond_c
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    invoke-virtual {v8, v10, v14}, Lcom/android/launcher3/model/a;->b(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 143
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 144
    new-instance v0, Lcom/android/launcher3/model/a$1;

    invoke-direct {v0, v8, v11, v12}, Lcom/android/launcher3/model/a$1;-><init>(Lcom/android/launcher3/model/a;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {v8, v0}, Lcom/android/launcher3/model/a;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 166
    :cond_d
    invoke-virtual {v13}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/q$a;

    .line 167
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/model/a;->jz()Lcom/android/launcher3/model/j;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/util/q$a;->a(Lcom/android/launcher3/model/j;)V

    goto :goto_3

    :cond_e
    return-void

    :catchall_0
    move-exception v0

    .line 138
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/ad;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;[III)Z"
        }
    .end annotation

    .line 305
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object p1

    .line 307
    new-instance v0, Lcom/android/launcher3/util/h;

    iget v1, p1, Lcom/android/launcher3/y;->numColumns:I

    iget p1, p1, Lcom/android/launcher3/y;->numRows:I

    invoke-direct {v0, v1, p1}, Lcom/android/launcher3/util/h;-><init>(II)V

    if-eqz p2, :cond_0

    .line 309
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/aa;

    const/4 v1, 0x1

    .line 310
    invoke-virtual {v0, p2, v1}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    goto :goto_0

    .line 313
    :cond_0
    invoke-virtual {v0, p3, p4, p5}, Lcom/android/launcher3/util/h;->b([III)Z

    move-result p1

    return p1
.end method

.method protected a(Lcom/android/launcher3/model/c;Landroid/content/Intent;Landroid/os/UserHandle;)Z
    .locals 11

    const/4 v0, 0x1

    if-nez p2, :cond_0

    return v0

    .line 185
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 188
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 189
    invoke-virtual {p2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 190
    invoke-virtual {p2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    .line 191
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v5, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 193
    :cond_1
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    .line 194
    invoke-virtual {p2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 198
    :cond_2
    invoke-virtual {p2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    .line 199
    invoke-virtual {p2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v1

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    .line 202
    :goto_0
    invoke-static {p2}, Lcom/android/launcher3/bf;->e(Landroid/content/Intent;)Z

    move-result v5

    .line 203
    monitor-enter p1

    .line 204
    :try_start_0
    iget-object v6, p1, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v6}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/aa;

    .line 205
    instance-of v8, v7, Lcom/android/launcher3/bb;

    if-eqz v8, :cond_3

    .line 206
    move-object v8, v7

    check-cast v8, Lcom/android/launcher3/bb;

    .line 207
    invoke-virtual {v7}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v9

    if-eqz v9, :cond_3

    iget-object v9, v8, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {v9, p3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 208
    new-instance v9, Landroid/content/Intent;

    invoke-virtual {v7}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-direct {v9, v7}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 209
    invoke-virtual {p2}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    .line 210
    invoke-virtual {v9, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v7

    .line 211
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_1

    :cond_4
    if-eqz v5, :cond_3

    .line 217
    invoke-virtual {v8}, Lcom/android/launcher3/bb;->mr()Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v7, 0x2

    .line 218
    invoke-virtual {v8, v7}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 219
    invoke-virtual {v8}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_3

    if-eqz v1, :cond_3

    .line 221
    invoke-virtual {v8}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 222
    monitor-exit p1

    return v0

    .line 212
    :cond_5
    :goto_1
    monitor-exit p1

    return v0

    .line 227
    :cond_6
    monitor-exit p1

    return v3

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method protected b(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 172
    invoke-static {p1, p2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void
.end method
