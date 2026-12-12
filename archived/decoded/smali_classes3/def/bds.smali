.class public Ldef/bds;
.super Landroid/os/AsyncTask;
.source "BitmapLoadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bds$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ldef/bds$a;",
        ">;"
    }
.end annotation


# instance fields
.field private final cJb:Ldef/bdq;

.field private final cJh:I

.field private final cJi:I

.field private final cJj:Ldef/bdm;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILdef/bdm;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 60
    new-instance v0, Ldef/bdq;

    invoke-direct {v0, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bds;->cJb:Ldef/bdq;

    .line 61
    iput p2, p0, Ldef/bds;->cJh:I

    .line 62
    iput p3, p0, Ldef/bds;->cJi:I

    .line 63
    iput-object p4, p0, Ldef/bds;->cJj:Ldef/bdm;

    return-void
.end method


# virtual methods
.method protected a(Ldef/bds$a;)V
    .locals 2
    .param p1    # Ldef/bds$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 73
    iget-object v0, p0, Ldef/bds;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bds;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->dismiss()V

    .line 74
    :cond_0
    iget-object v0, p1, Ldef/bds$a;->fC:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 75
    iget-object p1, p0, Ldef/bds;->cJj:Ldef/bdm;

    invoke-interface {p1}, Ldef/bdm;->arD()V

    goto :goto_0

    .line 77
    :cond_1
    iget-object v0, p0, Ldef/bds;->cJj:Ldef/bdm;

    iget-object v1, p1, Ldef/bds$a;->fC:Landroid/graphics/Bitmap;

    iget-object p1, p1, Ldef/bds$a;->cJk:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    invoke-interface {v0, v1, p1}, Ldef/bdm;->a(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V

    :goto_0
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 36
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/bds;->j([Ljava/lang/String;)Ldef/bds$a;

    move-result-object p1

    return-object p1
.end method

.method protected varargs j([Ljava/lang/String;)Ldef/bds$a;
    .locals 6

    const/4 v0, 0x0

    .line 83
    aget-object p1, p1, v0

    .line 85
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 86
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 87
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 88
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_5

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 91
    :cond_0
    iget v3, p0, Ldef/bds;->cJh:I

    iget v4, p0, Ldef/bds;->cJi:I

    invoke-static {v1, v3, v4}, Ldef/bdt;->a(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v3

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 92
    iput-boolean v0, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    :goto_0
    if-nez v0, :cond_1

    .line 99
    :try_start_0
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v3

    const/4 v0, 0x1

    goto :goto_0

    .line 102
    :catch_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v3, v3, 0x2

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_0

    .line 106
    :cond_1
    invoke-static {p1}, Ldef/bdt;->hF(Ljava/lang/String;)I

    move-result p1

    .line 107
    invoke-static {p1}, Ldef/bdt;->np(I)I

    move-result v0

    .line 108
    invoke-static {p1}, Ldef/bdt;->nq(I)I

    move-result v1

    .line 110
    new-instance v3, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    invoke-direct {v3, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;-><init>(III)V

    .line 112
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    if-eqz v0, :cond_2

    int-to-float v0, v0

    .line 114
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->preRotate(F)Z

    :cond_2
    if-eq v1, v2, :cond_3

    int-to-float v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 116
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 117
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v0

    if-nez v0, :cond_4

    .line 118
    new-instance v0, Ldef/bds$a;

    invoke-static {v5, p1}, Ldef/bdt;->a(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v0, p1, v3}, Ldef/bds$a;-><init>(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V

    return-object v0

    .line 119
    :cond_4
    new-instance p1, Ldef/bds$a;

    invoke-direct {p1, v5, v3}, Ldef/bds$a;-><init>(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V

    return-object p1

    .line 89
    :cond_5
    :goto_1
    new-instance p1, Ldef/bds$a;

    invoke-direct {p1, v5, v5}, Ldef/bds$a;-><init>(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    check-cast p1, Ldef/bds$a;

    invoke-virtual {p0, p1}, Ldef/bds;->a(Ldef/bds$a;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/bds;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bds;->cJb:Ldef/bdq;

    invoke-virtual {v0}, Ldef/bdq;->show()V

    :cond_0
    return-void
.end method
