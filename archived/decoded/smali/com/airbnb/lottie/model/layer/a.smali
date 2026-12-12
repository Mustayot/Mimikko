.class public abstract Lcom/airbnb/lottie/model/layer/a;
.super Ljava/lang/Object;
.source "BaseLayer.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/bf;
.implements Ldef/o;


# static fields
.field private static final jI:I = 0x13


# instance fields
.field final es:Lcom/airbnb/lottie/h;

.field private final gu:Landroid/graphics/RectF;

.field final ho:Ldef/at;

.field private final jJ:Landroid/graphics/Paint;

.field private final jK:Landroid/graphics/Paint;

.field private final jL:Landroid/graphics/Paint;

.field private final jM:Landroid/graphics/Paint;

.field private final jN:Landroid/graphics/Paint;

.field private final jO:Landroid/graphics/RectF;

.field private final jP:Landroid/graphics/RectF;

.field private final jQ:Landroid/graphics/RectF;

.field private final jR:Ljava/lang/String;

.field final jS:Landroid/graphics/Matrix;

.field final jT:Lcom/airbnb/lottie/model/layer/Layer;

.field private jU:Ldef/al;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private jV:Lcom/airbnb/lottie/model/layer/a;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private jW:Lcom/airbnb/lottie/model/layer/a;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private jX:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/a;",
            ">;"
        }
    .end annotation
.end field

.field private final jY:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/af<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final matrix:Landroid/graphics/Matrix;

.field private final path:Landroid/graphics/Path;

.field private visible:Z


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V
    .locals 2

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    .line 66
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    .line 67
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    .line 68
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jK:Landroid/graphics/Paint;

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jL:Landroid/graphics/Paint;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jM:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jN:Landroid/graphics/Paint;

    .line 72
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    .line 73
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    .line 74
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    .line 75
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    .line 77
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jS:Landroid/graphics/Matrix;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jY:Ljava/util/List;

    .line 87
    iput-boolean v1, p0, Lcom/airbnb/lottie/model/layer/a;->visible:Z

    .line 90
    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->es:Lcom/airbnb/lottie/h;

    .line 91
    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    .line 92
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#draw"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jR:Ljava/lang/String;

    .line 93
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jN:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 94
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jK:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 95
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 96
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->dF()Lcom/airbnb/lottie/model/layer/Layer$MatteType;

    move-result-object p1

    sget-object v0, Lcom/airbnb/lottie/model/layer/Layer$MatteType;->Invert:Lcom/airbnb/lottie/model/layer/Layer$MatteType;

    if-ne p1, v0, :cond_0

    .line 97
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jM:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    goto :goto_0

    .line 99
    :cond_0
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jM:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 102
    :goto_0
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->dm()Ldef/bt;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bt;->cK()Ldef/at;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    .line 103
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {p1, p0}, Ldef/at;->a(Ldef/af$a;)V

    .line 105
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->ci()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->ci()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 106
    new-instance p1, Ldef/al;

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->ci()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ldef/al;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    .line 107
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {p1}, Ldef/al;->cj()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/af;

    .line 110
    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    goto :goto_1

    .line 112
    :cond_1
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {p1}, Ldef/al;->ck()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/af;

    .line 113
    invoke-virtual {p0, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 114
    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    goto :goto_2

    .line 117
    :cond_2
    invoke-direct {p0}, Lcom/airbnb/lottie/model/layer/a;->dv()V

    return-void
.end method

.method static a(Lcom/airbnb/lottie/model/layer/Layer;Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/f;)Lcom/airbnb/lottie/model/layer/a;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 43
    sget-object v0, Lcom/airbnb/lottie/model/layer/a$2;->kb:[I

    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/Layer;->dE()Lcom/airbnb/lottie/model/layer/Layer$LayerType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/airbnb/lottie/model/layer/Layer$LayerType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 60
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Unknown layer type "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/Layer;->dE()Lcom/airbnb/lottie/model/layer/Layer$LayerType;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/airbnb/lottie/e;->warn(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 56
    :pswitch_0
    new-instance p2, Lcom/airbnb/lottie/model/layer/g;

    invoke-direct {p2, p1, p0}, Lcom/airbnb/lottie/model/layer/g;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    return-object p2

    .line 54
    :pswitch_1
    new-instance p2, Lcom/airbnb/lottie/model/layer/d;

    invoke-direct {p2, p1, p0}, Lcom/airbnb/lottie/model/layer/d;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    return-object p2

    .line 52
    :pswitch_2
    new-instance p2, Lcom/airbnb/lottie/model/layer/c;

    invoke-direct {p2, p1, p0}, Lcom/airbnb/lottie/model/layer/c;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    return-object p2

    .line 50
    :pswitch_3
    new-instance p2, Lcom/airbnb/lottie/model/layer/f;

    invoke-direct {p2, p1, p0}, Lcom/airbnb/lottie/model/layer/f;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    return-object p2

    .line 47
    :pswitch_4
    new-instance v0, Lcom/airbnb/lottie/model/layer/b;

    .line 48
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/Layer;->dB()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/airbnb/lottie/f;->p(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, p1, p0, v1, p2}, Lcom/airbnb/lottie/model/layer/b;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;Ljava/util/List;Lcom/airbnb/lottie/f;)V

    return-object v0

    .line 45
    :pswitch_5
    new-instance p2, Lcom/airbnb/lottie/model/layer/e;

    invoke-direct {p2, p1, p0}, Lcom/airbnb/lottie/model/layer/e;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;)V
    .locals 1

    .line 336
    sget-object v0, Lcom/airbnb/lottie/model/content/Mask$MaskMode;->MaskModeAdd:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    invoke-direct {p0, p1, p2, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/airbnb/lottie/model/content/Mask$MaskMode;)V

    .line 338
    sget-object v0, Lcom/airbnb/lottie/model/content/Mask$MaskMode;->MaskModeIntersect:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    invoke-direct {p0, p1, p2, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/airbnb/lottie/model/content/Mask$MaskMode;)V

    .line 339
    sget-object v0, Lcom/airbnb/lottie/model/content/Mask$MaskMode;->MaskModeSubtract:Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    invoke-direct {p0, p1, p2, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/airbnb/lottie/model/content/Mask$MaskMode;)V

    return-void
