.class public Lcom/mimikko/mimikkoui/note/ui/list/b;
.super Ljava/lang/Object;
.source "NoteListPresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteListPresenter"

.field private static final cAE:I = 0x0

.field private static final cAF:I = 0x1

.field private static final cAG:I = 0x2

.field private static final cAH:I = 0x1

.field private static final cAI:I = 0x2

.field private static final cys:I = 0x3

.field private static final cyt:I = 0x4


# instance fields
.field private cAJ:I

.field private cAK:J

.field private cAL:J

.field private cAM:J

.field private cAN:Ljava/lang/String;

.field private cAO:Ldef/bau;

.field private cAP:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bau;",
            ">;"
        }
    .end annotation
.end field

.field private cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

.field private cjd:Ljava/lang/String;

.field private czX:Ldef/bat;

.field private mMode:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/ui/list/a;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/note/ui/list/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const-wide/16 v0, -0xc8

    .line 41
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v0, -0x1

    .line 42
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    .line 43
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    const/4 v1, 0x0

    .line 49
    iput v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    .line 50
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    .line 55
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    return-void
.end method

.method private J(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 530
    :cond_0
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    .line 531
    invoke-static {p1, p2}, Ldef/bay;->J(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private aoW()V
    .locals 7

    .line 366
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const-wide/16 v1, -0xc8

    if-nez v0, :cond_0

    iget-wide v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_0

    .line 367
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apf()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 369
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-virtual {v0, v3, v4}, Ldef/bat;->cj(J)Ljava/util/List;

    move-result-object v0

    .line 372
    :goto_0
    iget-wide v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const/4 v5, 0x2

    cmp-long v6, v3, v1

    if-eqz v6, :cond_3

    .line 374
    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v3, -0x64

    cmp-long v6, v1, v3

    if-eqz v6, :cond_2

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v3, -0x65

    cmp-long v6, v1, v3

    if-eqz v6, :cond_2

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v3, -0x66

    cmp-long v6, v1, v3

    if-nez v6, :cond_1

    goto :goto_1

    .line 379
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-virtual {v1, v2, v3}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object v1

    goto :goto_2

    .line 377
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v1

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-static {v1, v2, v3}, Ldef/bbb;->e(Landroid/content/Context;J)Ldef/bau;

    move-result-object v1

    .line 381
    :goto_2
    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    if-eqz v1, :cond_6

    .line 383
    iget-object v1, v1, Ldef/bau;->title:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .line 386
    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    .line 387
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne v1, v5, :cond_4

    .line 388
    sget v1, Ldef/bbe$o;->note_text_selection_mvoe_dir:I

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    goto :goto_3

    .line 389
    :cond_4
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    .line 390
    sget v1, Ldef/bbe$o;->note_app_name_search:I

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    goto :goto_3

    .line 392
    :cond_5
    sget v1, Ldef/bbe$o;->note_app_name:I

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    .line 396
    :cond_6
    :goto_3
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne v1, v5, :cond_8

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_8

    .line 397
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 398
    :cond_7
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 399
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bau;

    .line 400
    iget-wide v2, v2, Ldef/bau;->id:J

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_7

    .line 401
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    .line 406
    :cond_8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_9

    .line 407
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoc()V

    .line 409
    :cond_9
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->be(Ljava/util/List;)V

    return-void
.end method

.method private aoX()V
    .locals 1

    .line 413
    sget v0, Ldef/bbe$o;->note_app_name:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    const/4 v0, 0x0

    .line 414
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    .line 415
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    return-void
.end method

.method private aoY()V
    .locals 2

    .line 419
    sget v0, Ldef/bbe$o;->note_app_name_search:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    .line 420
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aod()V

    .line 421
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoG()V

    .line 422
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->gV(Ljava/lang/String;)V

    .line 423
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 424
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->doSearch(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private aoZ()V
    .locals 1

    .line 429
    sget v0, Ldef/bbe$o;->note_text_selection_mvoe_dir:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    const/4 v0, 0x0

    .line 430
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    .line 431
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoE()V

    .line 432
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    return-void
.end method

.method private apa()V
    .locals 6

    .line 436
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez v1, :cond_0

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v3, -0xc8

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    .line 438
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbe$h;->ic_note_actionbar_back:I

    invoke-static {v1, v2}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 436
    :goto_0
    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private apb()V
    .locals 3

    .line 442
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez v1, :cond_1

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->ej(Z)V

    return-void
.end method

.method private apc()V
    .locals 3

    .line 447
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    sget v1, Ldef/bbe$h;->ic_note_menu_file_list:I

    goto :goto_0

    :cond_0
    sget v1, Ldef/bbe$h;->ic_note_menu_search:I

    :goto_0
    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->mh(I)V

    return-void
.end method

.method private apf()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bau;",
            ">;"
        }
    .end annotation

    .line 535
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    if-nez v0, :cond_0

    .line 536
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bbb;->eY(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    :cond_0
    const/4 v0, 0x0

    .line 539
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bau;

    .line 540
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v4, v2, Ldef/bau;->id:J

    invoke-virtual {v3, v4, v5}, Ldef/bat;->cl(J)I

    move-result v3

    iput v3, v2, Ldef/bau;->childNum:I

    .line 541
    iget-wide v3, v2, Ldef/bau;->id:J

    const-wide/16 v5, -0xb

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    move-object v0, v2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 545
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bay;->eR(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 546
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 548
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    return-object v0
.end method

.method private b(Ldef/bau;J)V
    .locals 4
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "NoteListPresenter"

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " changeCategory mode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    const-wide/16 v1, -0xc8

    cmp-long v3, p2, v1

    if-nez v3, :cond_0

    goto :goto_0

    .line 458
    :cond_0
    iget p2, p1, Ldef/bau;->cate:I

    if-nez p2, :cond_1

    const/4 p1, 0x2

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    iget p1, p1, Ldef/bau;->cate:I

    if-ne p1, v0, :cond_2

    const/4 p1, 0x3

    const/4 v0, 0x3

    goto :goto_0

    :cond_2
    const/4 p1, 0x4

    const/4 v0, 0x4

    :goto_0
    const-string p1, "NoteListPresenter"

    .line 462
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " changeCategory cate = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " mCategory = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    if-ne v0, p1, :cond_3

    return-void

    .line 466
    :cond_3
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    .line 467
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apb()V

    return-void
.end method

.method private co(J)Z
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1, p2}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 112
    :cond_0
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    return p1

    .line 115
    :cond_1
    iget-wide p1, p1, Ldef/bau;->parentId:J

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->co(J)Z

    move-result p1

    return p1
.end method

.method private cp(J)J
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1, p2}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object p1

    if-nez p1, :cond_0

    const-wide/16 p1, -0x64

    return-wide p1

    .line 500
    :cond_0
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 501
    iget-wide p1, p1, Ldef/bau;->parentId:J

    return-wide p1

    .line 503
    :cond_1
    iget-wide p1, p1, Ldef/bau;->parentId:J

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->cp(J)J

    move-result-wide p1

    return-wide p1
.end method

.method private eP(Landroid/content/Context;)Z
    .locals 5

    .line 514
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 515
    invoke-static {p1}, Ldef/bay;->eQ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 518
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v3}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 519
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v3}, Lcom/mimikko/mimikkoui/note/ui/list/a;->isVip()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ldef/bav;->aoq()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    const-string v0, "10000"

    .line 520
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->J(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private setTitle(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method private setTitle(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->setTitle(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/bau;Ljava/lang/String;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 222
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 223
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    sget p2, Ldef/bbe$o;->note_dir_name_empty:I

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/a;->mj(I)V

    return-void

    .line 226
    :cond_0
    iget-object v0, p1, Ldef/bau;->title:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 227
    iput-object p2, p1, Ldef/bau;->title:Ljava/lang/String;

    .line 228
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {p2, p1}, Ldef/bat;->d(Ldef/bau;)V

    .line 229
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    :cond_1
    return-void
.end method

.method public aoM()V
    .locals 3

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->eP(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "NoteListPresenter"

    .line 356
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pendingAction: note letter changed, letterId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v0

    .line 358
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bav;)V

    .line 360
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apd()V

    const/4 v0, 0x0

    .line 361
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    return-void
.end method

.method public aoR()V
    .locals 1

    .line 136
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    return-void
.end method

.method public aoS()V
    .locals 2

    .line 140
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoH()V

    :cond_1
    return-void
.end method

.method public aoT()V
    .locals 4

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    invoke-virtual {v0, v1, v2}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object v0

    .line 247
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-virtual {v1, v0, v2, v3}, Ldef/bat;->a(Ldef/bau;J)V

    const/4 v0, 0x0

    .line 248
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    const-wide/16 v0, -0x1

    .line 249
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    return-void
.end method

.method public aoU()V
    .locals 1

    const/4 v0, 0x0

    .line 253
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    return-void
.end method

.method public aoV()V
    .locals 2

    .line 318
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->el(Z)V

    return-void
.end method

.method protected apd()V
    .locals 5

    .line 471
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v2, -0xc8

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v2, -0x65

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v2, -0x64

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v2, -0x66

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    .line 477
    :cond_0
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->co(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 479
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v1, 0x0

    const/16 v2, 0x9

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public ape()V
    .locals 5

    .line 485
    :cond_0
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->cp(J)J

    move-result-wide v0

    const-string v2, "NoteListPresenter"

    .line 486
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onVerifyFailed  parentId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v2, -0x64

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 492
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->refresh()V

    return-void
.end method

.method public b(Ldef/bau;Z)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p2, :cond_0

    .line 165
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-boolean p2, Ldef/bas;->cyj:Z

    if-eqz p2, :cond_0

    .line 166
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v0, 0x6

    invoke-interface {p2, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 169
    :cond_0
    iget-wide p1, p1, Ldef/bau;->id:J

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAM:J

    const/4 p1, 0x2

    .line 170
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    return-void
.end method

.method public b(Ldef/bav;)Z
    .locals 3
    .param p1    # Ldef/bav;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 311
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAN:Ljava/lang/String;

    .line 312
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->J(Landroid/content/Context;Ljava/lang/String;)V

    .line 313
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bav;)V

    .line 314
    iget-object p1, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public c(Ldef/bau;Z)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p2, :cond_0

    .line 174
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-boolean p2, Ldef/bas;->cyj:Z

    if-eqz p2, :cond_0

    .line 175
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v0, 0x7

    invoke-interface {p2, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 178
    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->i(Ldef/bau;)V

    return-void
.end method

.method public d(Ldef/bau;Z)V
    .locals 4
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p2, :cond_0

    .line 203
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-boolean p2, Ldef/bas;->cyj:Z

    if-eqz p2, :cond_0

    .line 204
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v0, 0x5

    invoke-interface {p2, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 208
    :cond_0
    iget-wide v0, p1, Ldef/bau;->id:J

    const-wide/16 v2, -0xb

    cmp-long p2, v0, v2

    if-nez p2, :cond_1

    .line 209
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAP:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p2

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldef/bay;->k(Landroid/content/Context;Z)V

    goto :goto_0

    .line 212
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {p2, p1}, Ldef/bat;->c(Ldef/bau;)Z

    move-result p2

    :goto_0
    if-eqz p2, :cond_2

    .line 215
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->f(Ldef/bau;)V

    goto :goto_1

    .line 217
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const-string p2, "\u5220\u9664\u5931\u8d25\u4e86..."

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/a;->gW(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public doSearch(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "NoteListPresenter"

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " doSearch name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 236
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aod()V

    return-void

    .line 239
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoe()V

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1}, Ldef/bat;->gP(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->be(Ljava/util/List;)V

    return-void
.end method

.method public gX(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 148
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const-string v0, "\u6587\u4ef6\u5939\u540d\u79f0\u4e0d\u80fd\u4e3a\u7a7a~"

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->gW(Ljava/lang/String;)V

    return-void

    .line 152
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    .line 153
    invoke-virtual {v0, v1, v2, p1}, Ldef/bat;->c(JLjava/lang/String;)Ldef/bau;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    .line 154
    invoke-virtual {v0, v1, v2, p1}, Ldef/bat;->d(JLjava/lang/String;)Ldef/bau;

    move-result-object p1

    .line 156
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1}, Ldef/bat;->a(Ldef/bau;)V

    .line 157
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    return-void
.end method

.method public j(Ldef/bau;)V
    .locals 6
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-nez p1, :cond_0

    return-void

    .line 82
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    .line 83
    iget-wide v2, p1, Ldef/bau;->id:J

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    .line 86
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v2, 0x2

    const/4 v3, 0x4

    if-eq v0, v2, :cond_6

    .line 87
    sget-boolean v0, Ldef/bas;->cyj:Z

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne v0, v1, :cond_5

    iget-wide v0, p1, Ldef/bau;->parentId:J

    .line 89
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->co(J)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 90
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    .line 91
    invoke-virtual {p1}, Ldef/bau;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v3, 0x3

    .line 90
    :cond_4
    invoke-interface {v0, p1, v3}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 94
    :cond_5
    invoke-virtual {p1}, Ldef/bau;->isFile()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 95
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->q(Ldef/bau;)V

    return-void

    .line 99
    :cond_6
    invoke-virtual {p1}, Ldef/bau;->aoh()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_7

    sget-boolean v0, Ldef/bas;->cyj:Z

    if-eqz v0, :cond_7

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0, p1, v3}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 104
    :cond_7
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->p(Ldef/bau;)V

    return-void
.end method

.method public k(Ldef/bau;)Z
    .locals 4
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 119
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoK()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const-string v0, "NoteListPresenter"

    .line 125
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " onItemLongClick model"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1}, Ldef/bau;->aom()Z

    move-result v0

    if-nez v0, :cond_2

    .line 127
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    sget v0, Ldef/bbe$o;->note_no_operational_tip:I

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->mj(I)V

    return v1

    .line 130
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->dismissDialog()V

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->g(Ldef/bau;)V

    const/4 p1, 0x1

    return p1
.end method

.method public kR()Z
    .locals 9

    .line 322
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const/4 v2, 0x0

    const-wide/16 v3, -0xc8

    const/4 v5, 0x1

    const-wide/16 v6, -0x65

    cmp-long v8, v0, v6

    if-eqz v8, :cond_0

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const-wide/16 v6, -0x64

    cmp-long v8, v0, v6

    if-eqz v8, :cond_0

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    cmp-long v6, v0, v3

    if-nez v6, :cond_1

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-eq v0, v5, :cond_4

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 334
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    if-nez v0, :cond_2

    return v2

    .line 339
    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne v0, v5, :cond_3

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    iget-wide v6, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    cmp-long v2, v0, v6

    if-nez v2, :cond_3

    const-wide/16 v0, -0x1

    .line 340
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    .line 341
    iput-wide v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    const/4 v0, 0x0

    .line 342
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    .line 343
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cjd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->doSearch(Ljava/lang/String;)V

    return v5

    .line 347
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    iget-wide v0, v0, Ldef/bau;->parentId:J

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    .line 348
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->b(Ldef/bau;J)V

    .line 349
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apa()V

    .line 350
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    return v5

    .line 326
    :cond_4
    :goto_0
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne v0, v5, :cond_5

    .line 327
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    goto :goto_1

    .line 329
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const-string v1, "\u5f53\u524d\u6587\u4ef6\u5939\u5df2\u662f\u6700\u9876\u7ea7"

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->gW(Ljava/lang/String;)V

    :goto_1
    return v5
.end method

.method public l(Ldef/bau;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->h(Ldef/bau;)V

    return-void
.end method

.method public m(Ldef/bau;)V
    .locals 2
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 182
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v1, 0x2

    invoke-interface {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eV(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->Xq()Z

    move-result v0

    if-nez v0, :cond_1

    .line 192
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const-string v0, "\u9601\u4e0b,\u8bf7\u5148\u767b\u5f55..."

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->gW(Ljava/lang/String;)V

    return-void

    .line 196
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->a(Ldef/bau;I)V

    return-void

    .line 199
    :cond_2
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->n(Ldef/bau;)V

    return-void
.end method

.method public ml(I)V
    .locals 4

    const-string v0, "NoteListPresenter"

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeToModeRefresh mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    iput p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    .line 274
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoD()V

    .line 275
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->ei(Z)V

    .line 276
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->ek(Z)V

    .line 277
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoV()V

    .line 278
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apb()V

    .line 279
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apc()V

    .line 280
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apa()V

    const-wide/16 v0, -0x1

    .line 281
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAL:J

    .line 282
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-nez p1, :cond_1

    .line 284
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoX()V

    goto :goto_0

    .line 285
    :cond_1
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne p1, v2, :cond_2

    .line 287
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoY()V

    goto :goto_0

    .line 288
    :cond_2
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    if-ne p1, v3, :cond_3

    .line 290
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoZ()V

    :cond_3
    :goto_0
    return-void
.end method

.method public n(Ldef/bau;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_1

    .line 257
    invoke-virtual {p1}, Ldef/bau;->aol()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 260
    iput-boolean v0, p1, Ldef/bau;->locked:Z

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1}, Ldef/bat;->d(Ldef/bau;)V

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    sget v0, Ldef/bbe$o;->note_lock_success:I

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->mi(I)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public o(Ldef/bau;)V
    .locals 1
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 266
    iput-boolean v0, p1, Ldef/bau;->locked:Z

    .line 267
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    invoke-virtual {v0, p1}, Ldef/bat;->d(Ldef/bau;)V

    .line 268
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    sget v0, Ldef/bbe$o;->note_unlock_success:I

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->mi(I)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 4

    .line 59
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->czX:Ldef/bat;

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/a;->eh(Z)V

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-interface {p1, v1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->ei(Z)V

    .line 62
    sget p1, Ldef/bbe$o;->note_app_name:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->setTitle(I)V

    return-void
.end method

.method public onDetach()V
    .locals 0

    return-void
.end method

.method public p(Ldef/bau;)V
    .locals 5
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 295
    invoke-virtual {p1}, Ldef/bau;->aoh()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 298
    :cond_0
    iget-wide v0, p1, Ldef/bau;->id:J

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->b(Ldef/bau;J)V

    .line 300
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    if-eqz v0, :cond_1

    iget-wide v0, p1, Ldef/bau;->id:J

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    iget-wide v2, v2, Ldef/bau;->id:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAO:Ldef/bau;

    iget-wide v0, p1, Ldef/bau;->parentId:J

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    goto :goto_0

    .line 304
    :cond_1
    iget-wide v0, p1, Ldef/bau;->id:J

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    .line 306
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->apa()V

    .line 307
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoW()V

    return-void
.end method

.method public q(Ldef/bau;)V
    .locals 13
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "NoteListPresenter"

    .line 552
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " model = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 553
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAK:J

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Ldef/bau;->parentId:J

    :goto_0
    if-nez p1, :cond_1

    .line 554
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {v2}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoI()I

    move-result v2

    goto :goto_1

    :cond_1
    iget v2, p1, Ldef/bau;->cate:I

    :goto_1
    if-nez p1, :cond_2

    const-wide/16 v3, -0x1

    :goto_2
    move-wide v7, v3

    goto :goto_3

    .line 555
    :cond_2
    iget-wide v3, p1, Ldef/bau;->id:J

    goto :goto_2

    :goto_3
    const/4 p1, 0x2

    if-eqz v2, :cond_4

    if-ne v2, p1, :cond_3

    goto :goto_4

    :cond_3
    const-string v3, "com.mimikkoui.mimikko.note.todo_edit"

    goto :goto_5

    :cond_4
    :goto_4
    const-string v3, "com.mimikkoui.mimikko.note.editor"

    :goto_5
    move-object v6, v3

    .line 559
    iget v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const-wide/16 v4, -0xc8

    const-wide/16 v9, -0x64

    const-wide/16 v11, -0x65

    if-ne v3, p1, :cond_8

    if-nez v2, :cond_6

    cmp-long p1, v0, v4

    if-nez p1, :cond_7

    :cond_5
    move-wide v0, v9

    goto :goto_7

    :cond_6
    :goto_6
    move-wide v0, v11

    :cond_7
    :goto_7
    move-wide v9, v0

    goto :goto_8

    .line 563
    :cond_8
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAJ:I

    const/4 v3, 0x3

    if-ne p1, v3, :cond_9

    const/4 p1, 0x1

    if-ne v2, p1, :cond_5

    cmp-long p1, v0, v4

    if-nez p1, :cond_7

    goto :goto_6

    :cond_9
    if-nez v2, :cond_a

    goto :goto_8

    :cond_a
    move-wide v9, v11

    .line 571
    :goto_8
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->cAQ:Lcom/mimikko/mimikkoui/note/ui/list/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/note/ui/list/a;->aoL()Landroid/content/Context;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/app/Activity;

    invoke-static/range {v5 .. v10}, Ldef/bay;->a(Landroid/app/Activity;Ljava/lang/String;JJ)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 74
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/b;->mMode:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ml(I)V

    return-void
.end method
