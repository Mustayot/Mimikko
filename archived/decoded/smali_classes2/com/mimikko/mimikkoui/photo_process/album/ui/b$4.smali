.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Landroid/support/v7/widget/PopupMenu$OnMenuItemClickListener;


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

    .line 436
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 439
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 440
    sget v0, Ldef/bbg$h;->album_menu_camera_image:I

    if-ne p1, v0, :cond_0

    .line 441
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->e(Landroid/support/v4/app/Fragment;)Ldef/bby;

    move-result-object p1

    .line 442
    invoke-interface {p1}, Ldef/bby;->aqh()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    const/16 v0, 0x66

    .line 443
    invoke-virtual {p1, v0}, Ldef/bbr;->mz(I)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 444
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->i(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bbr;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    .line 445
    invoke-virtual {p1}, Ldef/bbr;->start()V

    goto :goto_0

    .line 446
    :cond_0
    sget v0, Ldef/bbg$h;->album_menu_camera_video:I

    if-ne p1, v0, :cond_1

    .line 447
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->e(Landroid/support/v4/app/Fragment;)Ldef/bby;

    move-result-object p1

    .line 448
    invoke-interface {p1}, Ldef/bby;->aqg()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    const/16 v0, 0x67

    .line 449
    invoke-virtual {p1, v0}, Ldef/bbu;->mz(I)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$4;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 450
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->i(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bbu;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    .line 451
    invoke-virtual {p1}, Ldef/bbu;->start()V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