.end method

.method private a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/airbnb/lottie/model/content/Mask$MaskMode;)V
    .locals 6

    .line 345
    sget-object v0, Lcom/airbnb/lottie/model/layer/a$2;->kc:[I

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/Mask$MaskMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 354
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jK:Landroid/graphics/Paint;

    goto :goto_0

    .line 347
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jL:Landroid/graphics/Paint;

    .line 358
    :goto_0
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v2}, Ldef/al;->ci()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    .line 362
    iget-object v5, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v5}, Ldef/al;->ci()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/airbnb/lottie/model/content/Mask;

    invoke-virtual {v5}, Lcom/airbnb/lottie/model/content/Mask;->da()Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    move-result-object v5

    if-ne v5, p3, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_3

    return-void

    :cond_3
    const-string v1, "Layer#drawMask"

    .line 371
    invoke-static {v1}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    const-string v1, "Layer#saveLayer"

    .line 372
    invoke-static {v1}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 373
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1, v0, v3}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Z)V

    const-string v0, "Layer#saveLayer"

    .line 374
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 375
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/Canvas;)V

    :goto_3
    if-ge v3, v2, :cond_5

    .line 378
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v0}, Ldef/al;->ci()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/airbnb/lottie/model/content/Mask;

    .line 379
    invoke-virtual {v0}, Lcom/airbnb/lottie/model/content/Mask;->da()Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    move-result-object v0

    if-eq v0, p3, :cond_4

    goto :goto_4

    .line 382
    :cond_4
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v0}, Ldef/al;->cj()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/af;

    .line 383
    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Path;

    .line 384
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v0}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 385
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 386
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    .line 387
    invoke-virtual {v0}, Ldef/al;->ck()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/af;

    .line 388
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getAlpha()I

    move-result v1

    .line 389
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    const v5, 0x40233333    # 2.55f

    mul-float v0, v0, v5

    float-to-int v0, v0

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 390
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 391
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    const-string p2, "Layer#restoreLayer"

    .line 393
    invoke-static {p2}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 394
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const-string p1, "Layer#restoreLayer"

    .line 395
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    const-string p1, "Layer#drawMask"

    .line 396
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method private a(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Z)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 163
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_1

    if-eqz p4, :cond_0

    const/16 p4, 0x1f

    goto :goto_0

    :cond_0
    const/16 p4, 0x13

    .line 166
    :goto_0
    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    goto :goto_1

    .line 168
    :cond_1
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/airbnb/lottie/model/layer/a;Z)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->setVisible(Z)V

    return-void
