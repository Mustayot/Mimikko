.class public Ldef/bck;
.super Ljava/lang/Object;
.source "MediaReader.java"


# static fields
.field private static final cFi:[Ljava/lang/String;

.field private static final cFj:[Ljava/lang/String;


# instance fields
.field private cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEl:Z

.field private cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cFh:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    const-string v0, "_data"

    const-string v1, "_display_name"

    const-string v2, "title"

    const-string v3, "bucket_id"

    const-string v4, "bucket_display_name"

    const-string v5, "mime_type"

    const-string v6, "date_added"

    const-string v7, "date_modified"

    const-string v8, "latitude"

    const-string v9, "longitude"

    const-string v10, "_size"

    .line 62
    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bck;->cFi:[Ljava/lang/String;

    const-string v1, "_data"

    const-string v2, "_display_name"

    const-string v3, "title"

    const-string v4, "bucket_id"

    const-string v5, "bucket_display_name"

    const-string v6, "mime_type"

    const-string v7, "date_added"

    const-string v8, "date_modified"

    const-string v9, "latitude"

    const-string v10, "longitude"

    const-string v11, "_size"

    const-string v12, "duration"

    const-string v13, "resolution"

    .line 79
    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bck;->cFj:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "mime_type"

    .line 41
    iput-object v0, p0, Ldef/bck;->cFh:Ljava/lang/String;

    .line 51
    iput-object p1, p0, Ldef/bck;->mContext:Landroid/content/Context;

    .line 53
    iput-object p2, p0, Ldef/bck;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 54
    iput-object p3, p0, Ldef/bck;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 55
    iput-object p4, p0, Ldef/bck;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 56
    iput-boolean p5, p0, Ldef/bck;->cEl:Z

    return-void
.end method

.method private a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V
    .locals 19
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 100
    iget-object v2, v0, Ldef/bck;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 101
    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Ldef/bck;->cFi:[Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Ldef/bck;->cFh:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "=? or "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Ldef/bck;->cFh:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "=? or "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Ldef/bck;->cFh:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "=? or "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Ldef/bck;->cFh:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "=?"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v2, "image/jpg"

    const-string v7, "image/jpeg"

    const-string v8, "image/png"

    const-string v9, "image/webp"

    filled-new-array {v2, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "date_modified"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 111
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 112
    sget-object v3, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 114
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    sget-object v5, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 118
    sget-object v7, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 119
    sget-object v8, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v9, 0x3

    aget-object v8, v8, v9

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 120
    sget-object v9, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v10, 0x4

    aget-object v9, v9, v10

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 121
    sget-object v10, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v11, 0x5

    aget-object v10, v10, v11

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 122
    sget-object v11, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v12, 0x6

    aget-object v11, v11, v12

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 123
    sget-object v13, Ldef/bck;->cFi:[Ljava/lang/String;

    const/4 v14, 0x7

    aget-object v13, v13, v14

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    .line 124
    sget-object v15, Ldef/bck;->cFi:[Ljava/lang/String;

    const/16 v16, 0x8

    aget-object v15, v15, v16

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getFloat(I)F

    move-result v15

    .line 125
    sget-object v16, Ldef/bck;->cFi:[Ljava/lang/String;

    const/16 v17, 0x9

    aget-object v4, v16, v17

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    .line 126
    sget-object v16, Ldef/bck;->cFi:[Ljava/lang/String;

    const/16 v17, 0xa

    aget-object v6, v16, v17

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 129
    new-instance v6, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;-><init>()V

    move-object/from16 v18, v2

    const/4 v2, 0x1

    .line 130
    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mu(I)V

    .line 131
    invoke-virtual {v6, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setPath(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v6, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setName(Ljava/lang/String;)V

    .line 133
    invoke-virtual {v6, v7}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setTitle(Ljava/lang/String;)V

    .line 134
    invoke-virtual {v6, v8}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mt(I)V

    .line 135
    invoke-virtual {v6, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setBucketName(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v6, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setMimeType(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v6, v11, v12}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cq(J)V

    .line 138
    invoke-virtual {v6, v13, v14}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cr(J)V

    .line 139
    invoke-virtual {v6, v15}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bf(F)V

    .line 140
    invoke-virtual {v6, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bg(F)V

    .line 141
    invoke-virtual {v6, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setSize(J)V

    move-wide v1, v0

    move-object/from16 v0, p0

    .line 144
    iget-object v3, v0, Ldef/bck;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v3, :cond_2

    iget-object v3, v0, Ldef/bck;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 145
    iget-boolean v1, v0, Ldef/bck;->cEl:Z

    if-nez v1, :cond_1

    :goto_1
    move-object/from16 v2, v18

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 146
    invoke-virtual {v6, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 148
    :cond_2
    iget-object v1, v0, Ldef/bck;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v1, :cond_4

    iget-object v1, v0, Ldef/bck;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-interface {v1, v10}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 149
    iget-boolean v1, v0, Ldef/bck;->cEl:Z

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 150
    invoke-virtual {v6, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    :cond_4
    move-object/from16 v1, p2

    .line 153
    invoke-virtual {v1, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    move-object/from16 v2, p1

    .line 154
    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    if-eqz v3, :cond_5

    .line 157
    invoke-virtual {v3, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_2

    .line 159
    :cond_5
    new-instance v3, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    .line 160
    invoke-virtual {v3, v8}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setId(I)V

    .line 161
    invoke-virtual {v3, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 162
    invoke-virtual {v3, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 164
    invoke-interface {v2, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_6
    move-object/from16 v18, v2

    move-object v2, v1

    move-object/from16 v1, p2

    :goto_2
    move-object v1, v2

    move-object/from16 v2, v18

    goto/16 :goto_0

    :cond_7
    move-object/from16 v18, v2

    .line 167
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    :cond_8
    return-void
.end method

.method private b(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V
    .locals 22
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 176
    iget-object v2, v0, Ldef/bck;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 177
    sget-object v4, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Ldef/bck;->cFj:[Ljava/lang/String;

    const-string v8, "date_added"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 184
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 185
    sget-object v3, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 187
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    sget-object v5, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 191
    sget-object v7, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 192
    sget-object v9, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 193
    sget-object v10, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v11, 0x4

    aget-object v10, v10, v11

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 194
    sget-object v11, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v12, 0x5

    aget-object v11, v11, v12

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 195
    sget-object v12, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v13, 0x6

    aget-object v12, v12, v13

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 196
    sget-object v14, Ldef/bck;->cFj:[Ljava/lang/String;

    const/4 v15, 0x7

    aget-object v14, v14, v15

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 197
    sget-object v16, Ldef/bck;->cFj:[Ljava/lang/String;

    const/16 v17, 0x8

    aget-object v6, v16, v17

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getFloat(I)F

    move-result v6

    .line 198
    sget-object v16, Ldef/bck;->cFj:[Ljava/lang/String;

    const/16 v17, 0x9

    aget-object v4, v16, v17

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    .line 199
    sget-object v16, Ldef/bck;->cFj:[Ljava/lang/String;

    const/16 v17, 0xa

    aget-object v8, v16, v17

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 200
    sget-object v8, Ldef/bck;->cFj:[Ljava/lang/String;

    const/16 v16, 0xb

    aget-object v8, v8, v16

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    move-wide/from16 v18, v0

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 201
    sget-object v8, Ldef/bck;->cFj:[Ljava/lang/String;

    const/16 v16, 0xc

    aget-object v8, v8, v16

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v20, v2

    .line 203
    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;-><init>()V

    move-object/from16 v21, v8

    const/4 v8, 0x2

    .line 204
    invoke-virtual {v2, v8}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mu(I)V

    .line 205
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setPath(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setName(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v2, v7}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setTitle(Ljava/lang/String;)V

    .line 208
    invoke-virtual {v2, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mt(I)V

    .line 209
    invoke-virtual {v2, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setBucketName(Ljava/lang/String;)V

    .line 210
    invoke-virtual {v2, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setMimeType(Ljava/lang/String;)V

    .line 211
    invoke-virtual {v2, v12, v13}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cq(J)V

    .line 212
    invoke-virtual {v2, v14, v15}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cr(J)V

    .line 213
    invoke-virtual {v2, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bf(F)V

    .line 214
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bg(F)V

    move-wide/from16 v3, v18

    .line 215
    invoke-virtual {v2, v3, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setSize(J)V

    .line 216
    invoke-virtual {v2, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setDuration(J)V

    .line 219
    invoke-static/range {v21 .. v21}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "x"

    move-object/from16 v6, v21

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "x"

    .line 220
    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 221
    aget-object v7, v5, v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    .line 222
    aget-object v5, v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 224
    :goto_1
    invoke-virtual {v2, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setWidth(I)V

    .line 225
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setHeight(I)V

    move-wide v4, v3

    move-object/from16 v3, p0

    .line 228
    iget-object v6, v3, Ldef/bck;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v6, :cond_3

    iget-object v6, v3, Ldef/bck;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 229
    iget-boolean v4, v3, Ldef/bck;->cEl:Z

    if-nez v4, :cond_2

    :goto_2
    move-object v0, v3

    move-object/from16 v2, v20

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 230
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 232
    :cond_3
    iget-object v4, v3, Ldef/bck;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v4, :cond_5

    iget-object v4, v3, Ldef/bck;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-interface {v4, v11}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 233
    iget-boolean v4, v3, Ldef/bck;->cEl:Z

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    .line 234
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 236
    :cond_5
    iget-object v4, v3, Ldef/bck;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v4, :cond_7

    iget-object v4, v3, Ldef/bck;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 237
    iget-boolean v0, v3, Ldef/bck;->cEl:Z

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    .line 238
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    :cond_7
    move-object/from16 v0, p2

    .line 241
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    move-object/from16 v1, p1

    .line 242
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    if-eqz v4, :cond_8

    .line 245
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_3

    .line 247
    :cond_8
    new-instance v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    .line 248
    invoke-virtual {v4, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setId(I)V

    .line 249
    invoke-virtual {v4, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 252
    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    move-object v0, v3

    move-object/from16 v2, v20

    goto/16 :goto_0

    :cond_9
    move-object v3, v0

    move-object/from16 v0, p2

    move-object v0, v3

    goto/16 :goto_0

    :cond_a
    move-object v3, v0

    move-object/from16 v20, v2

    .line 255
    invoke-interface/range {v20 .. v20}, Landroid/database/Cursor;->close()V

    goto :goto_4

    :cond_b
    move-object v3, v0

    :goto_4
    return-void
.end method


# virtual methods
.method public aqJ()Ljava/util/ArrayList;
    .locals 4
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 265
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 266
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 267
    iget-object v2, p0, Ldef/bck;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_images:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 269
    invoke-direct {p0, v0, v1}, Ldef/bck;->a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 271
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 272
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 273
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 276
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 277
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 278
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public aqK()Ljava/util/ArrayList;
    .locals 4
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation

    .line 288
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 289
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 290
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 291
    iget-object v2, p0, Ldef/bck;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_videos:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 293
    invoke-direct {p0, v0, v1}, Ldef/bck;->b(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 295
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 296
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 297
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 299
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 300
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 301
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 302
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public aqL()Ljava/util/ArrayList;
    .locals 4
    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation

    .line 312
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 313
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 314
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 315
    iget-object v2, p0, Ldef/bck;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_images_videos:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 317
    invoke-direct {p0, v0, v1}, Ldef/bck;->a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 318
    invoke-direct {p0, v0, v1}, Ldef/bck;->b(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 320
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 321
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 322
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 324
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 325
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 326
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 327
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v2
.end method
