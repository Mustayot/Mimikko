.class Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;
.super Ljava/lang/Object;
.source "AlbumFolderDialog.java"

# interfaces
.implements Ldef/bcf;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;Ljava/util/List;Ldef/bcf;)V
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

    .line 70
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;I)V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->aqQ()V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I

    move-result v0

    if-eq v0, p2, :cond_0

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcs;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bcs;->notifyItemChanged(I)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;I)I

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->setChecked(Z)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcs;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bcs;->notifyItemChanged(I)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcf;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a$1;->cFA:Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Ldef/bcf;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
