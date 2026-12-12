.class Ldef/bcs$1;
.super Ljava/lang/Object;
.source "AlbumFolderAdapter.java"

# interfaces
.implements Ldef/bcf;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bcs;->m(Landroid/view/ViewGroup;I)Ldef/bcs$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cGM:I

.field final synthetic cGN:Ldef/bcs;


# direct methods
.method constructor <init>(Ldef/bcs;)V
    .locals 0

    .line 65
    iput-object p1, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 67
    iput p1, p0, Ldef/bcs$1;->cGM:I

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;I)V
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-static {v0}, Ldef/bcs;->a(Ldef/bcs;)Ldef/bcf;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-static {v0}, Ldef/bcs;->a(Ldef/bcs;)Ldef/bcf;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    .line 74
    :cond_0
    iget-object p1, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-static {p1}, Ldef/bcs;->b(Ldef/bcs;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    .line 75
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->isChecked()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 76
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 77
    iget-object p1, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-static {p1}, Ldef/bcs;->b(Ldef/bcs;)Ljava/util/List;

    move-result-object p1

    iget v0, p0, Ldef/bcs$1;->cGM:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 78
    iget-object p1, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    iget v0, p0, Ldef/bcs$1;->cGM:I

    invoke-virtual {p1, v0}, Ldef/bcs;->notifyItemChanged(I)V

    .line 79
    iget-object p1, p0, Ldef/bcs$1;->cGN:Ldef/bcs;

    invoke-virtual {p1, p2}, Ldef/bcs;->notifyItemChanged(I)V

    .line 80
    iput p2, p0, Ldef/bcs$1;->cGM:I

    :cond_1
    return-void
.end method
