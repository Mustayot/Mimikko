.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/b;
.super Lcom/android/launcher3/model/a;
.source "MimikkoAddWorkspaceItemsTask.java"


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

    .line 23
    invoke-direct {p0, p1}, Lcom/android/launcher3/model/a;-><init>(Lcom/android/launcher3/util/w;)V

    return-void
.end method

.method private c(Ljava/lang/Long;)Z
    .locals 4

    .line 98
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x3e9

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Ljava/util/ArrayList;Ljava/util/ArrayList;II)Landroid/util/Pair;
    .locals 19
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

    .line 32
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 33
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 35
    monitor-enter p2

    .line 36
    :try_start_0
    iget-object v3, v1, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 37
    iget-wide v5, v4, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v7, -0x64

    cmp-long v9, v5, v7

    if-nez v9, :cond_2

    iget-wide v5, v4, Lcom/android/launcher3/aa;->tG:J

    .line 38
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v12, p0

    :try_start_1
    invoke-direct {v12, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;->c(Ljava/lang/Long;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 39
    iget-wide v5, v4, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v0, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    if-nez v5, :cond_1

    .line 41
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 42
    iget-wide v6, v4, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v0, v6, v7, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 43
    iget-wide v6, v4, Lcom/android/launcher3/aa;->tG:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    :cond_1
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    move-object/from16 v12, p0

    goto :goto_0

    :cond_3
    move-object/from16 v12, p0

    .line 48
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-wide/16 v3, 0x0

    const/4 v1, 0x2

    .line 53
    new-array v1, v1, [I

    .line 56
    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v5

    const/4 v13, 0x0

    if-lez v5, :cond_4

    .line 60
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 62
    invoke-virtual {v0, v3, v4}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Ljava/util/ArrayList;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object v9, v1

    move/from16 v10, p5

    move/from16 v11, p6

    .line 61
    invoke-virtual/range {v6 .. v11}, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v6

    move-wide/from16 v17, v3

    move v3, v6

    move-wide/from16 v6, v17

    goto :goto_1

    :cond_4
    move-wide v6, v3

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x1

    if-nez v3, :cond_6

    const/4 v14, 0x1

    :goto_2
    if-ge v14, v5, :cond_6

    .line 68
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    .line 70
    invoke-virtual {v0, v10, v11}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Ljava/util/ArrayList;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object v9, v1

    move-wide v15, v10

    move/from16 v10, p5

    move/from16 v11, p6

    .line 69
    invoke-virtual/range {v6 .. v11}, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v6

    if-eqz v6, :cond_5

    move-wide v6, v15

    const/4 v3, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v14, v14, 0x1

    move-wide v6, v15

    goto :goto_2

    :cond_6
    :goto_3
    if-nez v3, :cond_8

    .line 80
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "generate_new_screen_id"

    invoke-static {v2, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "value"

    .line 82
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 85
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v5, p3

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v5, p4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    invoke-virtual {v0, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/util/ArrayList;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object v9, v1

    move/from16 v10, p5

    move/from16 v11, p6

    .line 89
    invoke-virtual/range {v6 .. v11}, Lcom/mimikko/mimikkoui/launcher3/customization/model/b;->a(Lcom/android/launcher3/ad;Ljava/util/ArrayList;[III)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    .line 91
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Can\'t find space to add the item"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    move-wide v2, v6

    .line 94
    :goto_4
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    move-object/from16 v12, p0

    .line 48
    :goto_5
    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_5
.end method
