.class public Ldef/bat;
.super Ljava/lang/Object;
.source "NoteDbManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteDbManager"

.field private static czo:Ldef/bat;


# instance fields
.field private final czn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private czp:Lcom/mimikko/mimikkoui/note/model/db/b;

.field private czq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "/1"

    const-string v1, "/0/1"

    const-string v2, "/0/2"

    const-string v3, "/0/3"

    .line 55
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ldef/bat;->czn:Ljava/util/List;

    return-void
.end method

.method private a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
    .locals 2
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    if-nez p2, :cond_0

    .line 573
    new-instance p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-direct {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;-><init>()V

    .line 575
    :cond_0
    iget-object v0, p1, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setTitle(Ljava/lang/String;)V

    .line 576
    iget-wide v0, p1, Ldef/bau;->parentId:J

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setParentId(J)V

    .line 577
    iget-wide v0, p1, Ldef/bau;->createTime:J

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setCreateTime(J)V

    .line 578
    iget-wide v0, p1, Ldef/bau;->updateTime:J

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setUpdateTime(J)V

    .line 579
    iget v0, p1, Ldef/bau;->type:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setType(I)V

    .line 580
    iget v0, p1, Ldef/bau;->childNum:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setChildNum(I)V

    .line 581
    iget-wide v0, p1, Ldef/bau;->contentId:J

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setContentId(J)V

    .line 582
    iget-object v0, p1, Ldef/bau;->path:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setPath(Ljava/lang/String;)V

    .line 583
    iget v0, p1, Ldef/bau;->cate:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setCate(I)V

    .line 584
    iget v0, p1, Ldef/bau;->flag:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setFlag(I)V

    .line 585
    iget-object v0, p1, Ldef/bau;->tag:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setTag(Ljava/lang/String;)V

    .line 586
    iget-boolean v0, p1, Ldef/bau;->deleted:Z

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setDeleted(Z)V

    .line 587
    iget-boolean p1, p1, Ldef/bau;->locked:Z

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setLocked(Z)V

    return-object p2
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;
    .locals 3
    .param p1    # Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 543
    new-instance v0, Ldef/bau;

    invoke-direct {v0}, Ldef/bau;-><init>()V

    .line 544
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bau;->id:J

    .line 545
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 546
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getParentId()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bau;->parentId:J

    .line 547
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 548
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getType()I

    move-result v1

    iput v1, v0, Ldef/bau;->type:I

    .line 549
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCreateTime()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bau;->createTime:J

    .line 550
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getUpdateTime()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bau;->updateTime:J

    .line 551
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bau;->path:Ljava/lang/String;

    .line 552
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getChildNum()I

    move-result v1

    iput v1, v0, Ldef/bau;->childNum:I

    .line 553
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getContentId()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bau;->contentId:J

    .line 554
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCate()I

    move-result v1

    iput v1, v0, Ldef/bau;->cate:I

    .line 555
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getFlag()I

    move-result v1

    iput v1, v0, Ldef/bau;->flag:I

    .line 556
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTag()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bau;->tag:Ljava/lang/String;

    .line 557
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getDeleted()Z

    move-result v1

    iput-boolean v1, v0, Ldef/bau;->deleted:Z

    .line 558
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getLocked()Z

    move-result p1

    iput-boolean p1, v0, Ldef/bau;->locked:Z

    return-object v0
.end method

.method private a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Ldef/bau;
    .locals 2
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 564
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p1, Ldef/bau;->contentId:J

    .line 565
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getContent()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ldef/bau;->content:Ljava/lang/String;

    return-object p1
.end method

.method private synthetic a(Ldef/bau;JLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 2
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    iget-wide v0, p1, Ldef/bau;->parentId:J

    .line 304
    iput-wide p2, p1, Ldef/bau;->parentId:J

    .line 305
    invoke-virtual {p0, p1}, Ldef/bat;->d(Ldef/bau;)V

    .line 306
    invoke-direct {p0, p4, v0, v1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;J)V

    const/4 p1, 0x1

    .line 307
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private synthetic a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 4
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteNote model="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    iget-wide v2, p1, Ldef/bau;->id:J

    .line 256
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ldef/cjb;

    invoke-virtual {v0, v1, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    if-eqz v0, :cond_0

    .line 259
    invoke-direct {p0, p2, v0}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Z

    move-result v0

    .line 260
    iget-wide v1, p1, Ldef/bau;->parentId:J

    invoke-direct {p0, p2, v1, v2}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;J)V

    .line 261
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x1

    .line 263
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private synthetic a(Ldef/bau;ZLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 7
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    iget-object v2, p1, Ldef/bau;->title:Ljava/lang/String;

    iget-wide v3, p1, Ldef/bau;->parentId:J

    iget-wide v5, p1, Ldef/bau;->id:J

    move-object v0, p0

    move-object v1, p3

    invoke-direct/range {v0 .. v6}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/bau;->title:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 325
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Ldef/bau;->updateTime:J

    .line 327
    :cond_0
    const-class p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p3, p2}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object p2

    sget-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    iget-wide v1, p1, Ldef/bau;->id:J

    .line 328
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ldef/cjb;

    invoke-virtual {p2, v0, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p2

    .line 329
    invoke-virtual {p2}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object p2

    .line 330
    invoke-virtual {p2}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    .line 331
    iget v0, p1, Ldef/bau;->type:I

    if-nez v0, :cond_2

    .line 333
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v2, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;->czC:Ldef/chy;

    iget-wide v3, p1, Ldef/bau;->contentId:J

    .line 334
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v2

    new-array v1, v1, [Ldef/cjb;

    invoke-virtual {v0, v2, v1}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 335
    invoke-virtual {v0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    if-eqz v0, :cond_1

    .line 338
    invoke-direct {p0, p1, v0}, Ldef/bat;->b(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->eb(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string p2, "NoteDbManager"

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "can not find note content model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 343
    invoke-virtual {p0, p1}, Ldef/bat;->c(Ldef/bau;)Z

    :cond_2
    :goto_0
    if-eqz p2, :cond_3

    .line 347
    invoke-direct {p0, p1, p2}, Ldef/bat;->a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/mimikko/mimikkoui/note/model/db/b;->eb(Ljava/lang/Object;)V

    .line 348
    iget-wide p1, p1, Ldef/bau;->parentId:J

    invoke-direct {p0, p3, p1, p2}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;J)V

    goto :goto_1

    .line 351
    :cond_3
    invoke-virtual {p0, p1}, Ldef/bat;->a(Ldef/bau;)V

    :goto_1
    const/4 p1, 0x1

    .line 353
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private a(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/functions/Function<",
            "Lcom/mimikko/mimikkoui/note/model/db/b;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    .line 477
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    new-instance v1, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;-><init>(Ldef/bat;Lio/reactivex/functions/Function;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->c(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/db/b;Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 4

    .line 442
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object p1

    .line 444
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czE:Ldef/chy;

    invoke-virtual {v0, p2}, Ldef/chy;->px(Ljava/lang/String;)Ldef/cjb;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czE:Ldef/chy;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "(%)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 445
    invoke-virtual {v1, v2}, Ldef/chy;->px(Ljava/lang/String;)Ldef/cjb;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ldef/cjb;

    .line 444
    invoke-virtual {p1, v0, v1, v3}, Ldef/ciz;->b(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ldef/cjb;

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    .line 446
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v3, p3}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object p3

    aput-object p3, v1, v2

    sget-object p3, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    .line 447
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p3, p4}, Ldef/chy;->ef(Ljava/lang/Object;)Ldef/cjb;

    move-result-object p3

    const/4 p4, 0x1

    aput-object p3, v1, p4

    .line 444
    invoke-virtual {p1, v0, v1}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    new-array p3, p4, [Ldef/chy;

    sget-object p5, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czE:Ldef/chy;

    aput-object p5, p3, v2

    .line 448
    invoke-virtual {p1, p3}, Ldef/ciz;->b([Ldef/chy;)Ldef/ciz;

    move-result-object p1

    .line 449
    invoke-virtual {p1}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object p1

    .line 450
    invoke-virtual {p1}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 452
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-lez p3, :cond_0

    .line 453
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 456
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 457
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object p1

    const-string p3, "NoteDbManager"

    .line 458
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "findTitle = "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p3, p5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 460
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "(1)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    const-string p3, "("

    .line 462
    invoke-virtual {p1, p3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    const-string p5, ")"

    .line 463
    invoke-virtual {p1, p5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p5

    if-ge p3, p5, :cond_2

    if-lez p3, :cond_2

    add-int/2addr p3, p4

    .line 465
    invoke-virtual {p1, p3, p5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 466
    invoke-direct {p0, p1}, Ldef/bat;->gQ(Ljava/lang/String;)I

    move-result p1

    .line 467
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "("

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p1, p4

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_2
    :goto_1
    return-object p2
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V
    .locals 5

    .line 108
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->aXx()Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czJ:Ldef/chy;

    iget-object v2, p0, Ldef/bat;->czn:Ljava/util/List;

    .line 109
    invoke-virtual {v1, v2}, Ldef/chy;->H(Ljava/util/Collection;)Ldef/cjb;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ldef/cjb;

    invoke-virtual {v0, v1, v3}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ldef/ciz;->list()Ljava/util/List;

    move-result-object v0

    .line 108
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;->INSTANCE:Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;

    .line 111
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bat$NehQ1q5flFRAOV7YCO08mdnmDfE;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bat$NehQ1q5flFRAOV7YCO08mdnmDfE;-><init>(Ldef/bat;)V

    sget-object v3, Ldef/-$$Lambda$bat$AXmU0TJFRMvnWgrAWzesJWpjIGM;->INSTANCE:Ldef/-$$Lambda$bat$AXmU0TJFRMvnWgrAWzesJWpjIGM;

    .line 112
    invoke-virtual {v0, v1, v3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 120
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->aXx()Ldef/ciz;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    const-wide/16 v3, -0x1

    .line 121
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ldef/cjb;

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czN:Ldef/chy;

    .line 122
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v3

    aput-object v3, v1, v2

    .line 121
    invoke-virtual {p1, v0, v1}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ldef/ciz;->list()Ljava/util/List;

    move-result-object p1

    .line 120
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;->INSTANCE:Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;

    .line 124
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bat$HhsNniJOQkHcVik85DgossoWzn8;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bat$HhsNniJOQkHcVik85DgossoWzn8;-><init>(Ldef/bat;)V

    sget-object v1, Ldef/-$$Lambda$bat$ob1M3cxQvcfy2GkQjxNFGpFv4pw;->INSTANCE:Ldef/-$$Lambda$bat$ob1M3cxQvcfy2GkQjxNFGpFv4pw;

    .line 125
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;Ldef/bau;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkInitDefaultNotes.., model="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->aXx()Ldef/ciz;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czH:Ldef/chy;

    iget v1, p2, Ldef/bau;->type:I

    .line 171
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ldef/cjb;

    sget-object v2, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czR:Ldef/chy;

    iget-object v3, p2, Ldef/bau;->tag:Ljava/lang/String;

    .line 172
    invoke-virtual {v2, v3}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 171
    invoke-virtual {p1, v0, v1}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Ldef/ciz;->aYX()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    if-eqz p1, :cond_0

    .line 175
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p2, Ldef/bau;->id:J

    const-string p1, "NoteDbManager"

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkInitDefaultNotes..update, model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-virtual {p0, p2, v3}, Ldef/bat;->a(Ldef/bau;Z)V

    goto :goto_0

    .line 179
    :cond_0
    invoke-virtual {p0, p2}, Ldef/bat;->a(Ldef/bau;)V

    :goto_0
    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/db/b;J)V
    .locals 5

    const-wide/16 v0, -0x1

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    return-void

    .line 370
    :cond_0
    invoke-virtual {p0, p2, p3}, Ldef/bat;->cl(J)I

    move-result v0

    int-to-long v0, v0

    .line 371
    const-class v2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v2

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    .line 372
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ldef/cjb;

    invoke-virtual {v2, v3, v4}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v2

    .line 373
    invoke-virtual {v2}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v2

    invoke-virtual {v2}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    if-nez v2, :cond_1

    const-string p1, "NoteDbManager"

    const-string p2, " updateDirChild entity is null"

    .line 375
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    long-to-int v3, v0

    .line 378
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setChildNum(I)V

    .line 379
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/note/model/db/b;->eb(Ljava/lang/Object;)V

    const-string p1, "NoteDbManager"

    .line 380
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insert parentId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", child value ="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Z
    .locals 6
    .param p2    # Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 272
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 273
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    .line 274
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v3

    new-array v4, v2, [Ldef/cjb;

    invoke-virtual {v0, v3, v4}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 275
    invoke-virtual {v0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object v0

    .line 273
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v3, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;->INSTANCE:Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;

    .line 276
    invoke-virtual {v0, v3}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v3, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;

    invoke-direct {v3, p0, p1}, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;-><init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/b;)V

    sget-object v4, Ldef/-$$Lambda$bat$qn6ha_ntcBBQYExGbFrFOQafvsI;->INSTANCE:Ldef/-$$Lambda$bat$qn6ha_ntcBBQYExGbFrFOQafvsI;

    .line 277
    invoke-virtual {v0, v3, v4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    goto :goto_0

    .line 282
    :cond_0
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;->czC:Ldef/chy;

    .line 283
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getContentId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v3

    new-array v4, v2, [Ldef/cjb;

    invoke-virtual {v0, v3, v4}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Ldef/ciz;->aZi()Ldef/civ;

    move-result-object v0

    .line 285
    invoke-virtual {v0}, Ldef/civ;->aYL()V

    .line 287
    :goto_0
    const-class v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    .line 288
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v0

    new-array v2, v2, [Ldef/cjb;

    invoke-virtual {p1, v0, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    .line 289
    invoke-virtual {p1}, Ldef/ciz;->aZi()Ldef/civ;

    move-result-object p1

    .line 290
    invoke-virtual {p1}, Ldef/civ;->aYL()V

    const-string p1, "NoteDbManager"

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " delete  entity.id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static aof()Ldef/bat;
    .locals 2

    .line 64
    sget-object v0, Ldef/bat;->czo:Ldef/bat;

    if-nez v0, :cond_1

    .line 65
    const-class v0, Ldef/bat;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Ldef/bat;->czo:Ldef/bat;

    if-nez v1, :cond_0

    .line 67
    new-instance v1, Ldef/bat;

    invoke-direct {v1}, Ldef/bat;-><init>()V

    sput-object v1, Ldef/bat;->czo:Ldef/bat;

    .line 69
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 71
    :cond_1
    :goto_0
    sget-object v0, Ldef/bat;->czo:Ldef/bat;

    return-object v0
.end method

.method private synthetic aog()V
    .locals 4

    .line 138
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czN:Ldef/chy;

    const/4 v2, 0x0

    .line 139
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/chy;->ef(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v1

    new-array v2, v2, [Ldef/cjb;

    invoke-virtual {v0, v1, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object v0

    .line 138
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;->INSTANCE:Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;

    .line 142
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bat$sqrBXmH9KA988n4ioAW_7JMlbCQ;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bat$sqrBXmH9KA988n4ioAW_7JMlbCQ;-><init>(Ldef/bat;)V

    sget-object v2, Ldef/-$$Lambda$bat$WmpnlCOFuyWotGR5N9ziPSjM2BE;->INSTANCE:Ldef/-$$Lambda$bat$WmpnlCOFuyWotGR5N9ziPSjM2BE;

    .line 143
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private b(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    if-nez p2, :cond_0

    .line 596
    new-instance p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-direct {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;-><init>()V

    .line 598
    :cond_0
    iget-object v0, p1, Ldef/bau;->content:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getContent()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Ldef/bau;->content:Ljava/lang/String;

    :goto_0
    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->setContent(Ljava/lang/String;)V

    return-object p2
.end method

.method private synthetic b(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 7
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 223
    iget-object v2, p1, Ldef/bau;->title:Ljava/lang/String;

    iget-wide v3, p1, Ldef/bau;->parentId:J

    iget-wide v5, p1, Ldef/bau;->id:J

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v6}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/bau;->title:Ljava/lang/String;

    .line 224
    iget v0, p1, Ldef/bau;->type:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 225
    invoke-direct {p0, p1, v1}, Ldef/bat;->b(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    move-result-object v0

    .line 226
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->dU(Ljava/lang/Object;)J

    .line 227
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p1, Ldef/bau;->contentId:J

    .line 229
    :cond_0
    invoke-direct {p0, p1, v1}, Ldef/bat;->a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    move-result-object v0

    .line 230
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/db/b;->dU(Ljava/lang/Object;)J

    .line 231
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p1, Ldef/bau;->id:J

    .line 232
    iget-wide v0, p1, Ldef/bau;->parentId:J

    invoke-direct {p0, p2, v0, v1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;J)V

    const-string p2, "NoteDbManager"

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "insert "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 234
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private synthetic b(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 477
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    invoke-interface {p1, v0}, Lio/reactivex/functions/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method private synthetic b(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 160
    new-instance p2, Lcom/google/gson/e;

    invoke-direct {p2}, Lcom/google/gson/e;-><init>()V

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance v1, Ldef/bat$1;

    invoke-direct {v1, p0}, Ldef/bat$1;-><init>(Ldef/bat;)V

    .line 162
    invoke-virtual {v1}, Ldef/bat$1;->fb()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 160
    invoke-virtual {p2, v0, v1}, Lcom/google/gson/e;->a(Ljava/io/Reader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    const-string v0, "NoteDbManager"

    .line 163
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkInitDefaultNotes...size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-object p2
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 277
    invoke-direct {p0, p1, p2}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Z

    return-void
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " update model = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-direct {p0, p1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;

    move-result-object p1

    .line 146
    iget v0, p1, Ldef/bau;->flag:I

    add-int/lit8 v0, v0, 0x10

    iput v0, p1, Ldef/bau;->flag:I

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, p1, v0}, Ldef/bat;->a(Ldef/bau;Z)V

    return-void
.end method

.method private static synthetic c(Landroid/content/SharedPreferences;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    const-string v1, "checkInitDefaultNotes..complete"

    .line 185
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "note_initail_version"

    const/16 v1, 0xa

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic c(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object p1

    const-wide/16 v0, -0x64

    .line 127
    invoke-virtual {p0, p1, v0, v1}, Ldef/bat;->a(Ldef/bau;J)V

    return-void
.end method

.method private synthetic d(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " delete old data, model="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-direct {p0, p1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/bat;->c(Ldef/bau;)Z

    return-void
.end method

.method private eN(Landroid/content/Context;)V
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 91
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "note_initail_version"

    .line 93
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 94
    invoke-static {p1}, Ldef/bay;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    if-lez v2, :cond_0

    .line 96
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "note_initail_version"

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 97
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "note_initail_version"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    const-string v0, "note_initail_version"

    .line 99
    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    return-void

    :cond_1
    const-string v1, "NoteDbManager"

    const-string v2, "checkInitDefaultNotes..."

    .line 103
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v1, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aou()Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    move-result-object v1

    const/4 v2, 0x6

    if-gt v0, v2, :cond_2

    .line 106
    new-instance v2, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;

    invoke-direct {v2, p0, v1}, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;-><init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V

    invoke-static {v2}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    :cond_2
    const/16 v2, 0x9

    if-gt v0, v2, :cond_3

    .line 137
    new-instance v0, Ldef/-$$Lambda$bat$xyCtRSaXSD_xDeIuCIAToiGHvtg;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bat$xyCtRSaXSD_xDeIuCIAToiGHvtg;-><init>(Ldef/bat;)V

    invoke-static {v0}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    .line 156
    :cond_3
    sget v0, Ldef/bbe$n;->preset_notes:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 157
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v2, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;

    invoke-direct {v2, p0, p1}, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;-><init>(Ldef/bat;Landroid/content/Context;)V

    .line 158
    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$PMcQipigtANKXr_LQnPxZn2-Bmc;->INSTANCE:Ldef/-$$Lambda$PMcQipigtANKXr_LQnPxZn2-Bmc;

    .line 166
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;

    invoke-direct {v0, p0, v1}, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;-><init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V

    sget-object v1, Ldef/-$$Lambda$bat$ldvn-jlaegCC49g4tKrjxqFQTXc;->INSTANCE:Ldef/-$$Lambda$bat$ldvn-jlaegCC49g4tKrjxqFQTXc;

    new-instance v2, Ldef/-$$Lambda$bat$puLBDxwAslswGPrHrtdiIYbwg0Y;

    invoke-direct {v2, v3}, Ldef/-$$Lambda$bat$puLBDxwAslswGPrHrtdiIYbwg0Y;-><init>(Landroid/content/SharedPreferences;)V

    .line 167
    invoke-virtual {p1, v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Action;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private gQ(Ljava/lang/String;)I
    .locals 2

    .line 668
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 672
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return v1
.end method

.method public static synthetic lambda$AXmU0TJFRMvnWgrAWzesJWpjIGM(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->y(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$FTreFjilOC3K5sX1rQFQlcCYaxY(Ldef/bat;Lio/reactivex/functions/Function;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->b(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$HhsNniJOQkHcVik85DgossoWzn8(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->c(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method public static synthetic lambda$MWJPNtfBWKIBtF59HQ8vTq2SatE(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bat;->b(Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method public static synthetic lambda$NehQ1q5flFRAOV7YCO08mdnmDfE(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->d(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method public static synthetic lambda$WmpnlCOFuyWotGR5N9ziPSjM2BE(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->u(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$f9Vjs-0W64t5yPXYtT6qEE8UfLE(Ldef/bat;Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bat;->a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$h-ZA_HGj0fOnJskzLr413o8PscA(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;Ldef/bau;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;Ldef/bau;)V

    return-void
.end method

.method public static synthetic lambda$jgOHnZPjYn73lw7yC09JGwWaBgk(Ldef/bat;Ldef/bau;JLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bat;->a(Ldef/bau;JLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ldvn-jlaegCC49g4tKrjxqFQTXc(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->t(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$mIzXuEmNR95dT7QcKGtjOznngAE(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ob1M3cxQvcfy2GkQjxNFGpFv4pw(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->x(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$olMf65mpbTcNI9_j8mA_nLn6s8U(Ldef/bat;Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bat;->b(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$puLBDxwAslswGPrHrtdiIYbwg0Y(Landroid/content/SharedPreferences;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->c(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public static synthetic lambda$qn6ha_ntcBBQYExGbFrFOQafvsI(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bat;->s(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$rVC-JZ2xgZxJlkTdVtT58Vq3XNA(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V

    return-void
.end method

.method public static synthetic lambda$rYftpdh_qkkfqw0Qnmxy55gIACk(Ldef/bat;Ldef/bau;ZLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/bat;->a(Ldef/bau;ZLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$rkcUyVFkIKP5TMbXi9XRehzvXE0(Ldef/bat;Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bat;->b(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$sqrBXmH9KA988n4ioAW_7JMlbCQ(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bat;->b(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method public static synthetic lambda$xyCtRSaXSD_xDeIuCIAToiGHvtg(Ldef/bat;)V
    .locals 0

    invoke-direct {p0}, Ldef/bat;->aog()V

    return-void
.end method

.method private static synthetic s(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "NoteDbManager"

    const-string v1, "delete"

    .line 279
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic t(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "NoteDbManager"

    const-string v1, "checkInitDefaultNotes.."

    .line 183
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic u(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "NoteDbManager"

    const-string v1, "checkInitDefaultNotes: "

    .line 150
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic x(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "NoteDbManager"

    const-string v1, "checkInitDefaultNotes: "

    .line 130
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic y(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "NoteDbManager"

    const-string v1, "checkInitDefaultNotes: "

    .line 117
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 488
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p2, "10000"

    .line 489
    :cond_0
    invoke-virtual {p0, p1}, Ldef/bat;->eO(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 490
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 491
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {p2, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_2
    const-string p2, "10000"

    .line 495
    invoke-virtual {p0, p1, p2}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/bau;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "NoteDbManager#insert"

    .line 221
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 222
    new-instance v0, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;-><init>(Ldef/bat;Ldef/bau;)V

    invoke-direct {p0, v0}, Ldef/bat;->a(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    const-string p1, "NoteDbManager#insert"

    .line 236
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ldef/bau;J)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 302
    new-instance v0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;-><init>(Ldef/bat;Ldef/bau;J)V

    invoke-direct {p0, v0}, Ldef/bat;->a(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    return-void
.end method

.method public a(Ldef/bau;Z)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "NoteDbManager#updateNote"

    .line 321
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 322
    new-instance v0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;

    invoke-direct {v0, p0, p1, p2}, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;-><init>(Ldef/bat;Ldef/bau;Z)V

    invoke-direct {p0, v0}, Ldef/bat;->a(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    const-string p1, "NoteDbManager#updateNote"

    .line 355
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public b(Ldef/bau;)V
    .locals 5
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "NoteDbManager"

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " insert Or update data is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ldef/bau;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-wide v0, p1, Ldef/bau;->id:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 242
    invoke-virtual {p0, p1}, Ldef/bat;->a(Ldef/bau;)V

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {p0, p1}, Ldef/bat;->d(Ldef/bau;)V

    :goto_0
    return-void
.end method

.method public c(JLjava/lang/String;)Ldef/bau;
    .locals 3
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 605
    new-instance v0, Ldef/bau;

    invoke-direct {v0}, Ldef/bau;-><init>()V

    .line 606
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 607
    iput-wide v1, v0, Ldef/bau;->createTime:J

    .line 608
    iput-wide v1, v0, Ldef/bau;->updateTime:J

    const/4 v1, 0x1

    .line 609
    iput v1, v0, Ldef/bau;->type:I

    const/4 v1, 0x0

    .line 610
    iput v1, v0, Ldef/bau;->cate:I

    .line 611
    iput v1, v0, Ldef/bau;->childNum:I

    .line 612
    iput-wide p1, v0, Ldef/bau;->parentId:J

    .line 613
    iput-object p3, v0, Ldef/bau;->title:Ljava/lang/String;

    const-wide/16 p1, -0x1

    .line 614
    iput-wide p1, v0, Ldef/bau;->contentId:J

    .line 615
    iput v1, v0, Ldef/bau;->flag:I

    return-object v0
.end method

.method public c(Ldef/bau;)Z
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 253
    new-instance v0, Ldef/-$$Lambda$bat$f9Vjs-0W64t5yPXYtT6qEE8UfLE;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$bat$f9Vjs-0W64t5yPXYtT6qEE8UfLE;-><init>(Ldef/bat;Ldef/bau;)V

    invoke-direct {p0, v0}, Ldef/bat;->a(Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public cj(J)Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ldef/bau;",
            ">;"
        }
    .end annotation

    const-string v0, "NoteDbManager#list"

    .line 199
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    .line 201
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object p1

    const/4 p2, 0x0

    new-array v1, p2, [Ldef/cjb;

    invoke-virtual {v0, p1, v1}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ldef/chy;

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czH:Ldef/chy;

    aput-object v1, v0, p2

    sget-object p2, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czG:Ldef/chy;

    const/4 v1, 0x1

    aput-object p2, v0, v1

    .line 202
    invoke-virtual {p1, v0}, Ldef/ciz;->b([Ldef/chy;)Ldef/ciz;

    move-result-object p1

    .line 203
    invoke-virtual {p1}, Ldef/ciz;->list()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 205
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 207
    :cond_0
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object p2, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;->INSTANCE:Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;

    .line 208
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;-><init>(Ldef/bat;)V

    .line 209
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 210
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const-string p2, "NoteDbManager"

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "list="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "NoteDbManager#list"

    .line 212
    invoke-static {p2}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-object p1
.end method

.method public ck(J)Ldef/bau;
    .locals 6

    .line 391
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    .line 392
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ldef/cjb;

    invoke-virtual {v0, v1, v3}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Ldef/ciz;->aYX()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    if-nez v0, :cond_0

    const-string v0, "NoteDbManager"

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "can not find note id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 398
    :cond_0
    invoke-direct {p0, v0}, Ldef/bat;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;

    move-result-object v0

    .line 399
    invoke-virtual {v0}, Ldef/bau;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 400
    iget-object v1, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v3, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v1

    sget-object v3, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;->czC:Ldef/chy;

    iget-wide v4, v0, Ldef/bau;->contentId:J

    .line 401
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object v3

    new-array v2, v2, [Ldef/cjb;

    invoke-virtual {v1, v3, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object v1

    .line 402
    invoke-virtual {v1}, Ldef/ciz;->aYX()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    if-nez v1, :cond_1

    const-string v1, "NoteDbManager"

    .line 404
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "can not find note content id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", title="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", contentId="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p1, v0, Ldef/bau;->contentId:J

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 407
    :cond_1
    invoke-direct {p0, v0, v1}, Ldef/bat;->a(Ldef/bau;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Ldef/bau;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public cl(J)I
    .locals 2

    .line 481
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    .line 482
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ldef/chy;->ee(Ljava/lang/Object;)Ldef/cjb;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ldef/cjb;

    invoke-virtual {v0, p1, p2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    .line 483
    invoke-virtual {p1}, Ldef/ciz;->count()J

    move-result-wide p1

    long-to-int p1, p1

    return p1
.end method

.method public cm(J)Ldef/bau;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 621
    new-instance v0, Ldef/bau;

    invoke-direct {v0}, Ldef/bau;-><init>()V

    .line 622
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    .line 623
    iput-wide v3, v0, Ldef/bau;->id:J

    .line 624
    iput-wide v1, v0, Ldef/bau;->createTime:J

    .line 625
    iput-wide v1, v0, Ldef/bau;->updateTime:J

    const/4 v1, 0x0

    .line 626
    iput v1, v0, Ldef/bau;->type:I

    .line 627
    iput v1, v0, Ldef/bau;->cate:I

    .line 628
    iput v1, v0, Ldef/bau;->childNum:I

    .line 629
    iput-wide p1, v0, Ldef/bau;->parentId:J

    .line 630
    iput v1, v0, Ldef/bau;->flag:I

    return-object v0
.end method

.method public cn(J)Ldef/bau;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 637
    new-instance v0, Ldef/bau;

    invoke-direct {v0}, Ldef/bau;-><init>()V

    .line 638
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    .line 639
    iput-wide v3, v0, Ldef/bau;->id:J

    const/4 v3, 0x1

    .line 640
    iput v3, v0, Ldef/bau;->cate:I

    .line 641
    iput-wide v1, v0, Ldef/bau;->createTime:J

    .line 642
    iput-wide v1, v0, Ldef/bau;->updateTime:J

    const/4 v1, 0x0

    .line 643
    iput v1, v0, Ldef/bau;->type:I

    .line 644
    iput v1, v0, Ldef/bau;->childNum:I

    .line 645
    iput-wide p1, v0, Ldef/bau;->parentId:J

    const/16 p1, 0x10

    .line 646
    iput p1, v0, Ldef/bau;->flag:I

    return-object v0
.end method

.method public d(JLjava/lang/String;)Ldef/bau;
    .locals 3
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 653
    new-instance v0, Ldef/bau;

    invoke-direct {v0}, Ldef/bau;-><init>()V

    .line 654
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 655
    iput-wide v1, v0, Ldef/bau;->createTime:J

    .line 656
    iput-wide v1, v0, Ldef/bau;->updateTime:J

    const/4 v1, 0x1

    .line 657
    iput v1, v0, Ldef/bau;->type:I

    .line 658
    iput v1, v0, Ldef/bau;->cate:I

    const/4 v1, 0x0

    .line 659
    iput v1, v0, Ldef/bau;->childNum:I

    .line 660
    iput-wide p1, v0, Ldef/bau;->parentId:J

    .line 661
    iput-object p3, v0, Ldef/bau;->title:Ljava/lang/String;

    const-wide/16 p1, -0x1

    .line 662
    iput-wide p1, v0, Ldef/bau;->contentId:J

    const/16 p1, 0x10

    .line 663
    iput p1, v0, Ldef/bau;->flag:I

    return-object v0
.end method

.method public d(Ldef/bau;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 312
    invoke-virtual {p0, p1, v0}, Ldef/bat;->a(Ldef/bau;Z)V

    return-void
.end method

.method public eO(Landroid/content/Context;)Ljava/util/List;
    .locals 8
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation

    .line 500
    iget-object v0, p0, Ldef/bat;->czq:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 501
    iget-object p1, p0, Ldef/bat;->czq:Ljava/util/List;

    return-object p1

    .line 503
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 504
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Ldef/bbe$r;->note_letters_default:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    .line 506
    :try_start_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 510
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    goto :goto_0

    .line 513
    :cond_1
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Letter"

    .line 514
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 515
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    goto :goto_0

    :cond_2
    const-string v1, "id"

    const/4 v2, 0x0

    .line 519
    invoke-interface {p1, v2, v1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "thumbUri"

    .line 520
    invoke-interface {p1, v2, v3}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "bgThumbUri"

    .line 521
    invoke-interface {p1, v2, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "bgUri"

    .line 522
    invoke-interface {p1, v2, v5}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "desc"

    .line 523
    invoke-interface {p1, v2, v6}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "type"

    .line 524
    invoke-interface {p1, v2, v7}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 525
    new-instance v7, Ldef/bav;

    invoke-direct {v7}, Ldef/bav;-><init>()V

    .line 526
    iput-object v1, v7, Ldef/bav;->id:Ljava/lang/String;

    .line 527
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, v7, Ldef/bav;->czu:Landroid/net/Uri;

    .line 528
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, v7, Ldef/bav;->czv:Landroid/net/Uri;

    .line 529
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, v7, Ldef/bav;->czw:Landroid/net/Uri;

    .line 530
    iput-object v6, v7, Ldef/bav;->desc:Ljava/lang/String;

    .line 531
    invoke-static {v2}, Ldef/bbb;->hk(Ljava/lang/String;)I

    move-result v1

    iput v1, v7, Ldef/bav;->type:I

    .line 532
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 533
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 536
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 538
    :cond_3
    iput-object v0, p0, Ldef/bat;->czq:Ljava/util/List;

    return-object v0
.end method

.method public gP(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ldef/bau;",
            ">;"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    const-class v1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/model/db/b;->aZ(Ljava/lang/Class;)Ldef/ciz;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czE:Ldef/chy;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 416
    invoke-virtual {v1, p1}, Ldef/chy;->px(Ljava/lang/String;)Ldef/cjb;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ldef/cjb;

    invoke-virtual {v0, p1, v2}, Ldef/ciz;->b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ldef/chy;

    sget-object v2, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czH:Ldef/chy;

    aput-object v2, v0, v1

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czG:Ldef/chy;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 417
    invoke-virtual {p1, v0}, Ldef/ciz;->b([Ldef/chy;)Ldef/ciz;

    move-result-object p1

    .line 418
    invoke-virtual {p1}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object p1

    invoke-virtual {p1}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object p1

    const-string v0, "NoteDbManager"

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "search list="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 421
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 423
    :cond_0
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;->INSTANCE:Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;

    .line 424
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;-><init>(Ldef/bat;)V

    .line 425
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 426
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 3

    .line 80
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/db/c;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "mimikko_note.db"

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/note/model/db/c;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 82
    new-instance v1, Lcom/mimikko/mimikkoui/note/model/db/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/model/db/c;->aYj()Ldef/cid;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mimikko/mimikkoui/note/model/db/a;-><init>(Ldef/cid;)V

    .line 83
    sget-object v0, Lorg/greenrobot/greendao/identityscope/IdentityScopeType;->None:Lorg/greenrobot/greendao/identityscope/IdentityScopeType;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/note/model/db/a;->a(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)Lcom/mimikko/mimikkoui/note/model/db/b;

    move-result-object v0

    iput-object v0, p0, Ldef/bat;->czp:Lcom/mimikko/mimikkoui/note/model/db/b;

    .line 84
    invoke-direct {p0, p1}, Ldef/bat;->eN(Landroid/content/Context;)V

    return-void
.end method
