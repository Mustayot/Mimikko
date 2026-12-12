.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Ldef/bce;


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

    .line 536
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/widget/CompoundButton;IZ)V
    .locals 7

    .line 539
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 540
    invoke-virtual {p2, p3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    if-eqz p3, :cond_2

    .line 543
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v0

    if-lt p3, v0, :cond_0

    .line 545
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->h(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p3

    packed-switch p3, :pswitch_data_0

    .line 556
    sget p3, Ldef/bbg$m;->album_check_album_limit:I

    goto :goto_0

    .line 551
    :pswitch_0
    sget p3, Ldef/bbg$m;->album_check_video_limit:I

    goto :goto_0

    .line 547
    :pswitch_1
    sget p3, Ldef/bbg$m;->album_check_image_limit:I

    .line 560
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 561
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 562
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v5}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, p3, v2, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 560
    invoke-static {v0, p3, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    .line 563
    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    .line 565
    invoke-virtual {p1, v6}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 566
    invoke-virtual {p2, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    goto :goto_1

    .line 568
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 570
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->p(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    goto :goto_1

    .line 572
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->q(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V

    goto :goto_1

    .line 582
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 584
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$6;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
