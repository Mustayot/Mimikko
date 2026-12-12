.class Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;
.super Ljava/lang/Object;
.source "GalleryAlbumActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqM()V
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

    .line 142
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 145
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;->cGC:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;I)V

    return-void
.end method
