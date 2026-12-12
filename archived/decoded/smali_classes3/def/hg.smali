.class public Ldef/hg;
.super Ljava/lang/Object;
.source "ImportDataTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/hg$b;,
        Ldef/hg$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ImportDataTask"

.field private static final aiA:I = 0xf

.field public static final aix:Ljava/lang/String; = "data_import_src_pkg"

.field public static final aiy:Ljava/lang/String; = "data_import_src_authority"

.field private static final aiz:I = 0x6


# instance fields
.field private final aiB:Landroid/net/Uri;

.field private final aiC:Landroid/net/Uri;

.field private aiD:I

.field private aiE:I

.field private aiF:I

.field private final mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Ldef/hg;->mContext:Landroid/content/Context;

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "content://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "workspaceScreens"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Ldef/hg;->aiB:Landroid/net/Uri;

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "content://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "favorites"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Ldef/hg;->aiC:Landroid/net/Uri;

    return-void
.end method

.method private a(JLandroid/util/LongSparseArray;)V
    .locals 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroid/util/LongSparseArray<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 132
    iget-object v0, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    .line 133
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v2

    .line 132
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 150
    new-instance v8, Ljava/util/ArrayList;

    const/16 v2, 0xf

    invoke-direct {v8, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 153
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 159
    iget-object v4, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    iget-object v10, v1, Ldef/hg;->aiC:Landroid/net/Uri;

    const-string v12, "profileId = ?"

    const/4 v15, 0x1

    new-array v13, v15, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v13, v4

    const-string v14, "container"

    const/4 v11, 0x0

    .line 160
    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    :try_start_0
    const-string v0, "_id"

    .line 168
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    const-string v6, "intent"

    .line 169
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "title"

    .line 170
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v10, "container"

    .line 171
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    const-string v11, "itemType"

    .line 172
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    const-string v12, "appWidgetProvider"

    .line 173
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    const-string v13, "screen"

    .line 174
    invoke-interface {v5, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    const-string v14, "cellX"

    .line 175
    invoke-interface {v5, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v14

    const-string v9, "cellY"

    .line 176
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    const-string v2, "spanX"

    .line 177
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v15, "spanY"

    .line 178
    invoke-interface {v5, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    const-string v4, "rank"

    .line 179
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v18, v8

    const-string v8, "icon"

    .line 180
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    move/from16 v19, v7

    const-string v7, "iconPackage"

    .line 181
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    move-object/from16 v20, v3

    const-string v3, "iconResource"

    .line 182
    invoke-interface {v5, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    move/from16 v21, v12

    .line 184
    new-instance v12, Landroid/util/SparseBooleanArray;

    invoke-direct {v12}, Landroid/util/SparseBooleanArray;-><init>()V

    move/from16 v22, v4

    .line 185
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    move/from16 v23, v8

    const/4 v8, 0x0

    const/16 v24, 0x0

    .line 187
    :goto_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v25
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v25, :cond_9

    .line 188
    :try_start_1
    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    move/from16 v26, v3

    .line 189
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 190
    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    move/from16 v27, v0

    .line 191
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    move/from16 v28, v8

    .line 192
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    move/from16 v29, v10

    move/from16 v30, v11

    .line 194
    invoke-interface {v5, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 196
    invoke-interface {v5, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    .line 197
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    .line 198
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    .line 199
    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    move/from16 v34, v2

    packed-switch v8, :pswitch_data_0

    move/from16 v36, v9

    .line 224
    invoke-virtual {v12, v8}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    goto :goto_1

    :pswitch_0
    move-object/from16 v2, p3

    .line 203
    invoke-virtual {v2, v10, v11}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v35

    check-cast v35, Ljava/lang/Long;

    if-nez v35, :cond_0

    const-string v8, "ImportDataTask"

    const-string v2, "Skipping item %d, type %d not on a valid screen %d"

    move/from16 v36, v9

    const/4 v9, 0x3

    .line 205
    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v17, 0x0

    aput-object v3, v9, v17

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v9, v3

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v9, v3

    invoke-static {v2, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    move/from16 v36, v9

    .line 209
    invoke-virtual/range {v35 .. v35}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    .line 215
    iget v2, v1, Ldef/hg;->aiE:I

    add-int v9, v25, v32

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Ldef/hg;->aiE:I

    .line 216
    iget v2, v1, Ldef/hg;->aiF:I

    add-int v9, v31, v33

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Ldef/hg;->aiF:I

    goto :goto_2

    :pswitch_1
    move/from16 v36, v9

    .line 220
    iget v2, v1, Ldef/hg;->aiD:I

    long-to-int v9, v10

    const/16 v16, 0x1

    add-int/lit8 v9, v9, 0x1

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Ldef/hg;->aiD:I

    goto :goto_2

    :goto_1
    if-nez v2, :cond_1

    const-string v2, "ImportDataTask"

    const-string v9, "Skipping item %d, type %d not in a valid folder %d"

    const/4 v10, 0x3

    .line 225
    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v11, 0x0

    aput-object v3, v10, v11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v10, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v10, v3

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_1
    :goto_2
    const/4 v2, 0x4

    if-eq v0, v2, :cond_3

    packed-switch v0, :pswitch_data_1

    const-string v2, "ImportDataTask"

    const-string v8, "Skipping item %d, not a valid type %d"

    const/4 v9, 0x2

    .line 263
    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v10, 0x0

    aput-object v3, v9, v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v9, v3

    invoke-static {v8, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    move/from16 v38, v6

    move/from16 v40, v7

    move/from16 v2, v21

    move/from16 v6, v22

    move/from16 v41, v23

    move/from16 v9, v26

    const/16 v17, 0x0

    goto/16 :goto_6

    :pswitch_2
    const/4 v2, 0x1

    .line 233
    invoke-virtual {v12, v3, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 235
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    move/from16 v37, v0

    move/from16 v38, v6

    move/from16 v40, v7

    move-object v0, v9

    move/from16 v2, v21

    move/from16 v6, v22

    move/from16 v41, v23

    move/from16 v9, v26

    goto/16 :goto_5

    .line 248
    :pswitch_3
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x0

    invoke-static {v2, v9}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 249
    invoke-static {v2}, Lcom/android/launcher3/bf;->e(Landroid/content/Intent;)Z

    move-result v9

    if-eqz v9, :cond_2

    move/from16 v38, v6

    move/from16 v9, v26

    const/4 v0, 0x0

    goto :goto_4

    :cond_2
    const-string v9, "iconPackage"

    move/from16 v37, v0

    .line 252
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "iconResource"

    move/from16 v38, v6

    move/from16 v9, v26

    .line 253
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v0, v37

    :goto_4
    const-string v6, "icon"

    move/from16 v39, v0

    move/from16 v40, v7

    move/from16 v0, v23

    .line 255
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string v6, "intent"

    move/from16 v41, v0

    const/4 v7, 0x0

    .line 256
    invoke-virtual {v2, v7}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v6, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "rank"

    move/from16 v6, v22

    .line 257
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v0, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "restored"

    move-object/from16 v42, v2

    const/4 v7, 0x1

    .line 259
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    move/from16 v2, v21

    move/from16 v37, v39

    move-object/from16 v0, v42

    goto :goto_5

    :cond_3
    move/from16 v37, v0

    move/from16 v38, v6

    move/from16 v40, v7

    move/from16 v6, v22

    move/from16 v41, v23

    move/from16 v9, v26

    const-string v0, "restored"

    const/4 v2, 0x7

    .line 240
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 239
    invoke-virtual {v4, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "appWidgetProvider"

    move/from16 v2, v21

    .line 243
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v0, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_5
    const/16 v7, -0x65

    if-ne v8, v7, :cond_6

    if-nez v0, :cond_4

    const-string v0, "ImportDataTask"

    const-string v7, "Skipping item %d, null intent on hotseat"

    const/4 v8, 0x1

    .line 269
    new-array v10, v8, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v17, 0x0

    aput-object v3, v10, v17

    invoke-static {v7, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    move/from16 v21, v2

    move/from16 v22, v6

    move v3, v9

    :goto_7
    move/from16 v0, v27

    move/from16 v8, v28

    move/from16 v10, v29

    move/from16 v11, v30

    move/from16 v2, v34

    move/from16 v9, v36

    move/from16 v6, v38

    move/from16 v7, v40

    move/from16 v23, v41

    goto/16 :goto_0

    :cond_4
    const/16 v17, 0x0

    .line 272
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 273
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    :cond_5
    invoke-static {v0}, Ldef/hg;->g(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v7, v20

    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_6
    move-object/from16 v7, v20

    const/16 v17, 0x0

    :goto_8
    const-string v0, "_id"

    .line 278
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "itemType"

    .line 279
    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "container"

    .line 280
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "screen"

    .line 281
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "cellX"

    .line 282
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "cellY"

    .line 283
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanX"

    .line 284
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanY"

    .line 285
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "title"

    move/from16 v3, v19

    .line 286
    invoke-interface {v5, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v0, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    sget-object v0, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    .line 288
    invoke-static {v0}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v0

    move-object/from16 v10, v18

    .line 287
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-gez v8, :cond_7

    move/from16 v0, v24

    add-int/lit8 v24, v0, 0x1

    goto :goto_9

    :cond_7
    move/from16 v0, v24

    .line 293
    :goto_9
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v8, 0xf

    if-lt v0, v8, :cond_8

    .line 294
    iget-object v0, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v11, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {v0, v11, v10}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 296
    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_8
    move/from16 v21, v2

    move/from16 v19, v3

    move/from16 v22, v6

    move-object/from16 v20, v7

    move v3, v9

    move-object/from16 v18, v10

    goto/16 :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v0

    const/4 v4, 0x0

    goto/16 :goto_a

    :cond_9
    move-object/from16 v10, v18

    move-object/from16 v7, v20

    move/from16 v0, v24

    if-eqz v5, :cond_a

    .line 299
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_a
    const-string v2, "ImportDataTask"

    .line 300
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " items imported from external source"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    if-lt v0, v2, :cond_d

    .line 304
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 305
    iget-object v0, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {v0, v2, v10}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 307
    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    .line 310
    :cond_b
    iget-object v0, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/model/f;->aE(Landroid/content/Context;)Lcom/android/launcher3/util/n;

    move-result-object v0

    .line 311
    iget-object v2, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    iget v2, v2, Lcom/android/launcher3/y;->numHotseatIcons:I

    add-int/lit8 v9, v2, -0x1

    .line 315
    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->size()I

    move-result v2

    if-ge v2, v9, :cond_c

    .line 317
    new-instance v11, Ldef/hg$b;

    const/4 v2, 0x1

    add-int/lit8 v6, v8, 0x1

    move-object v2, v11

    move-object v3, v7

    move-object v4, v0

    move-object v5, v10

    move v7, v9

    invoke-direct/range {v2 .. v7}, Ldef/hg$b;-><init>(Ljava/util/HashSet;Lcom/android/launcher3/util/n;Ljava/util/ArrayList;II)V

    .line 319
    new-instance v2, Ldef/hg$a;

    iget-object v3, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, v11}, Ldef/hg$a;-><init>(Landroid/content/Context;Lcom/android/launcher3/f$d;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 320
    invoke-virtual {v2, v4, v3}, Ldef/hg$a;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/ArrayList;)I

    .line 321
    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Lcom/android/launcher3/util/n;->keyAt(I)J

    move-result-wide v4

    long-to-int v0, v4

    add-int/2addr v0, v3

    iput v0, v1, Ldef/hg;->aiD:I

    .line 323
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 324
    iget-object v0, v1, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {v0, v2, v10}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    :cond_c
    return-void

    .line 302
    :cond_d
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Insufficient data"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    const/4 v4, 0x0

    move-object v2, v0

    goto :goto_a

    :catch_0
    move-exception v0

    move-object v9, v0

    .line 159
    :try_start_2
    throw v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object v4, v9

    :goto_a
    if-eqz v5, :cond_f

    if-eqz v4, :cond_e

    .line 299
    :try_start_3
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_b

    :cond_e
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_f
    :goto_b
    throw v2

    :pswitch_data_0
    .packed-switch -0x65
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public static aH(Landroid/content/Context;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 341
    invoke-static {p0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "data_import_src_pkg"

    const-string v2, ""

    .line 342
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "data_import_src_authority"

    const-string v3, ""

    .line 343
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 345
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_6

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_0

    .line 351
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "data_import_src_pkg"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "data_import_src_authority"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 353
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "get_empty_db_flag"

    invoke-static {v0, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "value"

    .line 354
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    return v4

    .line 359
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v3, 0x0

    .line 360
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 359
    invoke-virtual {v0, v3, v5, v4}, Landroid/content/pm/PackageManager;->queryContentProviders(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ProviderInfo;

    .line 362
    iget-object v5, v3, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 363
    iget-object v5, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_3

    return v4

    .line 369
    :cond_3
    iget-object v5, v3, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 370
    iget-object v5, v3, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    iget-object v3, v3, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    .line 371
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 372
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v6

    .line 371
    invoke-virtual {p0, v3, v5, v6}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v3

    if-nez v3, :cond_2

    .line 374
    :cond_4
    new-instance v0, Ldef/hg;

    invoke-direct {v0, p0, v2}, Ldef/hg;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Ldef/hg;->sk()Z

    move-result p0

    return p0

    :cond_5
    return v4

    :cond_6
    :goto_0
    return v4
.end method

.method private static aI(Landroid/content/Context;)I
    .locals 1

    .line 383
    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p0

    iget p0, p0, Lcom/android/launcher3/y;->numHotseatIcons:I

    const/4 v0, 0x5

    if-gt p0, v0, :cond_0

    sget p0, Lcom/android/launcher3/ba$t;->dw_phone_hotseat:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/android/launcher3/ba$t;->dw_tablet_hotseat:I

    :goto_0
    return p0
.end method

.method static synthetic aJ(Landroid/content/Context;)I
    .locals 0

    .line 61
    invoke-static {p0}, Ldef/hg;->aI(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private static g(Landroid/content/Intent;)Ljava/lang/String;
    .locals 1

    .line 331
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 332
    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static synthetic h(Landroid/content/Intent;)Ljava/lang/String;
    .locals 0

    .line 61
    invoke-static {p0}, Ldef/hg;->g(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public sk()Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Ldef/hg;->mContext:Landroid/content/Context;

    .line 89
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Ldef/hg;->aiB:Landroid/net/Uri;

    const-string v6, "screenRank"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 88
    invoke-static {v0}, Ldef/hh;->c(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v0

    const-string v1, "ImportDataTask"

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Importing DB from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/hg;->aiC:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v0, "ImportDataTask"

    const-string v1, "No data found to import"

    .line 96
    invoke-static {v0, v1}, Ldef/hc;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 100
    :cond_0
    iput v2, p0, Ldef/hg;->aiF:I

    iput v2, p0, Ldef/hg;->aiE:I

    iput v2, p0, Ldef/hg;->aiD:I

    .line 103
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 104
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 105
    new-instance v4, Landroid/util/LongSparseArray;

    invoke-direct {v4, v3}, Landroid/util/LongSparseArray;-><init>(I)V

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_1

    .line 107
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "_id"

    .line 108
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v7, "screenRank"

    .line 109
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 110
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    int-to-long v9, v5

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v7, v8, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 111
    sget-object v7, Lcom/android/launcher3/al$f;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v7}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 112
    invoke-virtual {v7, v6}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v6

    .line 111
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 114
    :cond_1
    iget-object v3, p0, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v5, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {v3, v5, v1}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 115
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1, v4}, Ldef/hg;->a(JLandroid/util/LongSparseArray;)V

    .line 117
    iget-object v0, p0, Ldef/hg;->mContext:Landroid/content/Context;

    iget v1, p0, Ldef/hg;->aiE:I

    iget v2, p0, Ldef/hg;->aiF:I

    iget v3, p0, Ldef/hg;->aiD:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/launcher3/model/f;->b(Landroid/content/Context;III)V

    .line 120
    iget-object v0, p0, Ldef/hg;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "clear_empty_db_flag"

    invoke-static {v0, v1}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    const/4 v0, 0x1

    return v0
.end method
