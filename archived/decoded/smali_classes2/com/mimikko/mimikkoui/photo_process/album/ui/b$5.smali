.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Ldef/bcn$a;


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

    .line 471
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 4

    .line 475
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 476
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    return-void

    .line 484
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    .line 485
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 486
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 487
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V

    .line 490
    :cond_3
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 491
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_1

    .line 493
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->o(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 494
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    goto :goto_1

    .line 496
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$5;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    sget v1, Ldef/bbg$n;->album_take_file_unavailable:I

    .line 497
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 498
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method
