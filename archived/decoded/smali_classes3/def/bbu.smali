.class public Ldef/bbu;
.super Ldef/bbk;
.source "VideoCameraWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bbk<",
        "Ldef/bbu;",
        ">;"
    }
.end annotation


# instance fields
.field private cEf:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0x1L
    .end annotation
.end field

.field private cEg:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field private cEh:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0, p1}, Ldef/bbk;-><init>(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 31
    iput p1, p0, Ldef/bbu;->cEf:I

    const-wide v0, 0x7fffffffffffffffL

    .line 33
    iput-wide v0, p0, Ldef/bbu;->cEg:J

    .line 35
    iput-wide v0, p0, Ldef/bbu;->cEh:J

    return-void
.end method


# virtual methods
.method public cw(J)Ldef/bbu;
    .locals 0
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffffffffffL
        .end annotation
    .end param

    .line 54
    iput-wide p1, p0, Ldef/bbu;->cEg:J

    return-object p0
.end method

.method public cx(J)Ldef/bbu;
    .locals 0
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffffffffffL
        .end annotation
    .end param

    .line 62
    iput-wide p1, p0, Ldef/bbu;->cEh:J

    return-object p0
.end method

.method public mG(I)Ldef/bbu;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x1L
        .end annotation
    .end param

    .line 46
    iput p1, p0, Ldef/bbu;->cEf:I

    return-object p0
.end method

.method public start()V
    .locals 4

    .line 67
    iget-object v0, p0, Ldef/bbu;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 68
    iget-object v0, p0, Ldef/bbu;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 69
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ldef/bbu;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "KEY_INPUT_REQUEST_CODE"

    .line 70
    iget v2, p0, Ldef/bbu;->mRequestCode:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FUNCTION"

    const/4 v2, 0x1

    .line 72
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_FILE_PATH"

    .line 73
    iget-object v2, p0, Ldef/bbu;->cEe:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_QUALITY"

    .line 74
    iget v2, p0, Ldef/bbu;->cEf:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_DURATION"

    .line 75
    iget-wide v2, p0, Ldef/bbu;->cEg:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "KEY_INPUT_CAMERA_BYTES"

    .line 76
    iget-wide v2, p0, Ldef/bbu;->cEh:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 77
    invoke-virtual {p0, v0}, Ldef/bbu;->m(Landroid/content/Intent;)V

    return-void
.end method
