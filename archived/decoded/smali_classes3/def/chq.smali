.class public abstract Ldef/chq;
.super Ljava/lang/Object;
.source "AbstractDao.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final ecg:Ldef/cik;

.field protected final ech:Ldef/cid;

.field protected final eci:Z

.field protected final ecj:Lorg/greenrobot/greendao/identityscope/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/greenrobot/greendao/identityscope/a<",
            "TK;TT;>;"
        }
    .end annotation
.end field

.field protected final eck:Lorg/greenrobot/greendao/identityscope/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/greenrobot/greendao/identityscope/b<",
            "TT;>;"
        }
    .end annotation
.end field

.field protected final ecl:Ldef/cio;

.field protected final ecm:Ldef/chs;

.field protected final ecn:I

.field private volatile eco:Ldef/cjd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cjd<",
            "TT;TK;>;"
        }
    .end annotation
.end field

.field private volatile ecp:Ldef/cjd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cjd<",
            "TT;TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/cik;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, v0}, Ldef/chq;-><init>(Ldef/cik;Ldef/chs;)V

    return-void
.end method

.method public constructor <init>(Ldef/cik;Ldef/chs;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Ldef/chq;->ecg:Ldef/cik;

    .line 83
    iput-object p2, p0, Ldef/chq;->ecm:Ldef/chs;

    .line 84
    iget-object p2, p1, Ldef/cik;->ech:Ldef/cid;

    iput-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    .line 85
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->aYi()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Landroid/database/sqlite/SQLiteDatabase;

    iput-boolean p2, p0, Ldef/chq;->eci:Z

    .line 86
    invoke-virtual {p1}, Ldef/cik;->aYq()Lorg/greenrobot/greendao/identityscope/a;

    move-result-object p2

    iput-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    .line 87
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    instance-of p2, p2, Lorg/greenrobot/greendao/identityscope/b;

    if-eqz p2, :cond_0

    .line 88
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    check-cast p2, Lorg/greenrobot/greendao/identityscope/b;

    iput-object p2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 90
    iput-object p2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    .line 92
    :goto_0
    iget-object p2, p1, Ldef/cik;->ecl:Ldef/cio;

    iput-object p2, p0, Ldef/chq;->ecl:Ldef/cio;

    .line 93
    iget-object p2, p1, Ldef/cik;->edo:Ldef/chy;

    if-eqz p2, :cond_1

    iget-object p1, p1, Ldef/cik;->edo:Ldef/chy;

    iget p1, p1, Ldef/chy;->ecw:I

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    iput p1, p0, Ldef/chq;->ecn:I

    return-void
.end method

.method private a(Ljava/lang/Object;Ldef/cif;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ldef/cif;",
            ")J"
        }
    .end annotation

    .line 364
    monitor-enter p2

    .line 365
    :try_start_0
    iget-boolean v0, p0, Ldef/chq;->eci:Z

    if-eqz v0, :cond_0

    .line 366
    invoke-interface {p2}, Ldef/cif;->aYm()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/sqlite/SQLiteStatement;

    .line 367
    invoke-virtual {p0, v0, p1}, Ldef/chq;->a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V

    .line 368
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v0

    monitor-exit p2

    return-wide v0

    .line 370
    :cond_0
    invoke-virtual {p0, p2, p1}, Ldef/chq;->a(Ldef/cif;Ljava/lang/Object;)V

    .line 371
    invoke-interface {p2}, Ldef/cif;->executeInsert()J

    move-result-wide v0

    monitor-exit p2

    return-wide v0

    :catchall_0
    move-exception p1

    .line 373
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private a(Ljava/lang/Object;Ldef/cif;Z)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ldef/cif;",
            "Z)J"
        }
    .end annotation

    .line 345
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->isDbLockedByCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 346
    invoke-direct {p0, p1, p2}, Ldef/chq;->a(Ljava/lang/Object;Ldef/cif;)J

    move-result-wide v0

    goto :goto_0

    .line 349
    :cond_0
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 351
    :try_start_0
    invoke-direct {p0, p1, p2}, Ldef/chq;->a(Ljava/lang/Object;Ldef/cif;)J

    move-result-wide v0

    .line 352
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 354
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->endTransaction()V

    :goto_0
    if-eqz p3, :cond_1

    const/4 p2, 0x1

    .line 358
    invoke-virtual {p0, p1, v0, v1, p2}, Ldef/chq;->a(Ljava/lang/Object;JZ)V

    :cond_1
    return-wide v0

    :catchall_0
    move-exception p1

    .line 354
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method private a(Landroid/database/Cursor;Landroid/database/CursorWindow;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "Landroid/database/CursorWindow;",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 496
    invoke-virtual {p2}, Landroid/database/CursorWindow;->getStartPosition()I

    move-result v0

    invoke-virtual {p2}, Landroid/database/CursorWindow;->getNumRows()I

    move-result p2

    add-int/2addr v0, p2

    const/4 p2, 0x0

    move v1, v0

    const/4 v0, 0x0

    .line 498
    :goto_0
    invoke-virtual {p0, p1, p2, p2}, Ldef/chq;->a(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    if-lt v0, v1, :cond_1

    .line 501
    invoke-direct {p0, p1}, Ldef/chq;->n(Landroid/database/Cursor;)Landroid/database/CursorWindow;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 505
    :cond_0
    invoke-virtual {v1}, Landroid/database/CursorWindow;->getStartPosition()I

    move-result v2

    invoke-virtual {v1}, Landroid/database/CursorWindow;->getNumRows()I

    move-result v1

    add-int/2addr v2, v1

    move v1, v2

    goto :goto_2

    .line 507
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_2

    :goto_1
    return-void

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private a(Ldef/cif;Ljava/lang/Iterable;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cif;",
            "Ljava/lang/Iterable<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 272
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 274
    :try_start_0
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 275
    :try_start_1
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_0

    .line 276
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->lock()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 279
    :cond_0
    :try_start_2
    iget-boolean v0, p0, Ldef/chq;->eci:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 280
    invoke-interface {p1}, Ldef/cif;->aYm()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/sqlite/SQLiteStatement;

    .line 281
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 282
    invoke-virtual {p0, v0, v2}, Ldef/chq;->a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V

    if-eqz p3, :cond_1

    .line 284
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v3

    .line 285
    invoke-virtual {p0, v2, v3, v4, v1}, Ldef/chq;->a(Ljava/lang/Object;JZ)V

    goto :goto_0

    .line 287
    :cond_1
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    goto :goto_0

    .line 291
    :cond_2
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 292
    invoke-virtual {p0, p1, v0}, Ldef/chq;->a(Ldef/cif;Ljava/lang/Object;)V

    if-eqz p3, :cond_3

    .line 294
    invoke-interface {p1}, Ldef/cif;->executeInsert()J

    move-result-wide v2

    .line 295
    invoke-virtual {p0, v0, v2, v3, v1}, Ldef/chq;->a(Ljava/lang/Object;JZ)V

    goto :goto_1

    .line 297
    :cond_3
    invoke-interface {p1}, Ldef/cif;->execute()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 302
    :cond_4
    :try_start_3
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p2, :cond_5

    .line 303
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p2}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    .line 306
    :cond_5
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 307
    :try_start_4
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 309
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V

    return-void

    :catchall_0
    move-exception p2

    .line 302
    :try_start_5
    iget-object p3, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p3, :cond_6

    .line 303
    iget-object p3, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p3}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    :cond_6
    throw p2

    :catchall_1
    move-exception p2

    .line 306
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    .line 309
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method private b(Ljava/lang/Object;Ldef/cif;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Ldef/cif;",
            ")V"
        }
    .end annotation

    .line 655
    instance-of v0, p1, Ljava/lang/Long;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 656
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p2, v1, v2, v3}, Ldef/cif;->bindLong(IJ)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 660
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v1, p1}, Ldef/cif;->bindString(ILjava/lang/String;)V

    .line 662
    :goto_0
    invoke-interface {p2}, Ldef/cif;->execute()V

    return-void

    .line 658
    :cond_1
    new-instance p1, Ldef/cht;

    const-string p2, "Cannot delete entity, key is null"

    invoke-direct {p1, p2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private h(Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/lang/Iterable<",
            "TK;>;)V"
        }
    .end annotation

    .line 666
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    .line 667
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYv()Ldef/cif;

    move-result-object v0

    .line 669
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->beginTransaction()V

    .line 671
    :try_start_0
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 672
    :try_start_1
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v1, :cond_0

    .line 673
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1}, Lorg/greenrobot/greendao/identityscope/a;->lock()V

    .line 674
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 678
    :try_start_2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 679
    invoke-virtual {p0, v2}, Ldef/chq;->ed(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 680
    invoke-direct {p0, v2, v0}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;)V

    if-eqz v1, :cond_1

    .line 682
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_2
    if-eqz p2, :cond_5

    .line 687
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 688
    invoke-direct {p0, p2, v0}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;)V

    if-eqz v1, :cond_3

    .line 690
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 695
    :goto_3
    :try_start_3
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p2, :cond_4

    .line 696
    iget-object p2, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p2}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    :cond_4
    throw p1

    .line 695
    :cond_5
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p1, :cond_6

    .line 696
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p1}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    .line 699
    :cond_6
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 700
    :try_start_4
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V

    if-eqz v1, :cond_7

    .line 701
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p1, :cond_7

    .line 702
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p1, v1}, Lorg/greenrobot/greendao/identityscope/a;->aS(Ljava/lang/Iterable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 705
    :cond_7
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V

    return-void

    :catchall_1
    move-exception p1

    .line 699
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    .line 705
    iget-object p2, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p2}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method private n(Landroid/database/Cursor;)Landroid/database/CursorWindow;
    .locals 1

    .line 519
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    .line 521
    :try_start_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    check-cast p1, Landroid/database/CrossProcessCursor;

    invoke-interface {p1}, Landroid/database/CrossProcessCursor;->getWindow()Landroid/database/CursorWindow;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    :goto_0
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->lock()V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->lock()V

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/util/Collection;)Ldef/ciy;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;)",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v1}, Ldef/cio;->aYy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Ldef/ciy;->d(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method protected final a(Landroid/database/Cursor;IZ)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "IZ)TT;"
        }
    .end annotation

    .line 533
    iget-object v0, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_0

    .line 536
    iget v0, p0, Ldef/chq;->ecn:I

    add-int/2addr v0, p2

    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v1

    .line 541
    :cond_0
    iget v0, p0, Ldef/chq;->ecn:I

    add-int/2addr v0, p2

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    if-eqz p3, :cond_1

    .line 542
    iget-object v2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    invoke-virtual {v2, v0, v1}, Lorg/greenrobot/greendao/identityscope/b;->dW(J)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_1
    iget-object v2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    invoke-virtual {v2, v0, v1}, Lorg/greenrobot/greendao/identityscope/b;->dX(J)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_2

    return-object v2

    .line 546
    :cond_2
    invoke-virtual {p0, p1, p2}, Ldef/chq;->d(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    .line 547
    invoke-virtual {p0, p1}, Ldef/chq;->ec(Ljava/lang/Object;)V

    if-eqz p3, :cond_3

    .line 549
    iget-object p2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    invoke-virtual {p2, v0, v1, p1}, Lorg/greenrobot/greendao/identityscope/b;->a(JLjava/lang/Object;)V

    goto :goto_1

    .line 551
    :cond_3
    iget-object p2, p0, Ldef/chq;->eck:Lorg/greenrobot/greendao/identityscope/b;

    invoke-virtual {p2, v0, v1, p1}, Lorg/greenrobot/greendao/identityscope/b;->b(JLjava/lang/Object;)V

    :goto_1
    return-object p1

    .line 555
    :cond_4
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_8

    .line 556
    invoke-virtual {p0, p1, p2}, Ldef/chq;->c(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object v0

    if-eqz p2, :cond_5

    if-nez v0, :cond_5

    return-object v1

    :cond_5
    if-eqz p3, :cond_6

    .line 561
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1, v0}, Lorg/greenrobot/greendao/identityscope/a;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2

    :cond_6
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1, v0}, Lorg/greenrobot/greendao/identityscope/a;->es(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_2
    if-eqz v1, :cond_7

    return-object v1

    .line 565
    :cond_7
    invoke-virtual {p0, p1, p2}, Ldef/chq;->d(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    .line 566
    invoke-virtual {p0, v0, p1, p3}, Ldef/chq;->b(Ljava/lang/Object;Ljava/lang/Object;Z)V

    return-object p1

    :cond_8
    if-eqz p2, :cond_9

    .line 572
    invoke-virtual {p0, p1, p2}, Ldef/chq;->c(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_9

    return-object v1

    .line 578
    :cond_9
    invoke-virtual {p0, p1, p2}, Ldef/chq;->d(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    .line 579
    invoke-virtual {p0, p1}, Ldef/chq;->ec(Ljava/lang/Object;)V

    return-object p1
.end method

.method protected final a(Ldef/chq;Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<O:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TO;*>;",
            "Landroid/database/Cursor;",
            "I)TO;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 586
    invoke-virtual {p1, p2, p3, v0}, Ldef/chq;->a(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method protected abstract a(Landroid/database/Cursor;Ljava/lang/Object;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "TT;I)V"
        }
    .end annotation
.end method

.method protected abstract a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteStatement;",
            "TT;)V"
        }
    .end annotation
.end method

.method protected abstract a(Ldef/cif;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cif;",
            "TT;)V"
        }
    .end annotation
.end method

.method protected a(Ljava/lang/Object;JZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JZ)V"
        }
    .end annotation

    const-wide/16 v0, -0x1

    cmp-long v2, p2, v0

    if-eqz v2, :cond_0

    .line 378
    invoke-virtual {p0, p1, p2, p3}, Ldef/chq;->b(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    .line 379
    invoke-virtual {p0, p2, p1, p4}, Ldef/chq;->b(Ljava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_0

    :cond_0
    const-string p1, "Could not insert row (executeInsert returned -1)"

    .line 382
    invoke-static {p1}, Ldef/chu;->pv(Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected a(Ljava/lang/Object;Landroid/database/sqlite/SQLiteStatement;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/database/sqlite/SQLiteStatement;",
            "Z)V"
        }
    .end annotation

    .line 814
    invoke-virtual {p0, p2, p1}, Ldef/chq;->a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V

    .line 815
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edl:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    .line 816
    invoke-virtual {p0, p1}, Ldef/chq;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 817
    instance-of v2, v1, Ljava/lang/Long;

    if-eqz v2, :cond_0

    .line 818
    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p2, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 822
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 824
    :goto_0
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 825
    invoke-virtual {p0, v1, p1, p3}, Ldef/chq;->b(Ljava/lang/Object;Ljava/lang/Object;Z)V

    return-void

    .line 820
    :cond_1
    new-instance p1, Ldef/cht;

    const-string p2, "Cannot update entity without key - was it inserted before?"

    invoke-direct {p1, p2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract aK(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method

.method protected abstract aL(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TK;"
        }
    .end annotation
.end method

.method public aM(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)V"
        }
    .end annotation

    .line 215
    invoke-virtual {p0}, Ldef/chq;->aov()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Ldef/chq;->b(Ljava/lang/Iterable;Z)V

    return-void
.end method

.method public aN(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)V"
        }
    .end annotation

    .line 259
    invoke-virtual {p0}, Ldef/chq;->aov()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Ldef/chq;->c(Ljava/lang/Iterable;Z)V

    return-void
.end method

.method public aO(Ljava/lang/Iterable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)V"
        }
    .end annotation

    .line 418
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 419
    invoke-virtual {p0, v3}, Ldef/chq;->aK(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-lez v1, :cond_4

    if-lez v2, :cond_4

    .line 426
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 427
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 428
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 429
    invoke-virtual {p0, v2}, Ldef/chq;->aK(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 430
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 432
    :cond_2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 436
    :cond_3
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->beginTransaction()V

    .line 438
    :try_start_0
    invoke-virtual {p0, v0}, Ldef/chq;->aR(Ljava/lang/Iterable;)V

    .line 439
    invoke-virtual {p0, v1}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 440
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 442
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V

    goto :goto_2

    :catchall_0
    move-exception p1

    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1

    :cond_4
    if-lez v2, :cond_5

    .line 445
    invoke-virtual {p0, p1}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    goto :goto_2

    :cond_5
    if-lez v1, :cond_6

    .line 447
    invoke-virtual {p0, p1}, Ldef/chq;->aR(Ljava/lang/Iterable;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public aP(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 715
    invoke-direct {p0, p1, v0}, Ldef/chq;->h(Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    return-void
.end method

.method public aQ(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TK;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 733
    invoke-direct {p0, v0, p1}, Ldef/chq;->h(Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    return-void
.end method

.method public aR(Ljava/lang/Iterable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;)V"
        }
    .end annotation

    .line 860
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYw()Ldef/cif;

    move-result-object v0

    .line 861
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->beginTransaction()V

    .line 865
    :try_start_0
    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 866
    :try_start_1
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v1, :cond_0

    .line 867
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1}, Lorg/greenrobot/greendao/identityscope/a;->lock()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 870
    :cond_0
    :try_start_2
    iget-boolean v1, p0, Ldef/chq;->eci:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 871
    invoke-interface {v0}, Ldef/cif;->aYm()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/database/sqlite/SQLiteStatement;

    .line 872
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 873
    invoke-virtual {p0, v3, v1, v2}, Ldef/chq;->a(Ljava/lang/Object;Landroid/database/sqlite/SQLiteStatement;Z)V

    goto :goto_0

    .line 876
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 877
    invoke-virtual {p0, v1, v0, v2}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 881
    :cond_2
    :try_start_3
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p1, :cond_3

    .line 882
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p1}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    .line 885
    :cond_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 886
    :try_start_4
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 891
    :try_start_5
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    const/4 p1, 0x0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 897
    throw p1

    :catchall_0
    move-exception p1

    .line 881
    :try_start_6
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v1, :cond_4

    .line 882
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    :cond_4
    throw p1

    :catchall_1
    move-exception p1

    .line 885
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw p1
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    .line 891
    :try_start_8
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_1

    .line 897
    throw p1

    :catch_1
    move-exception p1

    throw p1

    :catch_2
    move-exception p1

    .line 891
    :try_start_9
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_3

    :goto_2
    if-nez p1, :cond_5

    return-void

    .line 902
    :cond_5
    throw p1

    :catch_3
    move-exception v0

    const-string v1, "Could not end transaction (rethrowing initial exception)"

    .line 894
    invoke-static {v1, v0}, Ldef/chu;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 895
    throw p1
.end method

.method public aXA()Ldef/cjd;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cjd<",
            "TT;TK;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 961
    iget-object v0, p0, Ldef/chq;->eco:Ldef/cjd;

    if-nez v0, :cond_0

    .line 962
    new-instance v0, Ldef/cjd;

    invoke-static {}, Lrx/schedulers/Schedulers;->io()Lrx/Scheduler;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/cjd;-><init>(Ldef/chq;Lrx/Scheduler;)V

    iput-object v0, p0, Ldef/chq;->eco:Ldef/cjd;

    .line 964
    :cond_0
    iget-object v0, p0, Ldef/chq;->eco:Ldef/cjd;

    return-object v0
.end method

.method public aXB()Ldef/cid;
    .locals 1

    .line 969
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    return-object v0
.end method

.method public aXm()Ldef/chs;
    .locals 1

    .line 97
    iget-object v0, p0, Ldef/chq;->ecm:Ldef/chs;

    return-object v0
.end method

.method aXn()Ldef/cio;
    .locals 1

    .line 101
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->ecl:Ldef/cio;

    return-object v0
.end method

.method public aXo()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edj:Ljava/lang/String;

    return-object v0
.end method

.method public aXp()[Ldef/chy;
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edk:[Ldef/chy;

    return-object v0
.end method

.method public aXq()Ldef/chy;
    .locals 1

    .line 113
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edo:Ldef/chy;

    return-object v0
.end method

.method public aXr()[Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edl:[Ljava/lang/String;

    return-object v0
.end method

.method public aXs()[Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edm:[Ljava/lang/String;

    return-object v0
.end method

.method public aXt()[Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edn:[Ljava/lang/String;

    return-object v0
.end method

.method public aXu()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    iget-object v1, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v1}, Ldef/cio;->aYy()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 178
    invoke-virtual {p0, v0}, Ldef/chq;->l(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public aXv()V
    .locals 1

    .line 196
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->clear()V

    :cond_0
    return-void
.end method

.method public aXw()V
    .locals 3

    .line 616
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DELETE FROM \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v2, v2, Ldef/cik;->edj:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/cid;->execSQL(Ljava/lang/String;)V

    .line 617
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_0

    .line 618
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->clear()V

    :cond_0
    return-void
.end method

.method public aXx()Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 793
    invoke-static {p0}, Ldef/ciz;->b(Ldef/chq;)Ldef/ciz;

    move-result-object v0

    return-object v0
.end method

.method protected aXy()V
    .locals 3

    .line 916
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edm:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 917
    :cond_0
    new-instance v0, Ldef/cht;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v2, v2, Ldef/cik;->edj:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") does not have a single-column primary key"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aXz()Ldef/cjd;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cjd<",
            "TT;TK;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 947
    iget-object v0, p0, Ldef/chq;->ecp:Ldef/cjd;

    if-nez v0, :cond_0

    .line 948
    new-instance v0, Ldef/cjd;

    invoke-direct {v0, p0}, Ldef/cjd;-><init>(Ldef/chq;)V

    iput-object v0, p0, Ldef/chq;->ecp:Ldef/cjd;

    .line 950
    :cond_0
    iget-object v0, p0, Ldef/chq;->ecp:Ldef/cjd;

    return-object v0
.end method

.method public varargs ak([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 224
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Ldef/chq;->aov()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Ldef/chq;->b(Ljava/lang/Iterable;Z)V

    return-void
.end method

.method public varargs al([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 268
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Ldef/chq;->aov()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Ldef/chq;->c(Ljava/lang/Iterable;Z)V

    return-void
.end method

.method public varargs am([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 407
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/chq;->aO(Ljava/lang/Iterable;)V

    return-void
.end method

.method public varargs an([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 724
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/chq;->h(Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    return-void
.end method

.method public varargs ao([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TK;)V"
        }
    .end annotation

    .line 742
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Ldef/chq;->h(Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    return-void
.end method

.method protected abstract aov()Z
.end method

.method public varargs ap([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 912
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/chq;->aR(Ljava/lang/Iterable;)V

    return-void
.end method

.method protected abstract b(Ljava/lang/Object;J)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;J)TK;"
        }
    .end annotation
.end method

.method public b(Ljava/lang/Iterable;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 236
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYt()Ldef/cif;

    move-result-object v0

    .line 237
    invoke-direct {p0, v0, p1, p2}, Ldef/chq;->a(Ldef/cif;Ljava/lang/Iterable;Z)V

    return-void
.end method

.method protected b(Ljava/lang/Object;Ldef/cif;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ldef/cif;",
            "Z)V"
        }
    .end annotation

    .line 798
    invoke-virtual {p0, p2, p1}, Ldef/chq;->a(Ldef/cif;Ljava/lang/Object;)V

    .line 799
    iget-object v0, p0, Ldef/chq;->ecg:Ldef/cik;

    iget-object v0, v0, Ldef/cik;->edl:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    .line 800
    invoke-virtual {p0, p1}, Ldef/chq;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 801
    instance-of v2, v1, Ljava/lang/Long;

    if-eqz v2, :cond_0

    .line 802
    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p2, v0, v2, v3}, Ldef/cif;->bindLong(IJ)V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 806
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Ldef/cif;->bindString(ILjava/lang/String;)V

    .line 808
    :goto_0
    invoke-interface {p2}, Ldef/cif;->execute()V

    .line 809
    invoke-virtual {p0, v1, p1, p3}, Ldef/chq;->b(Ljava/lang/Object;Ljava/lang/Object;Z)V

    return-void

    .line 804
    :cond_1
    new-instance p1, Ldef/cht;

    const-string p2, "Cannot update entity without key - was it inserted before?"

    invoke-direct {p1, p2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected final b(Ljava/lang/Object;Ljava/lang/Object;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TT;Z)V"
        }
    .end annotation

    .line 835
    invoke-virtual {p0, p2}, Ldef/chq;->ec(Ljava/lang/Object;)V

    .line 836
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p3, :cond_0

    .line 838
    iget-object p3, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p3, p1, p2}, Lorg/greenrobot/greendao/identityscope/a;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 840
    :cond_0
    iget-object p3, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p3, p1, p2}, Lorg/greenrobot/greendao/identityscope/a;->q(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected abstract c(Landroid/database/Cursor;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TK;"
        }
    .end annotation
.end method

.method public c(Ljava/lang/Iterable;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYu()Ldef/cif;

    move-result-object v0

    .line 250
    invoke-direct {p0, v0, p1, p2}, Ldef/chq;->a(Ldef/cif;Ljava/lang/Iterable;Z)V

    return-void
.end method

.method public count()J
    .locals 2

    .line 922
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYx()Ldef/cif;

    move-result-object v0

    invoke-interface {v0}, Ldef/cif;->simpleQueryForLong()J

    move-result-wide v0

    return-wide v0
.end method

.method protected abstract d(Landroid/database/Cursor;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TT;"
        }
    .end annotation
.end method

.method public dT(Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_0

    .line 184
    invoke-virtual {p0, p1}, Ldef/chq;->ed(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 185
    iget-object v1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v1, v0, p1}, Lorg/greenrobot/greendao/identityscope/a;->r(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public dU(Ljava/lang/Object;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)J"
        }
    .end annotation

    .line 319
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYt()Ldef/cif;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ldef/chq;->a(Ljava/lang/Object;Ldef/cif;Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public dV(Ljava/lang/Object;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)J"
        }
    .end annotation

    .line 331
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYu()Ldef/cif;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Ldef/chq;->a(Ljava/lang/Object;Ldef/cif;Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public dV(J)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 152
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v0, p2

    .line 153
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    iget-object p2, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {p2}, Ldef/cio;->aYB()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 154
    invoke-virtual {p0, p1}, Ldef/chq;->j(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public dW(Ljava/lang/Object;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)J"
        }
    .end annotation

    .line 340
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYu()Ldef/cif;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ldef/chq;->a(Ljava/lang/Object;Ldef/cif;Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public dX(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 394
    invoke-virtual {p0, p1}, Ldef/chq;->aK(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 395
    invoke-virtual {p0, p1}, Ldef/chq;->eb(Ljava/lang/Object;)V

    goto :goto_0

    .line 397
    :cond_0
    invoke-virtual {p0, p1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    :goto_0
    return-void
.end method

.method public dY(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 624
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    .line 625
    invoke-virtual {p0, p1}, Ldef/chq;->ed(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 626
    invoke-virtual {p0, p1}, Ldef/chq;->dZ(Ljava/lang/Object;)V

    return-void
.end method

.method public dZ(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 631
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    .line 632
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYv()Ldef/cif;

    move-result-object v0

    .line 633
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->isDbLockedByCurrentThread()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 634
    monitor-enter v0

    .line 635
    :try_start_0
    invoke-direct {p0, p1, v0}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;)V

    .line 636
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 639
    :cond_0
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->beginTransaction()V

    .line 641
    :try_start_1
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 642
    :try_start_2
    invoke-direct {p0, p1, v0}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;)V

    .line 643
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 644
    :try_start_3
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 646
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    .line 649
    :goto_0
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_1

    .line 650
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0, p1}, Lorg/greenrobot/greendao/identityscope/a;->remove(Ljava/lang/Object;)V

    :cond_1
    return-void

    :catchall_1
    move-exception p1

    .line 643
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    .line 646
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method public varargs e(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 591
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v2}, Ldef/cio;->aYy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 592
    invoke-virtual {p0, p1}, Ldef/chq;->l(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public ea(Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 747
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    .line 748
    invoke-virtual {p0, p1}, Ldef/chq;->ed(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 749
    iget-object v1, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v1}, Ldef/cio;->aYA()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 750
    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 751
    iget-object v4, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v4, v1, v3}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 753
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 757
    invoke-interface {v1}, Landroid/database/Cursor;->isLast()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 760
    invoke-virtual {p0, v1, p1, v5}, Ldef/chq;->a(Landroid/database/Cursor;Ljava/lang/Object;I)V

    .line 761
    invoke-virtual {p0, v0, p1, v2}, Ldef/chq;->b(Ljava/lang/Object;Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 763
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-void

    .line 758
    :cond_0
    :try_start_1
    new-instance p1, Ldef/cht;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected unique result, but count was "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw p1

    .line 755
    :cond_1
    new-instance v2, Ldef/cht;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Entity does not exist in the database anymore: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " with key "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 763
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw p1
.end method

.method public eb(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 768
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    .line 769
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYw()Ldef/cif;

    move-result-object v0

    .line 770
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->isDbLockedByCurrentThread()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 771
    monitor-enter v0

    .line 772
    :try_start_0
    iget-boolean v1, p0, Ldef/chq;->eci:Z

    if-eqz v1, :cond_0

    .line 773
    invoke-interface {v0}, Ldef/cif;->aYm()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p0, p1, v1, v2}, Ldef/chq;->a(Ljava/lang/Object;Landroid/database/sqlite/SQLiteStatement;Z)V

    goto :goto_0

    .line 775
    :cond_0
    invoke-virtual {p0, p1, v0, v2}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;Z)V

    .line 777
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 780
    :cond_1
    iget-object v1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v1}, Ldef/cid;->beginTransaction()V

    .line 782
    :try_start_1
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 783
    :try_start_2
    invoke-virtual {p0, p1, v0, v2}, Ldef/chq;->b(Ljava/lang/Object;Ldef/cif;Z)V

    .line 784
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 785
    :try_start_3
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 787
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V

    :goto_1
    return-void

    :catchall_1
    move-exception p1

    .line 784
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    .line 787
    iget-object v0, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method protected ec(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method protected ed(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TK;"
        }
    .end annotation

    .line 927
    invoke-virtual {p0, p1}, Ldef/chq;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    .line 930
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Entity may not be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 932
    :cond_0
    new-instance p1, Ldef/cht;

    const-string v0, "Entity has no key"

    invoke-direct {p1, v0}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-object v0
.end method

.method protected j(Landroid/database/Cursor;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")TT;"
        }
    .end annotation

    .line 159
    :try_start_0
    invoke-virtual {p0, p1}, Ldef/chq;->k(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method protected k(Landroid/database/Cursor;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")TT;"
        }
    .end annotation

    .line 166
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 169
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->isLast()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 172
    invoke-virtual {p0, p1, v0, v1}, Ldef/chq;->a(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 170
    :cond_1
    new-instance v0, Ldef/cht;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected unique result, but count was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected l(Landroid/database/Cursor;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 203
    :try_start_0
    invoke-virtual {p0, p1}, Ldef/chq;->m(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method protected m(Landroid/database/Cursor;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 453
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 455
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    .line 457
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 460
    instance-of v3, p1, Landroid/database/CrossProcessCursor;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 461
    move-object v2, p1

    check-cast v2, Landroid/database/CrossProcessCursor;

    invoke-interface {v2}, Landroid/database/CrossProcessCursor;->getWindow()Landroid/database/CursorWindow;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 463
    invoke-virtual {v2}, Landroid/database/CursorWindow;->getNumRows()I

    move-result v3

    if-ne v3, v0, :cond_1

    .line 464
    new-instance p1, Ldef/cil;

    invoke-direct {p1, v2}, Ldef/cil;-><init>(Landroid/database/CursorWindow;)V

    const/4 v3, 0x1

    goto :goto_0

    .line 467
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Window vs. result size: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/CursorWindow;->getNumRows()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/chu;->d(Ljava/lang/String;)I

    :cond_2
    const/4 v3, 0x0

    .line 472
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 473
    iget-object v5, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v5, :cond_3

    .line 474
    iget-object v5, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v5}, Lorg/greenrobot/greendao/identityscope/a;->lock()V

    .line 475
    iget-object v5, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v5, v0}, Lorg/greenrobot/greendao/identityscope/a;->sX(I)V

    :cond_3
    if-nez v3, :cond_4

    if-eqz v2, :cond_4

    .line 479
    :try_start_0
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_4

    .line 480
    invoke-direct {p0, p1, v2, v1}, Ldef/chq;->a(Landroid/database/Cursor;Landroid/database/CursorWindow;Ljava/util/List;)V

    goto :goto_1

    .line 483
    :cond_4
    invoke-virtual {p0, p1, v4, v4}, Ldef/chq;->a(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 484
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    .line 487
    :goto_1
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz p1, :cond_6

    .line 488
    iget-object p1, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {p1}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 487
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_5

    .line 488
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->unlock()V

    :cond_5
    throw p1

    :cond_6
    :goto_2
    return-object v1
.end method

.method public varargs o(Ljava/lang/String;[Ljava/lang/Object;)Ldef/ciy;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 600
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 601
    invoke-virtual {p0, p1, p2}, Ldef/chq;->a(Ljava/lang/String;Ljava/util/Collection;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method public y(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TT;"
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Ldef/chq;->aXy()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 139
    :cond_0
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_1

    .line 140
    iget-object v0, p0, Ldef/chq;->ecj:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0, p1}, Lorg/greenrobot/greendao/identityscope/a;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 145
    :cond_1
    iget-object v0, p0, Ldef/chq;->ecl:Ldef/cio;

    invoke-virtual {v0}, Ldef/cio;->aYA()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 146
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    .line 147
    iget-object p1, p0, Ldef/chq;->ech:Ldef/cid;

    invoke-interface {p1, v0, v1}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 148
    invoke-virtual {p0, p1}, Ldef/chq;->j(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
