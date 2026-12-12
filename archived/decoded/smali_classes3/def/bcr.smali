.class public Ldef/bcr;
.super Ldef/bct;
.source "AlbumFilePreviewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bct<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ldef/bct;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;I)Z
    .locals 2

    .line 39
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p3

    .line 40
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/album/c;->apU()Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object p3

    sget v0, Ldef/bcw;->cGQ:I

    sget v1, Ldef/bcw;->cGR:I

    .line 41
    invoke-interface {p3, p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/d;->a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;II)V

    const/4 p1, 0x1

    return p1
.end method

.method protected bridge synthetic a(Landroid/widget/ImageView;Ljava/lang/Object;I)Z
    .locals 0

    .line 31
    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bcr;->a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;I)Z

    move-result p1

    return p1
.end method
