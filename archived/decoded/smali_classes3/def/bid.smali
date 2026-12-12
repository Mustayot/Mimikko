.class public Ldef/bid;
.super Ljava/lang/Object;
.source "ImageLoaderHelper.java"

# interfaces
.implements Ldef/bie;


# static fields
.field private static TIME_OUT:I = 0xfa0

.field private static cWF:Ldef/bid;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private cWG:Lcom/bumptech/glide/request/g;

.field private cWH:Lcom/bumptech/glide/request/g;

.field private cWI:Lcom/bumptech/glide/request/g;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/bid;->TAG:Ljava/lang/String;

    .line 37
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 38
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_loading:I

    .line 41
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_nothing:I

    .line 42
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    iput-object v0, p0, Ldef/bid;->cWG:Lcom/bumptech/glide/request/g;

    .line 44
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_ARGB_8888:Lcom/bumptech/glide/load/DecodeFormat;

    .line 45
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_nothing:I

    .line 49
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    iput-object v0, p0, Ldef/bid;->cWH:Lcom/bumptech/glide/request/g;

    .line 51
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/h;->azJ:Lcom/bumptech/glide/load/engine/h;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    const/4 v1, 0x1

    .line 52
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    iput-object v0, p0, Ldef/bid;->cWI:Lcom/bumptech/glide/request/g;

    return-void
.end method

.method public static auF()Ldef/bid;
    .locals 2

    .line 56
    sget-object v0, Ldef/bid;->cWF:Ldef/bid;

    if-nez v0, :cond_1

    .line 57
    const-class v0, Ldef/bid;

    monitor-enter v0

    .line 58
    :try_start_0
    sget-object v1, Ldef/bid;->cWF:Ldef/bid;

    if-nez v1, :cond_0

    .line 59
    new-instance v1, Ldef/bid;

    invoke-direct {v1}, Ldef/bid;-><init>()V

    sput-object v1, Ldef/bid;->cWF:Ldef/bid;

    .line 61
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 63
    :cond_1
    :goto_0
    sget-object v0, Ldef/bid;->cWF:Ldef/bid;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 68
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    iget-object p2, p0, Ldef/bid;->cWG:Lcom/bumptech/glide/request/g;

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V
    .locals 2

    .line 115
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 116
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 118
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_loading:I

    .line 119
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_nothing:I

    .line 120
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/v;

    invoke-direct {v1, p4}, Lcom/bumptech/glide/load/resource/bitmap/v;-><init>(I)V

    .line 121
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p4

    .line 122
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 2

    .line 85
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 86
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_loading:I

    .line 89
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget v1, Ldef/bic$h;->blank_nothing:I

    .line 90
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 91
    invoke-virtual {v0, p4, p5}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p4

    .line 92
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public ae(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 138
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 139
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AB()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 143
    :try_start_0
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/l;->wf()Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/k;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/k;->vV()Lcom/bumptech/glide/request/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/bumptech/glide/request/b;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 147
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 145
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public af(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 166
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 170
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    .line 171
    invoke-virtual {p1}, Lcom/bumptech/glide/l;->wd()Lcom/bumptech/glide/k;

    move-result-object p1

    .line 172
    invoke-virtual {p1, p2}, Lcom/bumptech/glide/k;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    iget-object p2, p0, Ldef/bid;->cWI:Lcom/bumptech/glide/request/g;

    .line 173
    invoke-virtual {p1, p2}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    .line 174
    invoke-virtual {p1}, Lcom/bumptech/glide/k;->vV()Lcom/bumptech/glide/request/b;

    move-result-object p1

    .line 175
    invoke-interface {p1}, Lcom/bumptech/glide/request/b;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 177
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    move-object p1, v1

    :goto_0
    return-object p1
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    .line 73
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 74
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 2

    .line 98
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 99
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 101
    invoke-virtual {v0, p4, p5}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p4

    .line 102
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 79
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    iget-object p2, p0, Ldef/bid;->cWH:Lcom/bumptech/glide/request/g;

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V
    .locals 2

    .line 127
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_RGB_565:Lcom/bumptech/glide/load/DecodeFormat;

    .line 128
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AB()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 131
    invoke-virtual {v0, p4}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object p4

    .line 132
    invoke-virtual {p4, p5}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object p4

    .line 133
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public d(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 4

    .line 107
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget v1, Ldef/bid;->TIME_OUT:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/bumptech/glide/load/j;

    new-instance v2, Ldef/bif;

    invoke-direct {v2}, Ldef/bif;-><init>()V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 108
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->a([Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 109
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bumptech/glide/k;->a(Landroid/widget/ImageView;)Ldef/qy;

    return-void
.end method

.method public gw(Landroid/content/Context;)V
    .locals 0

    .line 155
    invoke-static {p1}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/d;->vL()V

    return-void
.end method

.method public gx(Landroid/content/Context;)V
    .locals 0

    .line 160
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/l;->wb()V

    return-void
.end method

.method public gy(Landroid/content/Context;)V
    .locals 0

    .line 185
    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bumptech/glide/l;->vY()V

    return-void
.end method
