.class public final Ldef/bbv;
.super Ldef/bbm;
.source "VideoMultipleWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbm<",
        "Ldef/bbv;",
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

    .line 40
    invoke-direct {p0, p1}, Ldef/bbm;-><init>(Ljava/lang/Object;)V

    const p1, 0x7fffffff

    .line 34
    iput p1, p0, Ldef/bbv;->cDX:I

    return-void
.end method


# virtual methods
.method public e(Lcom/mimikko/mimikkoui/photo_process/album/e;)Ldef/bbv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)",
            "Ldef/bbv;"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Ldef/bbv;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-object p0
.end method

.method public mH(I)Ldef/bbv;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffL
        .end annotation
    .end param

    .line 55
    iput p1, p0, Ldef/bbv;->cDX:I

    return-object p0
.end method

.method public start()V
    .locals 4

    .line 69
    iget-object v0, p0, Ldef/bbv;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 70
    iget-object v0, p0, Ldef/bbv;->cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 71
    iget-object v0, p0, Ldef/bbv;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 72
    iget-object v0, p0, Ldef/bbv;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 73
    iget-object v0, p0, Ldef/bbv;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 74
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbv;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 75
    iget v2, p0, Ldef/bbv;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_WIDGET"

    .line 76
    iget-object v2, p0, Ldef/bbv;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHECKED_LIST"

    .line 77
    iget-object v2, p0, Ldef/bbv;->cEc:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x1

    .line 79
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CHOICE_MODE"

    .line 80
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_COLUMN_COUNT"

    .line 81
    iget v2, p0, Ldef/bbv;->qZ:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_ALLOW_CAMERA"

    .line 82
    iget-boolean v2, p0, Ldef/bbv;->cEi:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_LIMIT_COUNT"

    .line 83
    iget v2, p0, Ldef/bbv;->cDX:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILTER_VISIBILITY"

    .line 84
    iget-boolean v2, p0, Ldef/bbv;->cEl:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_QUALITY"

    .line 85
    iget v2, p0, Ldef/bbv;->cEf:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_DURATION"

    .line 86
    iget-wide v2, p0, Ldef/bbv;->cEg:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_BYTES"

    .line 87
    iget-wide v2, p0, Ldef/bbv;->cEh:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 88
    invoke-virtual {p0, v0}, Ldef/bbv;->m(Landroid/content/Intent;)V

    return-void
.end method

.method public final x(Ljava/util/ArrayList;)Ldef/bbv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)",
            "Ldef/bbv;"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Ldef/bbv;->cEc:Ljava/lang/Object;

    return-object p0
.end method
