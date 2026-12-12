.class public Lcom/mimikko/mimikkoui/photo_process/durban/a;
.super Ljava/lang/Object;
.source "Durban.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/a$a;,
        Lcom/mimikko/mimikkoui/photo_process/durban/a$b;
    }
.end annotation


# static fields
.field static final cHA:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_COMPRESS_FORMAT"

.field static final cHB:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_COMPRESS_QUALITY"

.field static final cHC:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_DIRECTORY"

.field static final cHD:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_PATH_ARRAY"

.field static final cHE:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_CONTROLLER"

.field static final cHF:Ljava/lang/String; = "AlbumCrop.KEY_OUTPUT_IMAGE_LIST"

.field public static final cHG:I = 0x0

.field public static final cHH:I = 0x1

.field public static final cHI:I = 0x2

.field public static final cHJ:I = 0x3

.field public static final cHK:I = 0x0

.field public static final cHL:I = 0x1

.field private static cHM:Lcom/mimikko/mimikkoui/photo_process/durban/b; = null

.field private static final cHs:Ljava/lang/String; = "AlbumCrop"

.field static final cHt:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_STATUS_COLOR"

.field static final cHu:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_TOOLBAR_COLOR"

.field static final cHv:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_NAVIGATION_COLOR"

.field static final cHw:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_TITLE"

.field static final cHx:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_GESTURE"

.field static final cHy:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_ASPECT_RATIO"

.field static final cHz:Ljava/lang/String; = "AlbumCrop.KEY_INPUT_MAX_WIDTH_HEIGHT"


# instance fields
.field private cHN:Landroid/content/Intent;

.field private o:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/Object;)V
    .locals 2

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->o:Ljava/lang/Object;

    .line 143
    new-instance v0, Landroid/content/Intent;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->aM(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    const-class v1, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    return-void
.end method

.method public static Y(Landroid/app/Activity;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 1

    .line 130
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Lcom/mimikko/mimikkoui/photo_process/durban/b;)V
    .locals 0

    .line 107
    sput-object p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHM:Lcom/mimikko/mimikkoui/photo_process/durban/b;

    return-void
.end method

.method protected static aM(Ljava/lang/Object;)Landroid/content/Context;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 309
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/Context;

    return-object p0

    .line 310
    :cond_0
    instance-of v0, p0, Landroid/support/v4/app/Fragment;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/support/v4/app/Fragment;

    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 311
    :cond_1
    instance-of v0, p0, Landroid/app/Fragment;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    .line 312
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not supported."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static arq()Lcom/mimikko/mimikkoui/photo_process/durban/b;
    .locals 2

    .line 116
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHM:Lcom/mimikko/mimikkoui/photo_process/durban/b;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 117
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/b;->fr(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/durban/b$a;

    move-result-object v0

    .line 118
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;->b(Ljava/util/Locale;)Lcom/mimikko/mimikkoui/photo_process/durban/b$a;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;->arC()Lcom/mimikko/mimikkoui/photo_process/durban/b;

    move-result-object v0

    .line 117
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->a(Lcom/mimikko/mimikkoui/photo_process/durban/b;)V

    .line 122
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHM:Lcom/mimikko/mimikkoui/photo_process/durban/b;

    return-object v0
.end method

.method public static k(Landroid/app/Fragment;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 1

    .line 138
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static k(Landroid/support/v4/app/Fragment;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 1

    .line 134
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static n(Landroid/content/Intent;)Ljava/util/ArrayList;
    .locals 1
    .param p0    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "AlbumCrop.KEY_OUTPUT_IMAGE_LIST"

    .line 303
    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public C(Ljava/util/ArrayList;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/mimikko/mimikkoui/photo_process/durban/a;"
        }
    .end annotation

    .line 266
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_PATH_ARRAY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    return-object p0
.end method

.method public E(FF)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 4

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_ASPECT_RATIO"

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 p1, 0x1

    aput p2, v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[F)Landroid/content/Intent;

    return-object p0
.end method

.method public a(Lcom/mimikko/mimikkoui/photo_process/durban/Controller;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_CONTROLLER"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    return-object p0
.end method

.method public arr()Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 1

    const/4 v0, 0x0

    .line 207
    invoke-virtual {p0, v0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->E(FF)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object v0

    return-object v0
.end method

.method public bI(II)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 4
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x64L
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x64L
        .end annotation
    .end param

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_MAX_WIDTH_HEIGHT"

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 p1, 0x1

    aput p2, v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    return-object p0
.end method

.method public hD(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public hE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_DIRECTORY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public varargs i([Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 256
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 257
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 258
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_PATH_ARRAY"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    return-object p0
.end method

.method public mV(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_STATUS_COLOR"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public mW(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_TOOLBAR_COLOR"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public mX(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_NAVIGATION_COLOR"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public mY(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_GESTURE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public mZ(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_COMPRESS_FORMAT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public na(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "AlbumCrop.KEY_INPUT_COMPRESS_QUALITY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public nb(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v1, "requestCode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p0
.end method

.method public start()V
    .locals 7

    .line 291
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->o:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "startActivityForResult"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Intent;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->isAccessible()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 293
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->o:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/a;->cHN:Landroid/content/Intent;

    const-string v4, "requestCode"

    invoke-virtual {v3, v4, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 295
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
