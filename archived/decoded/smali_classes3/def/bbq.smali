.class public Ldef/bbq;
.super Ldef/bbo;
.source "GalleryWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbo<",
        "Ldef/bbq;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Ldef/bbo;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public start()V
    .locals 3

    .line 35
    iget-object v0, p0, Ldef/bbq;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 36
    iget-object v0, p0, Ldef/bbq;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 37
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbq;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 38
    iget v2, p0, Ldef/bbq;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 39
    iget-object v2, p0, Ldef/bbq;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHECKED_LIST"

    .line 40
    iget-object v2, p0, Ldef/bbq;->cEc:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CURRENT_POSITION"

    .line 41
    iget v2, p0, Ldef/bbq;->mCurrentPosition:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_GALLERY_CHECKABLE"

    .line 42
    iget-boolean v2, p0, Ldef/bbq;->cEm:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_NAVIGATION_ALPHA"

    .line 43
    iget v2, p0, Ldef/bbq;->cEn:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 44
    invoke-virtual {p0, v0}, Ldef/bbq;->m(Landroid/content/Intent;)V

    return-void
.end method
