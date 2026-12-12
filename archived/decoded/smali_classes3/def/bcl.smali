.class public Ldef/bcl;
.super Ljava/lang/Object;
.source "MimikkoMediaReader.java"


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

.field private cFe:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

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

    const-string v1, "bucket_display_name"

    const-string v2, "date_added"

    .line 71
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bcl;->cFi:[Ljava/lang/String;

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

    .line 81
    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bcl;->cFj:[Ljava/lang/String;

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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "mime_type"

    .line 28
    iput-object v0, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    .line 44
    iput-object p1, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Ldef/bcl;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 47
    iput-object p3, p0, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 48
    iput-object p4, p0, Ldef/bcl;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 49
    iput-boolean p5, p0, Ldef/bcl;->cEl:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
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

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "mime_type"

    .line 28
    iput-object v0, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    .line 59
    iput-object p1, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    .line 61
    iput-object p2, p0, Ldef/bcl;->cFe:Ljava/util/List;

    .line 62
    iput-object p3, p0, Ldef/bcl;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 63
    iput-object p4, p0, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 64
    iput-object p5, p0, Ldef/bcl;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 65
    iput-boolean p6, p0, Ldef/bcl;->cEl:Z

    return-void
.end method

.method private a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V
    .locals 13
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

    const/4 v0, 0x0

    .line 108
    :try_start_0
    iget-object v1, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 109
    sget-object v3, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v4, Ldef/bcl;->cFi:[Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "=? or "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "=? or "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "=? or "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/bcl;->cFh:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "=?"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v1, "image/jpg"

    const-string v6, "image/jpeg"

    const-string v7, "image/png"

    const-string v8, "image/webp"

    filled-new-array {v1, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "date_modified"

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_b

    .line 120
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 121
    sget-object v2, Ldef/bcl;->cFi:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 123
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 127
    :cond_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    .line 132
    :cond_2
    sget-object v5, Ldef/bcl;->cFi:[Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 133
    sget-object v7, Ldef/bcl;->cFi:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 136
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 137
    invoke-virtual {p0, v4}, Ldef/bcl;->hw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 138
    invoke-virtual {p0, v9}, Ldef/bcl;->hv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 141
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "image/"

    .line 142
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_3
    move-object v10, v0

    .line 147
    :goto_1
    new-instance v11, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;-><init>()V

    .line 148
    invoke-virtual {v11, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mu(I)V

    .line 149
    invoke-virtual {v11, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setPath(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v11, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setName(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v11, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setTitle(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v11, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setBucketName(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v11, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setMimeType(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v11, v7, v8}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cq(J)V

    .line 159
    iget-object v2, p0, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v2, :cond_5

    iget-object v2, p0, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-interface {v2, v10}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 160
    iget-boolean v2, p0, Ldef/bcl;->cEl:Z

    if-nez v2, :cond_4

    goto/16 :goto_0

    .line 163
    :cond_4
    invoke-virtual {v11, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 166
    :cond_5
    iget-object v2, p0, Ldef/bcl;->cFe:Ljava/util/List;

    if-eqz v2, :cond_9

    .line 168
    iget-object v2, p0, Ldef/bcl;->cFe:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 169
    invoke-virtual {v4, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    :cond_7
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_9

    .line 175
    iget-boolean v2, p0, Ldef/bcl;->cEl:Z

    if-nez v2, :cond_8

    goto/16 :goto_0

    .line 176
    :cond_8
    invoke-virtual {v11, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 180
    :cond_9
    invoke-virtual {p2, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 181
    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    if-eqz v2, :cond_a

    .line 184
    invoke-virtual {v2, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto/16 :goto_0

    .line 186
    :cond_a
    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    .line 188
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v2, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 190
    invoke-interface {p1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_b
    if-eqz v1, :cond_c

    .line 196
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_c
    return-void

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_3
    if-eqz v1, :cond_d

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 198
    :cond_d
    throw p1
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

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 208
    iget-object v2, v1, Ldef/bcl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 209
    sget-object v4, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v5, Ldef/bcl;->cFj:[Ljava/lang/String;

    const-string v8, "date_added"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 217
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 218
    sget-object v3, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 220
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 221
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    sget-object v5, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 225
    sget-object v7, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 226
    sget-object v9, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v10, 0x3

    aget-object v9, v9, v10

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 227
    sget-object v10, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v11, 0x4

    aget-object v10, v10, v11

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 228
    sget-object v11, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v12, 0x5

    aget-object v11, v11, v12

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 229
    sget-object v12, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v13, 0x6

    aget-object v12, v12, v13

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 230
    sget-object v14, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/4 v15, 0x7

    aget-object v14, v14, v15

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 231
    sget-object v16, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/16 v17, 0x8

    aget-object v6, v16, v17

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getFloat(I)F

    move-result v6

    .line 232
    sget-object v16, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/16 v17, 0x9

    aget-object v4, v16, v17

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    .line 233
    sget-object v16, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/16 v17, 0xa

    aget-object v8, v16, v17

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 234
    sget-object v8, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/16 v16, 0xb

    aget-object v8, v8, v16

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    move-wide/from16 v18, v0

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 235
    sget-object v8, Ldef/bcl;->cFj:[Ljava/lang/String;

    const/16 v16, 0xc

    aget-object v8, v8, v16

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v20, v2

    .line 237
    :try_start_2
    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;-><init>()V

    move-object/from16 v21, v8

    const/4 v8, 0x2

    .line 238
    invoke-virtual {v2, v8}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mu(I)V

    .line 239
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setPath(Ljava/lang/String;)V

    .line 240
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setName(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v2, v7}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setTitle(Ljava/lang/String;)V

    .line 242
    invoke-virtual {v2, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mt(I)V

    .line 243
    invoke-virtual {v2, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setBucketName(Ljava/lang/String;)V

    .line 244
    invoke-virtual {v2, v11}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setMimeType(Ljava/lang/String;)V

    .line 245
    invoke-virtual {v2, v12, v13}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cq(J)V

    .line 246
    invoke-virtual {v2, v14, v15}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cr(J)V

    .line 247
    invoke-virtual {v2, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bf(F)V

    .line 248
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->bg(F)V

    move-wide/from16 v3, v18

    .line 249
    invoke-virtual {v2, v3, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setSize(J)V

    .line 250
    invoke-virtual {v2, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setDuration(J)V

    .line 253
    invoke-static/range {v21 .. v21}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "x"

    move-object/from16 v6, v21

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "x"

    .line 254
    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 255
    aget-object v7, v5, v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    .line 256
    aget-object v5, v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_1

    :cond_1
    const/4 v7, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 258
    :goto_1
    invoke-virtual {v2, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setWidth(I)V

    .line 259
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setHeight(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-wide v4, v3

    move-object/from16 v3, p0

    .line 262
    :try_start_3
    iget-object v6, v3, Ldef/bcl;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v6, :cond_3

    iget-object v6, v3, Ldef/bcl;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 263
    iget-boolean v4, v3, Ldef/bcl;->cEl:Z

    if-nez v4, :cond_2

    :goto_2
    move-object v1, v3

    move-object/from16 v2, v20

    move-object/from16 v0, p1

    goto/16 :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 265
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 267
    :cond_3
    iget-object v4, v3, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v4, :cond_5

    iget-object v4, v3, Ldef/bcl;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-interface {v4, v11}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 268
    iget-boolean v4, v3, Ldef/bcl;->cEl:Z

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    .line 270
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 272
    :cond_5
    iget-object v4, v3, Ldef/bcl;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v4, :cond_7

    iget-object v4, v3, Ldef/bcl;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 273
    iget-boolean v0, v3, Ldef/bcl;->cEl:Z

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    .line 275
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 277
    :cond_7
    iget-object v0, v3, Ldef/bcl;->cFe:Ljava/util/List;

    if-eqz v0, :cond_b

    .line 279
    iget-object v0, v3, Ldef/bcl;->cFe:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 280
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_3

    :cond_9
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_b

    .line 286
    iget-boolean v0, v3, Ldef/bcl;->cEl:Z

    if-nez v0, :cond_a

    goto :goto_2

    :cond_a
    const/4 v0, 0x0

    .line 287
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    :cond_b
    move-object/from16 v0, p2

    .line 291
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    move-object/from16 v1, p1

    .line 292
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    if-eqz v4, :cond_c

    .line 295
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_4

    .line 297
    :cond_c
    new-instance v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    .line 298
    invoke-virtual {v4, v9}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setId(I)V

    .line 299
    invoke-virtual {v4, v10}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 300
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->b(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 302
    invoke-interface {v1, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_4
    move-object v0, v1

    move-object v1, v3

    move-object/from16 v2, v20

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v20, v2

    :goto_5
    move-object/from16 v3, p0

    goto :goto_6

    :cond_d
    move-object v3, v1

    move-object v1, v0

    move-object/from16 v0, p2

    move-object v0, v1

    move-object v1, v3

    goto/16 :goto_0

    :catchall_3
    move-exception v0

    move-object v3, v1

    move-object/from16 v20, v2

    :goto_6
    if-eqz v20, :cond_e

    .line 308
    invoke-interface/range {v20 .. v20}, Landroid/database/Cursor;->close()V

    .line 310
    :cond_e
    throw v0

    :cond_f
    move-object v3, v1

    move-object/from16 v20, v2

    if-eqz v20, :cond_10

    .line 308
    invoke-interface/range {v20 .. v20}, Landroid/database/Cursor;->close()V

    :cond_10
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

    .line 319
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 320
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 321
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 322
    iget-object v2, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_images:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 324
    invoke-direct {p0, v0, v1}, Ldef/bcl;->a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 326
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 327
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 328
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 330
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

    .line 331
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 332
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 333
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

    .line 343
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 344
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 345
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 346
    iget-object v2, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_videos:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 348
    invoke-direct {p0, v0, v1}, Ldef/bcl;->b(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 350
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 351
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 352
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 354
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

    .line 355
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 356
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 357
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

    .line 367
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 368
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;-><init>()V

    const/4 v2, 0x1

    .line 369
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 370
    iget-object v2, p0, Ldef/bcl;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbg$n;->album_all_images_videos:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setName(Ljava/lang/String;)V

    .line 372
    invoke-direct {p0, v0, v1}, Ldef/bcl;->a(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 373
    invoke-direct {p0, v0, v1}, Ldef/bcl;->b(Ljava/util/Map;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V

    .line 375
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 376
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 377
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 379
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

    .line 380
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 381
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 382
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public hv(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 392
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0x2e

    .line 393
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 394
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 395
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public hw(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 405
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0x2e

    .line 406
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 407
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v1, 0x0

    .line 408
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p1
.end method
