.class public Ldef/bbr;
.super Ldef/bbk;
.source "ImageCameraWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbk<",
        "Ldef/bbr;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1}, Ldef/bbk;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public start()V
    .locals 3

    .line 35
    iget-object v0, p0, Ldef/bbr;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 36
    iget-object v0, p0, Ldef/bbr;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 37
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbr;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 38
    iget v2, p0, Ldef/bbr;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x0

    .line 40
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILE_PATH"

    .line 41
    iget-object v2, p0, Ldef/bbr;->cEe:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 42
    invoke-virtual {p0, v0}, Ldef/bbr;->m(Landroid/content/Intent;)V

    return-void
.end method
