.class public final Ldef/bbw;
.super Ldef/bbm;
.source "VideoSingleWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbm<",
        "Ldef/bbw;",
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

    .line 36
    invoke-direct {p0, p1}, Ldef/bbm;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public f(Lcom/mimikko/mimikkoui/photo_process/album/e;)Ldef/bbw;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)",
            "Ldef/bbw;"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Ldef/bbw;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-object p0
.end method

.method public start()V
    .locals 4

    .line 49
    iget-object v0, p0, Ldef/bbw;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 50
    iget-object v0, p0, Ldef/bbw;->cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 51
    iget-object v0, p0, Ldef/bbw;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 52
    iget-object v0, p0, Ldef/bbw;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 53
    iget-object v0, p0, Ldef/bbw;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 54
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbw;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 55
    iget v2, p0, Ldef/bbw;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 56
    iget-object v2, p0, Ldef/bbw;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x1

    .line 58
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHOICE_MODE"

    const/4 v3, 0x2

    .line 59
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_COLUMN_COUNT"

    .line 60
    iget v3, p0, Ldef/bbw;->qZ:I

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_ALLOW_CAMERA"

    .line 61
    iget-boolean v3, p0, Ldef/bbw;->cEi:Z

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_LIMIT_COUNT"

    .line 62
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILTER_VISIBILITY"

    .line 63
    iget-boolean v2, p0, Ldef/bbw;->cEl:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_QUALITY"

    .line 64
    iget v2, p0, Ldef/bbw;->cEf:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_DURATION"

    .line 65
    iget-wide v2, p0, Ldef/bbw;->cEg:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_BYTES"

    .line 66
    iget-wide v2, p0, Ldef/bbw;->cEh:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 67
    invoke-virtual {p0, v0}, Ldef/bbw;->m(Landroid/content/Intent;)V

    return-void
.end method
