.class public Ldef/bbi;
.super Ldef/bbm;
.source "AlbumSingleWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbm<",
        "Ldef/bbi;",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;",
        "Ljava/lang/String;",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;"
    }
.end annotation


# instance fields
.field private cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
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
    invoke-direct {p0, p1}, Ldef/bbm;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public b(Lcom/mimikko/mimikkoui/photo_process/album/e;)Ldef/bbi;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)",
            "Ldef/bbi;"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Ldef/bbi;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-object p0
.end method

.method public start()V
    .locals 4

    .line 50
    iget-object v0, p0, Ldef/bbi;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 51
    iget-object v0, p0, Ldef/bbi;->cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 52
    iget-object v0, p0, Ldef/bbi;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 53
    iget-object v0, p0, Ldef/bbi;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 54
    iget-object v0, p0, Ldef/bbi;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 55
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbi;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 56
    iget v2, p0, Ldef/bbi;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 57
    iget-object v2, p0, Ldef/bbi;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x2

    .line 59
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHOICE_MODE"

    .line 60
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_COLUMN_COUNT"

    .line 61
    iget v2, p0, Ldef/bbi;->qZ:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_ALLOW_CAMERA"

    .line 62
    iget-boolean v2, p0, Ldef/bbi;->cEi:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_LIMIT_COUNT"

    const/4 v2, 0x1

    .line 63
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILTER_VISIBILITY"

    .line 64
    iget-boolean v2, p0, Ldef/bbi;->cEl:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_QUALITY"

    .line 65
    iget v2, p0, Ldef/bbi;->cEf:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_DURATION"

    .line 66
    iget-wide v2, p0, Ldef/bbi;->cEg:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_BYTES"

    .line 67
    iget-wide v2, p0, Ldef/bbi;->cEh:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 68
    invoke-virtual {p0, v0}, Ldef/bbi;->m(Landroid/content/Intent;)V

    return-void
.end method
