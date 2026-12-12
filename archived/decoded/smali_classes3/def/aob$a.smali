.class public Ldef/aob$a;
.super Ljava/lang/Object;
.source "SqliteDatabaseImpl.java"

# interfaces
.implements Ldef/any$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private final bxi:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadModel;",
            ">;"
        }
    .end annotation
.end field

.field private final bxj:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lcom/liulishuo/filedownloader/model/a;",
            ">;>;"
        }
    .end annotation
.end field

.field private final bxu:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadModel;",
            ">;"
        }
    .end annotation
.end field

.field private bxv:Ldef/aob$b;

.field final synthetic bxw:Ldef/aob;


# direct methods
.method constructor <init>(Ldef/aob;)V
    .locals 1

    const/4 v0, 0x0

    .line 276
    invoke-direct {p0, p1, v0, v0}, Ldef/aob$a;-><init>(Ldef/aob;Landroid/util/SparseArray;Landroid/util/SparseArray;)V

    return-void
.end method

.method constructor <init>(Ldef/aob;Landroid/util/SparseArray;Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadModel;",
            ">;",
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lcom/liulishuo/filedownloader/model/a;",
            ">;>;)V"
        }
    .end annotation

    .line 280
    iput-object p1, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ldef/aob$a;->bxu:Landroid/util/SparseArray;

    .line 281
    iput-object p2, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    .line 282
    iput-object p3, p0, Ldef/aob$a;->bxj:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public TC()V
    .locals 11

    .line 292
    iget-object v0, p0, Ldef/aob$a;->bxv:Ldef/aob$b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aob$a;->bxv:Ldef/aob$b;

    invoke-virtual {v0}, Ldef/aob$b;->TC()V

    .line 294
    :cond_0
    iget-object v0, p0, Ldef/aob$a;->bxu:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-gez v0, :cond_1

    return-void

    .line 297
    :cond_1
    iget-object v1, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v1}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    .line 300
    :try_start_0
    iget-object v3, p0, Ldef/aob$a;->bxu:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 301
    iget-object v4, p0, Ldef/aob$a;->bxu:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    .line 302
    iget-object v5, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v5}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    const-string v6, "filedownloader"

    const-string v7, "_id = ?"

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/String;

    .line 303
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v1

    .line 302
    invoke-virtual {v5, v6, v7, v9}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 304
    iget-object v5, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v5}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    const-string v6, "filedownloader"

    invoke-virtual {v4}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->UJ()Landroid/content/ContentValues;

    move-result-object v7

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v9, v7}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 306
    invoke-virtual {v4}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->UM()I

    move-result v5

    if-le v5, v8, :cond_3

    .line 307
    iget-object v5, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-virtual {v5, v3}, Ldef/aob;->iq(I)Ljava/util/List;

    move-result-object v5

    .line 308
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-gtz v6, :cond_2

    goto :goto_2

    .line 310
    :cond_2
    iget-object v6, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v6}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    const-string v7, "filedownloaderConnection"

    const-string v10, "id = ?"

    new-array v8, v8, [Ljava/lang/String;

    .line 311
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v1

    .line 310
    invoke-virtual {v6, v7, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 312
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/liulishuo/filedownloader/model/a;

    .line 313
    invoke-virtual {v4}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/liulishuo/filedownloader/model/a;->setId(I)V

    .line 314
    iget-object v6, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v6}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    const-string v7, "filedownloaderConnection"

    .line 315
    invoke-virtual {v5}, Lcom/liulishuo/filedownloader/model/a;->UJ()Landroid/content/ContentValues;

    move-result-object v5

    .line 314
    invoke-virtual {v6, v7, v9, v5}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 321
    :cond_4
    iget-object v0, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    if-eqz v0, :cond_6

    iget-object v0, p0, Ldef/aob$a;->bxj:Landroid/util/SparseArray;

    if-eqz v0, :cond_6

    .line 322
    iget-object v0, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    :goto_3
    if-ge v1, v0, :cond_6

    .line 324
    iget-object v2, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    invoke-virtual {v2}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v2

    .line 325
    iget-object v3, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-virtual {v3, v2}, Ldef/aob;->iq(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 327
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_5

    .line 328
    iget-object v4, p0, Ldef/aob$a;->bxj:Landroid/util/SparseArray;

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 333
    :cond_6
    iget-object v0, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v0}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 335
    iget-object v0, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v0}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :goto_4
    iget-object v1, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-static {v1}, Ldef/aob;->a(Ldef/aob;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v0
.end method

.method public a(ILcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 1

    .line 351
    iget-object v0, p0, Ldef/aob$a;->bxu:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public d(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 0

    return-void
.end method

.method public e(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 2

    .line 346
    iget-object v0, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aob$a;->bxi:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadModel;",
            ">;"
        }
    .end annotation

    .line 287
    new-instance v0, Ldef/aob$b;

    iget-object v1, p0, Ldef/aob$a;->bxw:Ldef/aob;

    invoke-direct {v0, v1}, Ldef/aob$b;-><init>(Ldef/aob;)V

    iput-object v0, p0, Ldef/aob$a;->bxv:Ldef/aob$b;

    return-object v0
.end method
