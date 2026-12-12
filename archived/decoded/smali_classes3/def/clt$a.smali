.class public Ldef/clt$a;
.super Ljava/lang/Object;
.source "ColorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/clt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field egF:Ljava/lang/String;

.field egG:Ljava/lang/String;

.field egH:Ljava/lang/String;

.field egI:Ljava/lang/String;

.field egJ:Ljava/lang/String;

.field egK:Ljava/lang/String;

.field egL:Ljava/lang/String;

.field egM:Ljava/lang/String;

.field egN:Ljava/lang/String;

.field egO:Ljava/lang/String;

.field egP:Ljava/lang/String;

.field egQ:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ldef/clt;)V
    .locals 1

    .line 431
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 432
    iget-object v0, p1, Ldef/clt;->egF:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egF:Ljava/lang/String;

    .line 433
    iget-object v0, p1, Ldef/clt;->egG:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egG:Ljava/lang/String;

    .line 434
    iget-object v0, p1, Ldef/clt;->egH:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egH:Ljava/lang/String;

    .line 435
    iget-object v0, p1, Ldef/clt;->egI:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egI:Ljava/lang/String;

    .line 436
    iget-object v0, p1, Ldef/clt;->egJ:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egJ:Ljava/lang/String;

    .line 437
    iget-object v0, p1, Ldef/clt;->egK:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egK:Ljava/lang/String;

    .line 438
    iget-object v0, p1, Ldef/clt;->egL:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egL:Ljava/lang/String;

    .line 439
    iget-object v0, p1, Ldef/clt;->egM:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egM:Ljava/lang/String;

    .line 440
    iget-object v0, p1, Ldef/clt;->egN:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egN:Ljava/lang/String;

    .line 441
    iget-object v0, p1, Ldef/clt;->egO:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egO:Ljava/lang/String;

    .line 442
    iget-object v0, p1, Ldef/clt;->egP:Ljava/lang/String;

    iput-object v0, p0, Ldef/clt$a;->egP:Ljava/lang/String;

    .line 443
    iget-object p1, p1, Ldef/clt;->egQ:Ljava/lang/String;

    iput-object p1, p0, Ldef/clt$a;->egQ:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aa(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 455
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egF:Ljava/lang/String;

    return-object p0
.end method

.method public ab(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 467
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egG:Ljava/lang/String;

    return-object p0
.end method

.method public ac(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 479
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egH:Ljava/lang/String;

    return-object p0
.end method

.method public ad(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 491
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egI:Ljava/lang/String;

    return-object p0
.end method

.method public ae(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 503
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egK:Ljava/lang/String;

    return-object p0
.end method

.method public af(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 515
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egJ:Ljava/lang/String;

    return-object p0
.end method

.method public ag(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 527
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egL:Ljava/lang/String;

    return-object p0
.end method

.method public ah(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 539
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egM:Ljava/lang/String;

    return-object p0
.end method

.method public ai(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 551
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egN:Ljava/lang/String;

    return-object p0
.end method

.method public aj(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 563
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egO:Ljava/lang/String;

    return-object p0
.end method

.method public ak(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 575
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egP:Ljava/lang/String;

    return-object p0
.end method

.method public al(Landroid/content/Context;I)Ldef/clt$a;
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 587
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/clt$a;->egQ:Ljava/lang/String;

    return-object p0
.end method

.method public bbH()Ldef/clt;
    .locals 14

    .line 592
    iget-object v0, p0, Ldef/clt$a;->egQ:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 595
    new-instance v0, Ldef/clt;

    iget-object v2, p0, Ldef/clt$a;->egF:Ljava/lang/String;

    iget-object v3, p0, Ldef/clt$a;->egG:Ljava/lang/String;

    iget-object v4, p0, Ldef/clt$a;->egH:Ljava/lang/String;

    iget-object v5, p0, Ldef/clt$a;->egI:Ljava/lang/String;

    iget-object v6, p0, Ldef/clt$a;->egJ:Ljava/lang/String;

    iget-object v7, p0, Ldef/clt$a;->egK:Ljava/lang/String;

    iget-object v8, p0, Ldef/clt$a;->egL:Ljava/lang/String;

    iget-object v9, p0, Ldef/clt$a;->egM:Ljava/lang/String;

    iget-object v10, p0, Ldef/clt$a;->egN:Ljava/lang/String;

    iget-object v11, p0, Ldef/clt$a;->egO:Ljava/lang/String;

    iget-object v12, p0, Ldef/clt$a;->egP:Ljava/lang/String;

    iget-object v13, p0, Ldef/clt$a;->egQ:Ljava/lang/String;

    move-object v1, v0

    invoke-direct/range {v1 .. v13}, Ldef/clt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 593
    :cond_0
    new-instance v0, Ldef/cmd;

    const-string v1, "Default color can not empty!"

    invoke-direct {v0, v1}, Ldef/cmd;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public pX(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorWindowFocused"

    .line 447
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 448
    iput-object p1, p0, Ldef/clt$a;->egF:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public pY(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorSelected"

    .line 460
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 461
    iput-object p1, p0, Ldef/clt$a;->egG:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public pZ(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorFocused"

    .line 472
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 473
    iput-object p1, p0, Ldef/clt$a;->egH:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qa(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorEnabled"

    .line 484
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 485
    iput-object p1, p0, Ldef/clt$a;->egI:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qb(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorChecked"

    .line 496
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 497
    iput-object p1, p0, Ldef/clt$a;->egK:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qc(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorPressed"

    .line 508
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 509
    iput-object p1, p0, Ldef/clt$a;->egJ:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qd(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorActivated"

    .line 520
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 521
    iput-object p1, p0, Ldef/clt$a;->egL:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qe(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorAccelerated"

    .line 532
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 533
    iput-object p1, p0, Ldef/clt$a;->egM:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qf(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorHovered"

    .line 544
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 545
    iput-object p1, p0, Ldef/clt$a;->egN:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qg(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorDragCanAccept"

    .line 556
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 557
    iput-object p1, p0, Ldef/clt$a;->egO:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qh(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorDragHovered"

    .line 568
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 569
    iput-object p1, p0, Ldef/clt$a;->egP:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public qi(Ljava/lang/String;)Ldef/clt$a;
    .locals 1

    const-string v0, "colorDefault"

    .line 580
    invoke-static {v0, p1}, Ldef/clt;->aY(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 581
    iput-object p1, p0, Ldef/clt$a;->egQ:Ljava/lang/String;

    :cond_0
    return-object p0
.end method
