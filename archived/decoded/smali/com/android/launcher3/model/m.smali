.class public Lcom/android/launcher3/model/m;
.super Lcom/android/launcher3/model/b;
.source "PackageUpdatedTask.java"


# static fields
.field private static final DEBUG:Z = false

.field public static final OP_ADD:I = 0x1

.field public static final OP_REMOVE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "PackageUpdatedTask"

.field public static final aeR:I = 0x0

.field public static final aeS:I = 0x2

.field public static final aeT:I = 0x4

.field public static final aeU:I = 0x5

.field public static final aeV:I = 0x6

.field public static final aeW:I = 0x7


# instance fields
.field private final adf:I

.field private final aeX:[Ljava/lang/String;

.field private final xA:Landroid/os/UserHandle;


# direct methods
.method public varargs constructor <init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 81
    iput p1, p0, Lcom/android/launcher3/model/m;->adf:I

    .line 82
    iput-object p2, p0, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    .line 83
    iput-object p3, p0, Lcom/android/launcher3/model/m;->aeX:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 24

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    .line 88
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 89
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v4

    .line 91
    iget-object v5, v1, Lcom/android/launcher3/model/m;->aeX:[Ljava/lang/String;

    .line 92
    array-length v6, v5

    .line 93
    sget-object v7, Lcom/android/launcher3/util/e;->alS:Lcom/android/launcher3/util/e;

    .line 94
    new-instance v8, Ljava/util/HashSet;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 95
    iget-object v9, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-static {v8, v9}, Lcom/android/launcher3/util/k;->c(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;

    move-result-object v9

    .line 96
    iget v10, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v11, 0x4

    const/4 v12, 0x2

    packed-switch v10, :pswitch_data_0

    goto/16 :goto_6

    .line 147
    :pswitch_0
    invoke-static {v3}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v7

    iget-object v9, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v7, v9}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v7

    const/16 v9, 0x8

    if-eqz v7, :cond_0

    .line 148
    invoke-static {v9}, Lcom/android/launcher3/util/e;->bC(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    goto :goto_0

    .line 149
    :cond_0
    invoke-static {v9}, Lcom/android/launcher3/util/e;->bD(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    .line 151
    :goto_0
    iget-object v9, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-static {v9}, Lcom/android/launcher3/util/k;->e(Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;

    move-result-object v9

    .line 152
    invoke-virtual {v0, v9, v7}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/e;)V

    goto/16 :goto_6

    .line 140
    :pswitch_1
    iget v7, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v10, 0x5

    if-ne v7, v10, :cond_1

    .line 141
    invoke-static {v11}, Lcom/android/launcher3/util/e;->bC(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    goto :goto_1

    .line 142
    :cond_1
    invoke-static {v11}, Lcom/android/launcher3/util/e;->bD(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    .line 144
    :goto_1
    invoke-virtual {v0, v9, v7}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/e;)V

    goto/16 :goto_6

    :pswitch_2
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_2

    .line 126
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v4, v10, v14}, Lcom/android/launcher3/t;->d(Ljava/lang/String;Landroid/os/UserHandle;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    :pswitch_3
    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_3

    .line 133
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, v10, v14}, Lcom/android/launcher3/b;->a(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 134
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v10

    aget-object v14, v5, v7

    iget-object v15, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v10, v14, v15}, Lcom/android/launcher3/bh;->a(Ljava/lang/String;Landroid/os/UserHandle;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 136
    :cond_3
    invoke-static {v12}, Lcom/android/launcher3/util/e;->bC(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    goto :goto_6

    :pswitch_4
    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_4

    .line 117
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v4, v10, v14}, Lcom/android/launcher3/t;->c(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 118
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, v3, v10, v14}, Lcom/android/launcher3/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 119
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v10

    aget-object v14, v5, v7

    iget-object v15, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v10, v14, v15}, Lcom/android/launcher3/bh;->a(Ljava/lang/String;Landroid/os/UserHandle;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 122
    :cond_4
    invoke-static {v12}, Lcom/android/launcher3/util/e;->bD(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    goto :goto_6

    :pswitch_5
    const/4 v7, 0x0

    :goto_5
    if-ge v7, v6, :cond_6

    .line 100
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v4, v10, v14}, Lcom/android/launcher3/t;->c(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 104
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, v3, v10, v14}, Lcom/android/launcher3/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 107
    sget-boolean v10, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v10, :cond_5

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v10

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v10, v14}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 108
    aget-object v10, v5, v7

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-static {v3, v10, v14}, Lcom/android/launcher3/SessionCommitReceiver;->c(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)V

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 111
    :cond_6
    invoke-static {v12}, Lcom/android/launcher3/util/e;->bD(I)Lcom/android/launcher3/util/e;

    move-result-object v7

    .line 156
    :goto_6
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 157
    iget-object v14, v0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 158
    iget-object v14, v0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->clear()V

    .line 159
    iget-object v14, v0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 160
    iget-object v14, v0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->clear()V

    .line 162
    new-instance v14, Ljava/util/ArrayList;

    iget-object v15, v0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 163
    iget-object v0, v0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 165
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 166
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_7

    .line 167
    new-instance v15, Lcom/android/launcher3/model/m$1;

    invoke-direct {v15, v1, v10}, Lcom/android/launcher3/model/m$1;-><init>(Lcom/android/launcher3/model/m;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v15}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 173
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/launcher3/e;

    .line 174
    iget-object v11, v15, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v11, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v11, 0x4

    goto :goto_7

    .line 178
    :cond_7
    new-instance v10, Lcom/android/launcher3/util/n;

    invoke-direct {v10}, Lcom/android/launcher3/util/n;-><init>()V

    .line 181
    iget v11, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v15, 0x1

    if-eq v11, v15, :cond_9

    sget-object v11, Lcom/android/launcher3/util/e;->alS:Lcom/android/launcher3/util/e;

    if-eq v7, v11, :cond_8

    goto :goto_8

    :cond_8
    move-object/from16 v22, v5

    move/from16 v20, v6

    move-object/from16 v19, v14

    const/4 v0, 0x0

    goto/16 :goto_14

    .line 182
    :cond_9
    :goto_8
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 183
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 186
    iget v12, v1, Lcom/android/launcher3/model/m;->adf:I

    if-eq v12, v15, :cond_b

    iget v12, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v15, 0x2

    if-ne v12, v15, :cond_a

    goto :goto_9

    :cond_a
    const/4 v12, 0x0

    goto :goto_a

    :cond_b
    :goto_9
    const/4 v12, 0x1

    .line 187
    :goto_a
    monitor-enter p2

    .line 188
    :try_start_0
    iget-object v15, v2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v15}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_b
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1c

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v15

    move-object/from16 v15, v17

    check-cast v15, Lcom/android/launcher3/aa;

    move-object/from16 v19, v14

    .line 189
    instance-of v14, v15, Lcom/android/launcher3/bb;

    if-eqz v14, :cond_1a

    iget-object v14, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    move/from16 v20, v6

    iget-object v6, v15, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v14, v6}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_19

    .line 190
    check-cast v15, Lcom/android/launcher3/bb;

    .line 195
    iget-object v6, v15, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v6, :cond_c

    iget-object v6, v15, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iget-object v6, v6, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    .line 196
    invoke-virtual {v8, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 197
    iget-object v6, v15, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    invoke-static {v6, v3}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/content/Intent$ShortcutIconResource;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 199
    iput-object v6, v15, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    const/4 v6, 0x1

    goto :goto_c

    :cond_c
    const/4 v6, 0x0

    .line 204
    :goto_c
    invoke-virtual {v15}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v14

    if-eqz v14, :cond_15

    .line 205
    invoke-virtual {v9, v15, v14}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v17

    if-eqz v17, :cond_15

    .line 206
    invoke-virtual {v0, v14}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/android/launcher3/e;

    move/from16 v21, v6

    const/16 v6, 0x10

    .line 208
    invoke-virtual {v15, v6}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v6

    if-eqz v6, :cond_d

    move-object/from16 v22, v5

    .line 209
    iget-wide v5, v15, Lcom/android/launcher3/bb;->id:J

    move-object/from16 v23, v9

    const/16 v16, 0x0

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v10, v5, v6, v9}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 210
    iget v5, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_e

    goto/16 :goto_12

    :cond_d
    move-object/from16 v22, v5

    move-object/from16 v23, v9

    .line 215
    :cond_e
    invoke-virtual {v15}, Lcom/android/launcher3/bb;->mr()Z

    move-result v5

    if-eqz v5, :cond_12

    if-eqz v12, :cond_12

    const/4 v5, 0x2

    .line 216
    invoke-virtual {v15, v5}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 219
    invoke-static {v3}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v5

    .line 220
    iget-object v6, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v5, v14, v6}, Lcom/android/launcher3/compat/i;->d(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    move-result v5

    if-nez v5, :cond_12

    .line 222
    new-instance v5, Lcom/android/launcher3/util/t;

    invoke-direct {v5, v3}, Lcom/android/launcher3/util/t;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v14}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v9, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v5, v6, v9}, Lcom/android/launcher3/util/t;->l(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_f

    .line 225
    invoke-virtual {v5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    .line 226
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v17, v6

    check-cast v17, Lcom/android/launcher3/e;

    :cond_f
    if-eqz v5, :cond_10

    if-eqz v17, :cond_10

    .line 230
    iput-object v5, v15, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    const/4 v5, 0x0

    .line 231
    iput v5, v15, Lcom/android/launcher3/bb;->status:I

    goto :goto_d

    .line 233
    :cond_10
    invoke-virtual {v15}, Lcom/android/launcher3/bb;->ms()Z

    move-result v5

    if-eqz v5, :cond_12

    .line 234
    iget-wide v5, v15, Lcom/android/launcher3/bb;->id:J

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v10, v5, v6, v14}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto/16 :goto_12

    :cond_11
    const/4 v5, 0x0

    .line 239
    iput v5, v15, Lcom/android/launcher3/bb;->status:I

    :goto_d
    const/16 v21, 0x1

    :cond_12
    if-eqz v12, :cond_13

    .line 244
    iget v5, v15, Lcom/android/launcher3/bb;->ze:I

    if-nez v5, :cond_13

    .line 246
    iget-boolean v5, v15, Lcom/android/launcher3/bb;->zj:Z

    invoke-virtual {v4, v15, v5}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    const/4 v6, 0x1

    goto :goto_e

    :cond_13
    move/from16 v6, v21

    .line 250
    :goto_e
    iget v5, v15, Lcom/android/launcher3/bb;->pt:I

    .line 251
    iget v9, v15, Lcom/android/launcher3/bb;->pt:I

    invoke-virtual {v7, v9}, Lcom/android/launcher3/util/e;->bB(I)I

    move-result v9

    iput v9, v15, Lcom/android/launcher3/bb;->pt:I

    .line 252
    iget v9, v15, Lcom/android/launcher3/bb;->pt:I

    if-eq v9, v5, :cond_14

    const/4 v5, 0x1

    goto :goto_f

    :cond_14
    const/4 v5, 0x0

    .line 257
    :goto_f
    iget v9, v15, Lcom/android/launcher3/bb;->ze:I

    const/4 v14, 0x6

    if-ne v9, v14, :cond_16

    .line 258
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v15}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Lcom/android/launcher3/bb;)Z

    move-result v9

    if-eqz v9, :cond_16

    const/4 v5, 0x1

    goto :goto_10

    :cond_15
    move-object/from16 v22, v5

    move/from16 v21, v6

    move-object/from16 v23, v9

    move/from16 v6, v21

    const/4 v5, 0x0

    :cond_16
    :goto_10
    if-nez v6, :cond_17

    if-eqz v5, :cond_18

    .line 265
    :cond_17
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    if-eqz v6, :cond_1b

    .line 268
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/model/m;->jz()Lcom/android/launcher3/model/j;

    move-result-object v5

    invoke-virtual {v5, v15}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    goto :goto_12

    :cond_19
    move-object/from16 v22, v5

    goto :goto_11

    :cond_1a
    move-object/from16 v22, v5

    move/from16 v20, v6

    :goto_11
    move-object/from16 v23, v9

    .line 270
    instance-of v5, v15, Lcom/android/launcher3/af;

    if-eqz v5, :cond_1b

    if-eqz v12, :cond_1b

    .line 271
    check-cast v15, Lcom/android/launcher3/af;

    .line 272
    iget-object v5, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    iget-object v6, v15, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    invoke-virtual {v5, v6}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    const/4 v5, 0x2

    .line 273
    invoke-virtual {v15, v5}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v6

    if-eqz v6, :cond_1b

    iget-object v5, v15, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 274
    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 275
    iget v5, v15, Lcom/android/launcher3/af;->Cn:I

    and-int/lit8 v5, v5, -0xb

    iput v5, v15, Lcom/android/launcher3/af;->Cn:I

    .line 282
    iget v5, v15, Lcom/android/launcher3/af;->Cn:I

    const/4 v6, 0x4

    or-int/2addr v5, v6

    iput v5, v15, Lcom/android/launcher3/af;->Cn:I

    .line 284
    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 285
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/model/m;->jz()Lcom/android/launcher3/model/j;

    move-result-object v5

    invoke-virtual {v5, v15}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    :cond_1b
    :goto_12
    move-object/from16 v15, v18

    move-object/from16 v14, v19

    move/from16 v6, v20

    move-object/from16 v5, v22

    move-object/from16 v9, v23

    goto/16 :goto_b

    :cond_1c
    move-object/from16 v22, v5

    move/from16 v20, v6

    move-object/from16 v19, v14

    .line 289
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    iget-object v0, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v1, v11, v0}, Lcom/android/launcher3/model/m;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 292
    invoke-virtual {v10}, Lcom/android/launcher3/util/n;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    .line 293
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v10, v4}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)Lcom/android/launcher3/util/k;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/launcher3/model/m;->d(Lcom/android/launcher3/util/k;)V

    goto :goto_13

    :cond_1d
    const/4 v0, 0x0

    .line 296
    :goto_13
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1e

    .line 297
    new-instance v4, Lcom/android/launcher3/model/m$2;

    invoke-direct {v4, v1, v13}, Lcom/android/launcher3/model/m$2;-><init>(Lcom/android/launcher3/model/m;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v4}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 306
    :cond_1e
    :goto_14
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 307
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 308
    iget v6, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_20

    move-object/from16 v6, v22

    .line 310
    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :cond_1f
    move/from16 v9, v20

    goto :goto_17

    :cond_20
    move-object/from16 v6, v22

    .line 314
    iget v7, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v9, 0x2

    if-ne v7, v9, :cond_1f

    .line 316
    invoke-static {v3}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v7

    move/from16 v9, v20

    const/4 v11, 0x0

    :goto_15
    if-ge v11, v9, :cond_22

    .line 318
    aget-object v12, v6, v11

    iget-object v13, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-virtual {v7, v12, v13}, Lcom/android/launcher3/compat/i;->g(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v12

    if-nez v12, :cond_21

    .line 319
    aget-object v12, v6, v11

    invoke-virtual {v4, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v11, v11, 0x1

    goto :goto_15

    .line 324
    :cond_22
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_16
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_23

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/launcher3/e;

    .line 325
    iget-object v11, v11, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 329
    :cond_23
    :goto_17
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->kD()Ldef/azr;

    move-result-object v7

    if-eqz v7, :cond_27

    .line 331
    invoke-virtual {v7}, Ldef/azr;->amz()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_27

    .line 334
    iget v8, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v11, 0x3

    if-eq v8, v11, :cond_26

    iget v8, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v11, 0x4

    if-ne v8, v11, :cond_24

    goto :goto_18

    .line 337
    :cond_24
    iget v8, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v11, 0x2

    if-ne v8, v11, :cond_25

    invoke-virtual {v7}, Ldef/azr;->amA()I

    move-result v8

    .line 338
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v7}, Ldef/azr;->amz()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Ldef/bgp;->T(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-eq v8, v7, :cond_25

    goto :goto_19

    :cond_25
    const/4 v7, 0x0

    goto :goto_1a

    .line 335
    :cond_26
    :goto_18
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v7, v8}, Ldef/azr;->eF(Landroid/content/Context;)Ldef/bfa;

    :goto_19
    const/4 v7, 0x1

    :goto_1a
    if-eqz v7, :cond_27

    .line 342
    sget-object v7, Lcom/android/launcher3/model/-$$Lambda$R72Pu5U4P2fptiukv7XWEC_VM4c;->INSTANCE:Lcom/android/launcher3/model/-$$Lambda$R72Pu5U4P2fptiukv7XWEC_VM4c;

    invoke-virtual {v1, v7}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 346
    :cond_27
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_28

    invoke-virtual {v5}, Ljava/util/HashSet;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_29

    .line 347
    :cond_28
    iget-object v7, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-static {v4, v7}, Lcom/android/launcher3/util/k;->c(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;

    move-result-object v7

    iget-object v8, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    .line 348
    invoke-static {v5, v8}, Lcom/android/launcher3/util/k;->b(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/android/launcher3/util/k;->f(Lcom/android/launcher3/util/k;)Lcom/android/launcher3/util/k;

    move-result-object v5

    const/4 v7, 0x1

    .line 349
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v10, v8}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)Lcom/android/launcher3/util/k;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/android/launcher3/util/k;->g(Lcom/android/launcher3/util/k;)Lcom/android/launcher3/util/k;

    move-result-object v5

    .line 350
    invoke-virtual {v1, v5}, Lcom/android/launcher3/model/m;->d(Lcom/android/launcher3/util/k;)V

    .line 353
    iget-object v5, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-static {v3, v4, v5}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Context;Ljava/util/HashSet;Landroid/os/UserHandle;)V

    .line 356
    :cond_29
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2a

    .line 358
    new-instance v3, Lcom/android/launcher3/model/m$3;

    move-object/from16 v4, v19

    invoke-direct {v3, v1, v4}, Lcom/android/launcher3/model/m$3;-><init>(Lcom/android/launcher3/model/m;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v3}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 368
    :cond_2a
    sget-boolean v3, Lcom/android/launcher3/bf;->Jt:Z

    if-nez v3, :cond_2c

    iget v3, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2b

    iget v3, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2b

    iget v3, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2c

    .line 370
    :cond_2b
    new-instance v0, Lcom/android/launcher3/model/m$4;

    invoke-direct {v0, v1}, Lcom/android/launcher3/model/m$4;-><init>(Lcom/android/launcher3/model/m;)V

    invoke-virtual {v1, v0}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/LauncherModel$a;)V

    goto :goto_1c

    .line 376
    :cond_2c
    sget-boolean v3, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v3, :cond_2e

    iget v3, v1, Lcom/android/launcher3/model/m;->adf:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2e

    :goto_1b
    if-ge v0, v9, :cond_2d

    .line 380
    iget-object v3, v2, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    new-instance v4, Lcom/android/launcher3/util/u;

    aget-object v5, v6, v0

    iget-object v7, v1, Lcom/android/launcher3/model/m;->xA:Landroid/os/UserHandle;

    invoke-direct {v4, v5, v7}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    move-object/from16 v5, p1

    invoke-virtual {v3, v5, v4}, Lcom/android/launcher3/model/q;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 382
    :cond_2d
    invoke-virtual {v1, v2}, Lcom/android/launcher3/model/m;->b(Lcom/android/launcher3/model/c;)V

    :cond_2e
    :goto_1c
    return-void

    :catchall_0
    move-exception v0

    .line 289
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
