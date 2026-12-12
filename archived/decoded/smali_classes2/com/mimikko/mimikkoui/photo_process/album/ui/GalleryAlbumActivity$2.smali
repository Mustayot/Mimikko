.class Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;
.super Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;
.source "GalleryAlbumActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-direct {p0}, Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;I)I

    .line 173
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->f(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/support/v7/widget/Toolbar;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 177
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getDuration()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/bcv;->cy(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 181
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method
