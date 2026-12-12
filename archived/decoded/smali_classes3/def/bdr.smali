.class public Ldef/bdr;
.super Landroid/os/AsyncTask;
.source "BitmapCropTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bdr$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ldef/bdr$a;",
        ">;"
    }
.end annotation


# instance fields
.field private LK:F

.field private final cHV:Landroid/graphics/Bitmap$CompressFormat;

.field private final cHW:I

.field private final cHX:Ljava/lang/String;

.field private final cIR:I

.field private final cIS:I

.field private final cIY:Landroid/graphics/RectF;

.field private final cIZ:Landroid/graphics/RectF;

.field private cJa:F

.field private cJb:Ldef/bdq;

.field private cJc:Landroid/graphics/Bitmap;

.field private final cJd:Ljava/lang/String;

.field private final cJe:Ldef/bdl;

.field private cJf:I

.field private cJg:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/c;Lcom/mimikko/mimikkoui/photo_process/durban/model/a;Ldef/bdl;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/mimikko/mimikkoui/photo_process/durban/model/c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/mimikko/mimikkoui/photo_process/durban/model/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Ldef/bdl;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 78
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 79
    new-instance v0, Ldef/bdq;

    invoke-direct {v0, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bdr;->cJb:Ldef/bdq;

    .line 81
    iput-object p2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 82
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->arS()Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    .line 83
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->arT()Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    .line 85
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->getCurrentScale()F

    move-result p1

    iput p1, p0, Ldef/bdr;->LK:F

    .line 86
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/durban/model/c;->getCurrentAngle()F

    move-result p1

    iput p1, p0, Ldef/bdr;->cJa:F

    .line 87
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->arK()I

    move-result p1

    iput p1, p0, Ldef/bdr;->cIR:I

    .line 88
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->arL()I

    move-result p1

    iput p1, p0, Ldef/bdr;->cIS:I

    .line 90
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->arM()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object p1

    iput-object p1, p0, Ldef/bdr;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    .line 91
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->arN()I

    move-result p1

    iput p1, p0, Ldef/bdr;->cHW:I

    .line 93
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->getImagePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bdr;->cJd:Ljava/lang/String;

    .line 94
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->arO()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bdr;->cHX:Ljava/lang/String;

    .line 95
    iput-object p5, p0, Ldef/bdr;->cJe:Ldef/bdl;

    return-void
.end method

.method private arU()Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Ldef/bdr;->cHX:Ljava/lang/String;

    invoke-static {v0}, Ldef/bdy;->hG(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Ldef/bdr;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    invoke-static {v0}, Ldef/bdy;->c(Landroid/graphics/Bitmap$CompressFormat;)Ljava/lang/String;

    move-result-object v0

    .line 133
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ldef/bdr;->cHX:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 136
    iget v1, p0, Ldef/bdr;->cIR:I

    if-lez v1, :cond_2

    iget v1, p0, Ldef/bdr;->cIS:I

    if-lez v1, :cond_2

    .line 137
    iget-object v1, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Ldef/bdr;->LK:F

    div-float/2addr v1, v2

    .line 138
    iget-object v2, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v3, p0, Ldef/bdr;->LK:F

    div-float/2addr v2, v3

    .line 140
    iget v3, p0, Ldef/bdr;->cIR:I

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-gtz v3, :cond_0

    iget v3, p0, Ldef/bdr;->cIS:I

    int-to-float v3, v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2

    .line 142
    :cond_0
    iget v3, p0, Ldef/bdr;->cIR:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    .line 143
    iget v1, p0, Ldef/bdr;->cIS:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    .line 144
    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 146
    iget-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    iget-object v3, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 148
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 149
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x0

    .line 146
    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 152
    iget-object v3, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    if-eq v3, v2, :cond_1

    .line 153
    iget-object v3, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 154
    :cond_1
    iput-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 155
    iget v2, p0, Ldef/bdr;->LK:F

    div-float/2addr v2, v1

    iput v2, p0, Ldef/bdr;->LK:F

    .line 160
    :cond_2
    iget v1, p0, Ldef/bdr;->cJa:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_4

    .line 161
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 162
    iget v1, p0, Ldef/bdr;->cJa:F

    iget-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v3, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    invoke-virtual {v7, v1, v2, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 164
    iget-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 168
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 169
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    .line 164
    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 172
    iget-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    if-eq v2, v1, :cond_3

    .line 173
    iget-object v2, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 174
    :cond_3
    iput-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    .line 177
    :cond_4
    iget-object v1, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Ldef/bdr;->LK:F

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 178
    iget-object v2, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Ldef/bdr;->LK:F

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 179
    iget-object v3, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget v4, p0, Ldef/bdr;->LK:F

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Ldef/bdr;->cJf:I

    .line 180
    iget-object v3, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget v4, p0, Ldef/bdr;->LK:F

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Ldef/bdr;->cJg:I

    .line 182
    iget v3, p0, Ldef/bdr;->cJf:I

    iget v4, p0, Ldef/bdr;->cJg:I

    invoke-direct {p0, v3, v4}, Ldef/bdr;->bJ(II)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 185
    iget-object v3, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    iget v4, p0, Ldef/bdr;->cJf:I

    iget v5, p0, Ldef/bdr;->cJg:I

    invoke-static {v3, v1, v2, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x0

    .line 194
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 195
    :try_start_1
    iget-object v2, p0, Ldef/bdr;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    iget v4, p0, Ldef/bdr;->cHW:I

    invoke-virtual {v1, v2, v4, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 199
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 200
    invoke-static {v3}, Ldef/bdy;->c(Ljava/io/Closeable;)V

    .line 203
    iget-object v1, p0, Ldef/bdr;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap$CompressFormat;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 204
    new-instance v1, Landroid/media/ExifInterface;

    iget-object v2, p0, Ldef/bdr;->cJd:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 205
    iget v2, p0, Ldef/bdr;->cJf:I

    iget v3, p0, Ldef/bdr;->cJg:I

    invoke-static {v1, v2, v3, v0}, Ldef/bdz;->a(Landroid/media/ExifInterface;IILjava/lang/String;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_1

    :catch_0
    move-object v2, v3

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_1

    .line 197
    :catch_1
    :goto_0
    :try_start_2
    new-instance v0, Ldef/bdp;

    const-string v3, ""

    invoke-direct {v0, v3}, Ldef/bdp;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 199
    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 200
    invoke-static {v2}, Ldef/bdy;->c(Ljava/io/Closeable;)V

    .line 201
    throw v0

    .line 208
    :cond_5
    iget-object v1, p0, Ldef/bdr;->cJd:Ljava/lang/String;

    invoke-static {v1, v0}, Ldef/bdy;->Z(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :cond_6
    :goto_2
    iget-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_7

    iget-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Ldef/bdr;->cJc:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_7
    return-object v0
.end method

.method private bJ(II)Z
    .locals 2

    .line 225
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x1

    add-int/2addr p1, p2

    .line 226
    iget v0, p0, Ldef/bdr;->cIR:I

    if-lez v0, :cond_0

    iget v0, p0, Ldef/bdr;->cIS:I

    if-gtz v0, :cond_2

    :cond_0
    iget-object v0, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    .line 227
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float p1, p1

    cmpl-float v0, v0, p1

    if-gtz v0, :cond_2

    iget-object v0, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    .line 228
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, p1

    if-gtz v0, :cond_2

    iget-object v0, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v1

    .line 229
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, p1

    if-gtz v0, :cond_2

    iget-object v0, p0, Ldef/bdr;->cIY:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Ldef/bdr;->cIZ:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v1

    .line 230
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :cond_2
    :goto_0
    return p2
.end method


# virtual methods
.method protected a(Ldef/bdr$a;)V
    .locals 3

    .line 105
    iget-object v0, p0, Ldef/bdr;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bdr;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->dismiss()V

    .line 107
    :cond_0
    iget-object v0, p0, Ldef/bdr;->cJe:Ldef/bdl;

    if-eqz v0, :cond_2

    .line 108
    iget-object v0, p1, Ldef/bdr$a;->byY:Ljava/lang/Exception;

    if-nez v0, :cond_1

    .line 109
    iget-object v0, p0, Ldef/bdr;->cJe:Ldef/bdl;

    iget-object p1, p1, Ldef/bdr$a;->path:Ljava/lang/String;

    iget v1, p0, Ldef/bdr;->cJf:I

    iget v2, p0, Ldef/bdr;->cJg:I

    invoke-interface {v0, p1, v1, v2}, Ldef/bdl;->i(Ljava/lang/String;II)V

    goto :goto_0

    .line 114
    :cond_1
    iget-object v0, p0, Ldef/bdr;->cJe:Ldef/bdl;

    iget-object p1, p1, Ldef/bdr$a;->byY:Ljava/lang/Exception;

    invoke-interface {v0, p1}, Ldef/bdl;->z(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ldef/bdr;->f([Ljava/lang/Void;)Ldef/bdr$a;

    move-result-object p1

    return-object p1
.end method

.method protected varargs f([Ljava/lang/Void;)Ldef/bdr$a;
    .locals 2

    const/4 p1, 0x0

    .line 122
    :try_start_0
    invoke-direct {p0}, Ldef/bdr;->arU()Ljava/lang/String;

    move-result-object v0

    .line 123
    new-instance v1, Ldef/bdr$a;

    invoke-direct {v1, v0, p1}, Ldef/bdr$a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 125
    new-instance v1, Ldef/bdr$a;

    invoke-direct {v1, p1, v0}, Ldef/bdr$a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    return-object v1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 43
    check-cast p1, Ldef/bdr$a;

    invoke-virtual {p0, p1}, Ldef/bdr;->a(Ldef/bdr$a;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 100
    iget-object v0, p0, Ldef/bdr;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bdr;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->show()V

    :cond_0
    return-void
.end method
