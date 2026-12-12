.class public final Ldef/bbs;
.super Ldef/bbn;
.source "ImageMultipleWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbn<",
        "Ldef/bbs;",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;",
        "Ljava/lang/String;",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;>;"
    }
.end annotation


# instance fields
.field private cDX:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffL
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0, p1}, Ldef/bbn;-><init>(Ljava/lang/Object;)V

    const p1, 0x7fffffff

    .line 33
    iput p1, p0, Ldef/bbs;->cDX:I

    return-void
.end method


# virtual methods
.method public mF(I)Ldef/bbs;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffL
        .end annotation
    .end param

    .line 52
    iput p1, p0, Ldef/bbs;->cDX:I

    return-object p0
.end method

.method public start()V
    .locals 3

    .line 58
    iget-object v0, p0, Ldef/bbs;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 59
    iget-object v0, p0, Ldef/bbs;->cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 60
    iget-object v0, p0, Ldef/bbs;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 61
    iget-object v0, p0, Ldef/bbs;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 62
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbs;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 63
    iget v2, p0, Ldef/bbs;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 64
    iget-object v2, p0, Ldef/bbs;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHECKED_LIST"

    .line 65
    iget-object v2, p0, Ldef/bbs;->cEc:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x0

    .line 67
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHOICE_MODE"

    const/4 v2, 0x1

    .line 68
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_COLUMN_COUNT"

    .line 69
    iget v2, p0, Ldef/bbs;->qZ:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_ALLOW_CAMERA"

    .line 70
    iget-boolean v2, p0, Ldef/bbs;->cEi:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_LIMIT_COUNT"

    .line 71
    iget v2, p0, Ldef/bbs;->cDX:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILTER_VISIBILITY"

    .line 72
    iget-boolean v2, p0, Ldef/bbs;->cEl:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 73
    invoke-virtual {p0, v0}, Ldef/bbs;->m(Landroid/content/Intent;)V

    return-void
.end method

.method public final w(Ljava/util/ArrayList;)Ldef/bbs;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)",
            "Ldef/bbs;"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Ldef/bbs;->cEc:Ljava/lang/Object;

    return-object p0
.end method