.end method

.method private b(Landroid/graphics/Canvas;)V
    .locals 8

    const-string v0, "Layer#clearLayer"

    .line 259
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v4, v0, v1

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    add-float v5, v0, v1

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    add-float v6, v0, v1

    iget-object v7, p0, Lcom/airbnb/lottie/model/layer/a;->jN:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const-string p1, "Layer#clearLayer"

    .line 262
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method private b(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 9

    .line 266
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 267
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->dw()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v0}, Ldef/al;->ci()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 273
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v3}, Ldef/al;->ci()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/airbnb/lottie/model/content/Mask;

    .line 274
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v4}, Ldef/al;->cj()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/af;

    .line 275
    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Path;

    .line 276
    iget-object v5, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    invoke-virtual {v5, v4}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 277
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    invoke-virtual {v4, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 279
    sget-object v4, Lcom/airbnb/lottie/model/layer/a$2;->kc:[I

    invoke-virtual {v3}, Lcom/airbnb/lottie/model/content/Mask;->da()Lcom/airbnb/lottie/model/content/Mask$MaskMode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/airbnb/lottie/model/content/Mask$MaskMode;->ordinal()I

    move-result v3

    aget v3, v4, v3

    packed-switch v3, :pswitch_data_0

    .line 289
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->path:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    if-nez v2, :cond_1

    .line 294
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_1

    :pswitch_0
    return-void

    :pswitch_1
    return-void

    .line 296
    :cond_1
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    .line 297
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v5, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    .line 298
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v6, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget-object v7, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    .line 299
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget-object v7, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    iget-object v8, p0, Lcom/airbnb/lottie/model/layer/a;->jQ:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    .line 300
    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 296
    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 306
    :cond_2
    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    .line 307
    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    .line 308
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    .line 309
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jO:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    .line 310
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 306
    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private c(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 4

    .line 315
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->du()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->dF()Lcom/airbnb/lottie/model/layer/Layer$MatteType;

    move-result-object v0

    sget-object v1, Lcom/airbnb/lottie/model/layer/Layer$MatteType;->Invert:Lcom/airbnb/lottie/model/layer/Layer$MatteType;

    if-ne v0, v1, :cond_1

    return-void

    .line 324
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 325
    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    .line 326
    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    .line 327
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    .line 328
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jP:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    .line 329
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 325
    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private d(F)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getComposition()Lcom/airbnb/lottie/f;

    move-result-object v0

    .line 254
    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->getPerformanceTracker()Lcom/airbnb/lottie/p;

    move-result-object v0

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v1}, Lcom/airbnb/lottie/model/layer/Layer;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/airbnb/lottie/p;->a(Ljava/lang/String;F)V

    return-void
.end method

.method private dv()V
    .locals 4

    .line 141
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->dA()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 142
    new-instance v0, Ldef/ah;

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    .line 143
    invoke-virtual {v2}, Lcom/airbnb/lottie/model/layer/Layer;->dA()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ldef/ah;-><init>(Ljava/util/List;)V

    .line 144
    invoke-virtual {v0}, Ldef/ah;->cc()V

    .line 145
    new-instance v2, Lcom/airbnb/lottie/model/layer/a$1;

    invoke-direct {v2, p0, v0}, Lcom/airbnb/lottie/model/layer/a$1;-><init>(Lcom/airbnb/lottie/model/layer/a;Ldef/ah;)V

    invoke-virtual {v0, v2}, Ldef/ah;->b(Ldef/af$a;)V

    .line 150
    invoke-virtual {v0}, Ldef/ah;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v1}, Lcom/airbnb/lottie/model/layer/a;->setVisible(Z)V

    .line 151
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    goto :goto_1

    .line 153
    :cond_1
    invoke-direct {p0, v1}, Lcom/airbnb/lottie/model/layer/a;->setVisible(Z)V

    :goto_1
    return-void
.end method

.method private dx()V
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    if-eqz v0, :cond_0

    return-void

    .line 435
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jW:Lcom/airbnb/lottie/model/layer/a;

    if-nez v0, :cond_1

    .line 436
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    return-void

    .line 440
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    .line 441
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jW:Lcom/airbnb/lottie/model/layer/a;

    :goto_0
    if-eqz v0, :cond_2

    .line 443
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 444
    iget-object v0, v0, Lcom/airbnb/lottie/model/layer/a;->jW:Lcom/airbnb/lottie/model/layer/a;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private invalidateSelf()V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method

.method private setVisible(Z)V
    .locals 1

    .line 404
    iget-boolean v0, p0, Lcom/airbnb/lottie/model/layer/a;->visible:Z

    if-eq p1, v0, :cond_0

    .line 405
    iput-boolean p1, p0, Lcom/airbnb/lottie/model/layer/a;->visible:Z

    .line 406
    invoke-direct {p0}, Lcom/airbnb/lottie/model/layer/a;->invalidateSelf()V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 5

    .line 183
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jR:Ljava/lang/String;

    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 184
    iget-boolean v0, p0, Lcom/airbnb/lottie/model/layer/a;->visible:Z

    if-nez v0, :cond_0

    .line 185
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jR:Ljava/lang/String;

    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void

    .line 188
    :cond_0
    invoke-direct {p0}, Lcom/airbnb/lottie/model/layer/a;->dx()V

    const-string v0, "Layer#parentMatrix"

    .line 189
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 191
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 192
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_1

    .line 193
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->jX:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/airbnb/lottie/model/layer/a;

    iget-object v3, v3, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {v3}, Ldef/at;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const-string v0, "Layer#parentMatrix"

    .line 195
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    int-to-float p3, p3

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p3, v0

    .line 196
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    .line 197
    invoke-virtual {v2}, Ldef/at;->cm()Ldef/af;

    move-result-object v2

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    mul-float p3, p3, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p3, v2

    mul-float p3, p3, v0

    float-to-int p3, p3

    .line 198
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->du()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->dw()Z

    move-result v0

    if-nez v0, :cond_2

    .line 199
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {v0}, Ldef/at;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    const-string p2, "Layer#drawLayer"

    .line 200
    invoke-static {p2}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 201
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    const-string p1, "Layer#drawLayer"

    .line 202
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 203
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jR:Ljava/lang/String;

    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->d(F)V

    return-void

    :cond_2
    const-string v0, "Layer#computeBounds"

    .line 207
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 209
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0, v3}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 210
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0, v3}, Lcom/airbnb/lottie/model/layer/a;->c(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 212
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {v3}, Ldef/at;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 213
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0, v3}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 215
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v2, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const-string v0, "Layer#computeBounds"

    .line 216
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    const-string v0, "Layer#saveLayer"

    .line 218
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jJ:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Z)V

    const-string v0, "Layer#saveLayer"

    .line 220
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 223
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/Canvas;)V

    const-string v0, "Layer#drawLayer"

    .line 224
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 225
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1, v0, p3}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    const-string v0, "Layer#drawLayer"

    .line 226
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 228
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->dw()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 229
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->matrix:Landroid/graphics/Matrix;

    invoke-direct {p0, p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;)V

    .line 232
    :cond_3
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->du()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Layer#drawMatte"

    .line 233
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    const-string v0, "Layer#saveLayer"

    .line 234
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->gu:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a;->jM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;Z)V

    const-string v0, "Layer#saveLayer"

    .line 236
    invoke-static {v0}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 237
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->b(Landroid/graphics/Canvas;)V

    .line 239
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    const-string p2, "Layer#restoreLayer"

    .line 240
    invoke-static {p2}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const-string p2, "Layer#restoreLayer"

    .line 242
    invoke-static {p2}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    const-string p2, "Layer#drawMatte"

    .line 243
    invoke-static {p2}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    :cond_4
    const-string p2, "Layer#restoreLayer"

    .line 246
    invoke-static {p2}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 247
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const-string p1, "Layer#restoreLayer"

    .line 248
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    .line 249
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jR:Ljava/lang/String;

    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/a;->d(F)V

    return-void
