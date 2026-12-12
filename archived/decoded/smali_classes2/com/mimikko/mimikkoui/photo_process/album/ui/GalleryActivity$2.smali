.class Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;
.super Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;
.source "GalleryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-direct {p0}, Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;I)I

    .line 170
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->f(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Landroid/support/v7/widget/Toolbar;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method
