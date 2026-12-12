.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Ldef/bcj$a;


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

    .line 267
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public A(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;)V"
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Ljava/util/List;)Ljava/util/List;

    .line 271
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V

    .line 273
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 274
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    const-class v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    const/16 v1, 0x65

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V

    .line 278
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$1;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V

    return-void
.end method
