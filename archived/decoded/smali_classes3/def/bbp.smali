.class public Ldef/bbp;
.super Ldef/bbo;
.source "GalleryAlbumWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbo<",
        "Ldef/bbp;",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        "Ljava/lang/String;",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Ldef/bbo;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public start()V
    .locals 3

    .line 36
    iget-object v0, p0, Ldef/bbp;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 37
    iget-object v0, p0, Ldef/bbp;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 38
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbp;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 39
    iget v2, p0, Ldef/bbp;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 40
    iget-object v2, p0, Ldef/bbp;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHECKED_LIST"

    .line 41
    iget-object v2, p0, Ldef/bbp;->cEc:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CURRENT_POSITION"

    .line 42
    iget v2, p0, Ldef/bbp;->mCurrentPosition:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_GALLERY_CHECKABLE"

    .line 43
    iget-boolean v2, p0, Ldef/bbp;->cEm:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_NAVIGATION_ALPHA"

    .line 44
    iget v2, p0, Ldef/bbp;->cEn:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 45
    invoke-virtual {p0, v0}, Ldef/bbp;->m(Landroid/content/Intent;)V

    return-void
.end method
