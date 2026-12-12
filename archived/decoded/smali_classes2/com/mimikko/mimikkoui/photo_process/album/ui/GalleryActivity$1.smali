.class Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;
.super Ljava/lang/Object;
.source "GalleryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqM()V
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

    .line 139
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 142
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;->cGB:Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;I)V

    return-void
.end method
