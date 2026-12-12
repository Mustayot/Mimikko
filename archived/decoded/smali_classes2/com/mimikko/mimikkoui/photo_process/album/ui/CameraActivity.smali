.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;
.super Landroid/app/Activity;
.source "CameraActivity.java"


# static fields
.field private static final cFD:I = 0x1

.field private static final cFE:I = 0x2

.field public static cFs:Lcom/mimikko/mimikkoui/photo_process/album/a; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static cFt:Lcom/mimikko/mimikkoui/photo_process/album/a; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final cGn:Ljava/lang/String; = "INSTANCE_CAMERA_FUNCTION"

.field private static final cGo:Ljava/lang/String; = "INSTANCE_CAMERA_FILE_PATH"

.field private static final cGp:Ljava/lang/String; = "INSTANCE_CAMERA_REQUEST_CODE"

.field private static final cGq:Ljava/lang/String; = "INSTANCE_CAMERA_QUALITY"

.field private static final cGr:Ljava/lang/String; = "INSTANCE_CAMERA_DURATION"

.field private static final cGs:Ljava/lang/String; = "INSTANCE_CAMERA_BYTES"

.field private static final cGt:I = 0x1

.field private static final cGu:I = 0x2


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

.field private cFb:I

.field private cGv:Ljava/lang/String;

.field private mRequestCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 66
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEf:I

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    return-void
.end method

.method private aqO()V
    .locals 3

    .line 209
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    packed-switch v0, :pswitch_data_0

    .line 219
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    return-void

    .line 215
    :pswitch_0
    sget v0, Ldef/bbg$n;->album_permission_camera_video_failed_hint:I

    goto :goto_0

    .line 211
    :pswitch_1
    sget v0, Ldef/bbg$n;->album_permission_camera_image_failed_hint:I

    .line 223
    :goto_0
    new-instance v1, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 224
    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    sget v2, Ldef/bbg$n;->album_title_permission_failed:I

    .line 225
    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    .line 226
    invoke-virtual {v1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_dialog_sure:I

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity$1;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;)V

    .line 227
    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private aqT()V
    .locals 3

    .line 256
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 257
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mRequestCode:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    .line 258
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ALBUM_KEY_CAMERA_RESULT_DATA"

    .line 259
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 260
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->setResult(ILandroid/content/Intent;)V

    .line 261
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->finish()V

    return-void
.end method

.method private aqU()V
    .locals 3

    .line 265
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 266
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mRequestCode:I

    const-string v2, "User canceled."

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->setResult(I)V

    .line 268
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->finish()V

    return-void
.end method

.method private mP(I)V
    .locals 4

    .line 136
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    .line 138
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    if-nez v0, :cond_0

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.CAMERA"

    .line 139
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.CAMERA"

    const-string v3, "android.permission.RECORD_AUDIO"

    .line 145
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 152
    :goto_0
    invoke-static {p0, v0}, Ldef/bcx;->c(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 153
    array-length v1, v0

    if-nez v1, :cond_1

    .line 154
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mQ(I)V

    goto :goto_1

    .line 156
    :cond_1
    invoke-static {p0, v0, p1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_1

    .line 162
    :cond_2
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mQ(I)V

    :goto_1
    return-void
.end method

.method private mQ(I)V
    .locals 8

    packed-switch p1, :pswitch_data_0

    .line 181
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    goto :goto_0

    :pswitch_0
    const/4 v1, 0x2

    .line 176
    new-instance v2, Ljava/io/File;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEf:I

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEg:J

    iget-wide v6, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEh:J

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Ldef/bcv;->a(Landroid/app/Activity;ILjava/io/File;IJJ)V

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x1

    .line 172
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1, v0}, Ldef/bcv;->a(Landroid/app/Activity;ILjava/io/File;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 249
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    goto :goto_0

    :pswitch_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 242
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqT()V

    goto :goto_0

    .line 244
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 75
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 76
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->W(Landroid/app/Activity;)V

    .line 78
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/c;->getLocale()Ljava/util/Locale;

    move-result-object v0

    .line 79
    invoke-static {p0, v0}, Ldef/bcv;->a(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;

    const/4 v0, 0x1

    const-wide v1, 0x7fffffffffffffffL

    if-eqz p1, :cond_0

    const-string v3, "INSTANCE_CAMERA_FUNCTION"

    .line 81
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "INSTANCE_CAMERA_REQUEST_CODE"

    .line 82
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "INSTANCE_CAMERA_FILE_PATH"

    .line 83
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "INSTANCE_CAMERA_FUNCTION"

    .line 85
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    const-string v3, "INSTANCE_CAMERA_REQUEST_CODE"

    .line 86
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mRequestCode:I

    const-string v3, "INSTANCE_CAMERA_FILE_PATH"

    .line 87
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    const-string v3, "INSTANCE_CAMERA_QUALITY"

    .line 88
    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEf:I

    const-string v0, "INSTANCE_CAMERA_DURATION"

    .line 89
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEg:J

    const-string v0, "INSTANCE_CAMERA_BYTES"

    .line 90
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEh:J

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "KEY_INPUT_FUNCTION"

    const/4 v4, 0x0

    .line 94
    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    const-string v3, "KEY_INPUT_REQUEST_CODE"

    .line 95
    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mRequestCode:I

    const-string v3, "KEY_INPUT_FILE_PATH"

    .line 96
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    const-string v3, "KEY_INPUT_CAMERA_QUALITY"

    .line 97
    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEf:I

    const-string v3, "KEY_INPUT_CAMERA_DURATION"

    .line 98
    invoke-virtual {p1, v3, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEg:J

    const-string v3, "KEY_INPUT_CAMERA_BYTES"

    .line 99
    invoke-virtual {p1, v3, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEh:J

    .line 101
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    packed-switch p1, :pswitch_data_0

    .line 113
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    goto :goto_0

    .line 108
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Ldef/bcv;->arb()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    :cond_1
    const/4 p1, 0x2

    .line 109
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mP(I)V

    goto :goto_0

    .line 103
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Ldef/bcv;->ara()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    .line 104
    :cond_2
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mP(I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 273
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 274
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 275
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 189
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    packed-switch p1, :pswitch_data_0

    .line 198
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqU()V

    goto :goto_0

    .line 193
    :pswitch_0
    invoke-static {p3}, Ldef/bcx;->r([I)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mQ(I)V

    goto :goto_0

    .line 194
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->aqO()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "INSTANCE_CAMERA_FUNCTION"

    .line 121
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cFb:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "INSTANCE_CAMERA_REQUEST_CODE"

    .line 122
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->mRequestCode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "INSTANCE_CAMERA_FILE_PATH"

    .line 123
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cGv:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "INSTANCE_CAMERA_QUALITY"

    .line 124
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEf:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "INSTANCE_CAMERA_DURATION"

    .line 125
    iget-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEg:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v0, "INSTANCE_CAMERA_BYTES"

    .line 126
    iget-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/CameraActivity;->cEh:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 127
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
