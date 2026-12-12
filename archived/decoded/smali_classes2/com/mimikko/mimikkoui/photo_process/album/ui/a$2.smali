.class Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;
.super Landroid/support/design/widget/BottomSheetBehavior$BottomSheetCallback;
.source "AlbumFolderDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->aqP()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-direct {p0}, Landroid/support/design/widget/BottomSheetBehavior$BottomSheetCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onSlide(Landroid/view/View;F)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public onStateChanged(Landroid/view/View;I)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x5

    if-ne p2, p1, :cond_0

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->dismiss()V

    .line 120
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$2;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Landroid/support/design/widget/BottomSheetBehavior;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/support/design/widget/BottomSheetBehavior;->setState(I)V

    :cond_0
    return-void
.end method
