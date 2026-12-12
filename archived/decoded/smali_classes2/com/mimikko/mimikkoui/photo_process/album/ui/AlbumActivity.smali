.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;
.super Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;
.source "AlbumActivity.java"

# interfaces
.implements Ldef/bcd;


# static fields
.field public static cDY:Lcom/mimikko/mimikkoui/photo_process/album/e; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static cEj:Lcom/mimikko/mimikkoui/photo_process/album/e; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static cFf:Lcom/mimikko/mimikkoui/photo_process/album/e; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final cFp:I = 0x1

.field private static final cFq:I = 0x2

.field private static final cFr:I = 0x3

.field public static cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;>;"
        }
    .end annotation
.end field

.field public static cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cFu:Landroid/os/Bundle;

.field private cFv:Z

.field private mRequestCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFv:Z

    return-void
.end method

.method private synthetic B(Ljava/util/ArrayList;)V
    .locals 2

    .line 219
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 220
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mRequestCode:I

    invoke-interface {v0, v1, p1}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    .line 222
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ALBUM_KEY_CHOOSE_RESULT_DATA_LIST"

    .line 223
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 224
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->setResult(ILandroid/content/Intent;)V

    .line 225
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->finish()V

    return-void
.end method

.method private aqM()V
    .locals 3

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "KEY_INPUT_WIDGET"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    .line 108
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getNavigationBarColor()I

    move-result v1

    .line 110
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStyle()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 111
    invoke-static {p0, v2}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->e(Landroid/app/Activity;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFv:Z

    .line 116
    :cond_0
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->e(Landroid/app/Activity;I)V

    return-void
.end method

.method private aqO()V
    .locals 3

    .line 188
    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 189
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_title_permission_failed:I

    .line 190
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_permission_storage_failed_hint:I

    .line 191
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_dialog_sure:I

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$AlbumActivity$a2NRgi8L1eXpSlGYPGoEJIRJoVo;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$AlbumActivity$a2NRgi8L1eXpSlGYPGoEJIRJoVo;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;)V

    .line 192
    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method

.method private synthetic j(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 192
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqD()V

    return-void
.end method

.method public static synthetic lambda$UIvoshwDu7BSr5jycZl523soW_Q(Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->B(Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic lambda$a2NRgi8L1eXpSlGYPGoEJIRJoVo(Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->j(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private mP(I)V
    .locals 2

    .line 132
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 133
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-static {p0, v0}, Ldef/bcx;->c(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 139
    array-length v1, v0

    if-nez v1, :cond_0

    .line 140
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mQ(I)V

    goto :goto_0

    .line 142
    :cond_0
    invoke-static {p0, v0, p1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 148
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mQ(I)V

    :goto_0
    return-void
.end method

.method private mQ(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 160
    :pswitch_0
    const-class p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFu:Landroid/os/Bundle;

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 161
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->g(Lcom/mimikko/mimikkoui/photo_process/album/e;)V

    .line 162
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->h(Lcom/mimikko/mimikkoui/photo_process/album/e;)V

    .line 163
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->i(Lcom/mimikko/mimikkoui/photo_process/album/e;)V

    .line 164
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public aqD()V
    .locals 3

    .line 232
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 233
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mRequestCode:I

    const-string v2, "User canceled."

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 234
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->setResult(I)V

    .line 235
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->finish()V

    return-void
.end method

.method public aqN()Z
    .locals 1

    .line 123
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFv:Z

    return v0
.end method

.method protected aqz()I
    .locals 1

    .line 68
    sget v0, Ldef/bbg$h;->album_root_frame_layout:I

    return v0
.end method

.method public onBackPressed()V
    .locals 1

    .line 211
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqy()Z

    move-result v0

    if-nez v0, :cond_0

    .line 212
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqD()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 74
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->W(Landroid/app/Activity;)V

    .line 76
    invoke-static {p0}, Ldef/bcw;->X(Landroid/app/Activity;)V

    .line 78
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c;->getLocale()Ljava/util/Locale;

    move-result-object p1

    .line 79
    invoke-static {p0, p1}, Ldef/bcv;->a(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;

    .line 81
    sget p1, Ldef/bbg$k;->album_activity_main:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->setContentView(I)V

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 84
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqM()V

    .line 86
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFu:Landroid/os/Bundle;

    const-string v0, "KEY_INPUT_REQUEST_CODE"

    const/4 v1, 0x0

    .line 87
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mRequestCode:I

    const-string v0, "KEY_INPUT_FUNCTION"

    const/4 v1, 0x2

    .line 89
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqD()V

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x3

    .line 94
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mP(I)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 240
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 241
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 242
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 243
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 244
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 245
    invoke-super {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->onDestroy()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 198
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p2

    const/16 v0, 0x52

    if-ne p1, v0, :cond_1

    .line 201
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqy()Z

    move-result p1

    if-nez p1, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqD()V

    :cond_0
    const/4 p2, 0x1

    :cond_1
    return p2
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

    .line 172
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 177
    :pswitch_0
    invoke-static {p3}, Ldef/bcx;->r([I)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->mQ(I)V

    goto :goto_0

    .line 178
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqO()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public y(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 218
    new-instance v0, Ldef/bco;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$AlbumActivity$UIvoshwDu7BSr5jycZl523soW_Q;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$AlbumActivity$UIvoshwDu7BSr5jycZl523soW_Q;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;)V

    invoke-direct {v0, p0, p1, v1}, Ldef/bco;-><init>(Landroid/content/Context;Ljava/util/ArrayList;Ldef/bco$a;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 226
    invoke-virtual {v0, p1}, Ldef/bco;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
