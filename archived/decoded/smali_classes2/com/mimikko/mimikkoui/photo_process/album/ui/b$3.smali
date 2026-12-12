.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Ldef/bcf;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;I)V
    .locals 6

    .line 360
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    .line 361
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v0

    const/4 v1, 0x0

    if-lt p2, v0, :cond_0

    .line 363
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->h(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    .line 374
    sget p1, Ldef/bbg$m;->album_check_album_limit_camera:I

    goto :goto_0

    .line 369
    :pswitch_0
    sget p1, Ldef/bbg$m;->album_check_video_limit_camera:I

    goto :goto_0

    .line 365
    :pswitch_1
    sget p1, Ldef/bbg$m;->album_check_image_limit_camera:I

    .line 378
    :goto_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 379
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 380
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v5}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-virtual {v0, p1, v2, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 378
    invoke-static {p2, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 381
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_4

    .line 383
    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->h(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p2

    packed-switch p2, :pswitch_data_1

    .line 421
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;

    move-result-object p2

    if-nez p2, :cond_3

    .line 422
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    new-instance v0, Landroid/support/v7/widget/PopupMenu;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/support/v7/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Landroid/support/v7/widget/PopupMenu;)Landroid/support/v7/widget/PopupMenu;

    .line 423
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p1

    sget p2, Ldef/bbg$l;->album_menu_item_camera:I

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 424
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->n(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;)V

    goto/16 :goto_3

    .line 402
    :pswitch_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p1

    if-nez p1, :cond_1

    .line 403
    invoke-static {}, Ldef/bcv;->arb()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 405
    :cond_1
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 406
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Ldef/bcv;->U(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 408
    :goto_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/b;->e(Landroid/support/v4/app/Fragment;)Ldef/bby;

    move-result-object p2

    .line 409
    invoke-interface {p2}, Ldef/bby;->aqg()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bbu;

    .line 410
    invoke-virtual {p2, p1}, Ldef/bbu;->hq(Ljava/lang/String;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 411
    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->l(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p2

    invoke-virtual {p1, p2}, Ldef/bbu;->mG(I)Ldef/bbu;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 412
    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->k(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/bbu;->cw(J)Ldef/bbu;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 413
    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->j(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/bbu;->cx(J)Ldef/bbu;

    move-result-object p1

    const/16 p2, 0x67

    .line 414
    invoke-virtual {p1, p2}, Ldef/bbu;->mz(I)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 415
    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->i(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bbu;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    .line 416
    invoke-virtual {p1}, Ldef/bbu;->start()V

    goto :goto_4

    .line 386
    :pswitch_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p1

    if-nez p1, :cond_2

    .line 387
    invoke-static {}, Ldef/bcv;->ara()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 389
    :cond_2
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Ldef/bcv;->T(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 392
    :goto_2
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/b;->e(Landroid/support/v4/app/Fragment;)Ldef/bby;

    move-result-object p2

    .line 393
    invoke-interface {p2}, Ldef/bby;->aqh()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bbr;

    .line 394
    invoke-virtual {p2, p1}, Ldef/bbr;->hq(Ljava/lang/String;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    const/16 p2, 0x66

    .line 395
    invoke-virtual {p1, p2}, Ldef/bbr;->mz(I)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 396
    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->i(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bbr;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    .line 397
    invoke-virtual {p1}, Ldef/bbr;->start()V

    goto :goto_4

    .line 426
    :cond_3
    :goto_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$3;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->m(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/PopupMenu;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/PopupMenu;->show()V

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