.end method

.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 0
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 177
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jS:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 178
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jS:Landroid/graphics/Matrix;

    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {p2}, Ldef/at;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    return-void
.end method

.method public a(Ldef/af;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/af<",
            "**>;)V"
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jY:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ldef/be;ILjava/util/List;Ldef/be;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            "I",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;",
            "Ldef/be;",
            ")V"
        }
    .end annotation

    .line 458
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ldef/be;->e(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "__container"

    .line 462
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 463
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ldef/be;->B(Ljava/lang/String;)Ldef/be;

    move-result-object p4

    .line 465
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ldef/be;->g(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 466
    invoke-virtual {p4, p0}, Ldef/be;->a(Ldef/bf;)Ldef/be;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 470
    :cond_1
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ldef/be;->h(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 471
    invoke-virtual {p0}, Lcom/airbnb/lottie/model/layer/a;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ldef/be;->f(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr p2, v0

    .line 472
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/airbnb/lottie/model/layer/a;->b(Ldef/be;ILjava/util/List;Ldef/be;)V

    :cond_2
    return-void
.end method

.method public a(Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .param p2    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {v0, p1, p2}, Ldef/at;->b(Ljava/lang/Object;Ldef/dy;)Z

    return-void
.end method

.method abstract b(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
.end method

.method b(Lcom/airbnb/lottie/model/layer/a;)V
    .locals 0
    .param p1    # Lcom/airbnb/lottie/model/layer/a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 129
    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    return-void
.end method

.method b(Ldef/be;ILjava/util/List;Ldef/be;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            "I",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;",
            "Ldef/be;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public bP()V
    .locals 0

    .line 121
    invoke-direct {p0}, Lcom/airbnb/lottie/model/layer/a;->invalidateSelf()V

    return-void
.end method

.method c(Lcom/airbnb/lottie/model/layer/a;)V
    .locals 0
    .param p1    # Lcom/airbnb/lottie/model/layer/a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 137
    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a;->jW:Lcom/airbnb/lottie/model/layer/a;

    return-void
.end method

.method dt()Lcom/airbnb/lottie/model/layer/Layer;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    return-object v0
.end method

.method du()Z
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method dw()Z
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v0}, Ldef/al;->cj()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 449
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method setProgress(F)V
    .locals 3
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 412
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->ho:Ldef/at;

    invoke-virtual {v0, p1}, Ldef/at;->setProgress(F)V

    .line 413
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 414
    :goto_0
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v2}, Ldef/al;->cj()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 415
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jU:Ldef/al;

    invoke-virtual {v2}, Ldef/al;->cj()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/af;

    invoke-virtual {v2, p1}, Ldef/af;->setProgress(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 418
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->dy()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_1

    .line 419
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->dy()F

    move-result v0

    div-float/2addr p1, v0

    .line 421
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    if-eqz v0, :cond_2

    .line 423
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    iget-object v0, v0, Lcom/airbnb/lottie/model/layer/a;->jT:Lcom/airbnb/lottie/model/layer/Layer;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/Layer;->dy()F

    move-result v0

    .line 424
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/a;->jV:Lcom/airbnb/lottie/model/layer/a;

    mul-float v0, v0, p1

    invoke-virtual {v2, v0}, Lcom/airbnb/lottie/model/layer/a;->setProgress(F)V

    .line 426
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 427
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a;->jY:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method
