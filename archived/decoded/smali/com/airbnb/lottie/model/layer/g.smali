.class public Lcom/airbnb/lottie/model/layer/g;
.super Lcom/airbnb/lottie/model/layer/a;
.source "TextLayer.java"


# instance fields
.field private final eA:Lcom/airbnb/lottie/f;

.field private final es:Lcom/airbnb/lottie/h;

.field private gN:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final kA:[C

.field private final kB:Landroid/graphics/Paint;

.field private final kC:Landroid/graphics/Paint;

.field private final kD:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ldef/bd;",
            "Ljava/util/List<",
            "Ldef/n;",
            ">;>;"
        }
    .end annotation
.end field

.field private final kE:Ldef/as;

.field private kF:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private kG:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private kH:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final matrix:Landroid/graphics/Matrix;

.field private final rectF:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V
    .locals 2

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/airbnb/lottie/model/layer/a;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    const/4 v0, 0x1

    .line 33
    new-array v1, v0, [C

    iput-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    .line 34
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->rectF:Landroid/graphics/RectF;

    .line 35
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->matrix:Landroid/graphics/Matrix;

    .line 36
    new-instance v1, Lcom/airbnb/lottie/model/layer/g$1;

    invoke-direct {v1, p0, v0}, Lcom/airbnb/lottie/model/layer/g$1;-><init>(Lcom/airbnb/lottie/model/layer/g;I)V

    iput-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    .line 39
    new-instance v1, Lcom/airbnb/lottie/model/layer/g$2;

    invoke-direct {v1, p0, v0}, Lcom/airbnb/lottie/model/layer/g$2;-><init>(Lcom/airbnb/lottie/model/layer/g;I)V

    iput-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kD:Ljava/util/Map;

    .line 53
    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    .line 54
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->getComposition()Lcom/airbnb/lottie/f;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->eA:Lcom/airbnb/lottie/f;

    .line 56
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->dI()Ldef/br;

    move-result-object p1

    invoke-virtual {p1}, Ldef/br;->cC()Ldef/as;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kE:Ldef/as;

    .line 57
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kE:Ldef/as;

    invoke-virtual {p1, p0}, Ldef/as;->b(Ldef/af$a;)V

    .line 58
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kE:Ldef/as;

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/af;)V

    .line 60
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->dJ()Ldef/bs;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 61
    iget-object p2, p1, Ldef/bs;->iF:Ldef/bi;

    if-eqz p2, :cond_0

    .line 62
    iget-object p2, p1, Ldef/bs;->iF:Ldef/bi;

    invoke-virtual {p2}, Ldef/bi;->cB()Ldef/af;

    move-result-object p2

    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    .line 63
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 64
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    invoke-virtual {p0, p2}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/af;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 68
    iget-object p2, p1, Ldef/bs;->iG:Ldef/bi;

    if-eqz p2, :cond_1

    .line 69
    iget-object p2, p1, Ldef/bs;->iG:Ldef/bi;

    invoke-virtual {p2}, Ldef/bi;->cB()Ldef/af;

    move-result-object p2

    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    .line 70
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 71
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    invoke-virtual {p0, p2}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/af;)V

    :cond_1
    if-eqz p1, :cond_2

    .line 74
    iget-object p2, p1, Ldef/bs;->iH:Ldef/bj;

    if-eqz p2, :cond_2

    .line 75
    iget-object p2, p1, Ldef/bs;->iH:Ldef/bj;

    invoke-virtual {p2}, Ldef/bj;->cB()Ldef/af;

    move-result-object p2

    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    .line 76
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 77
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    invoke-virtual {p0, p2}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/af;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 80
    iget-object p2, p1, Ldef/bs;->iI:Ldef/bj;

    if-eqz p2, :cond_3

    .line 81
    iget-object p1, p1, Ldef/bs;->iI:Ldef/bj;

    invoke-virtual {p1}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    .line 82
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 83
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/af;)V

    :cond_3
    return-void
.end method

.method private a(Ldef/bd;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bd;",
            ")",
            "Ljava/util/List<",
            "Ldef/n;",
            ">;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kD:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kD:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1

    .line 248
    :cond_0
    invoke-virtual {p1}, Ldef/bd;->cu()Ljava/util/List;

    move-result-object v0

    .line 249
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 250
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 252
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/airbnb/lottie/model/content/j;

    .line 253
    new-instance v5, Ldef/n;

    iget-object v6, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    invoke-direct {v5, v6, p0, v4}, Ldef/n;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/j;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 255
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kD:Ljava/util/Map;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

.method private a(CLdef/bb;Landroid/graphics/Canvas;)V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    const/4 v1, 0x0

    aput-char p1, v0, v1

    .line 225
    iget-boolean p1, p2, Ldef/bb;->iq:Z

    if-eqz p1, :cond_0

    .line 226
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-direct {p0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/g;->a([CLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 227
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    invoke-direct {p0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/g;->a([CLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 229
    :cond_0
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    invoke-direct {p0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/g;->a([CLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 230
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-direct {p0, p1, p2, p3}, Lcom/airbnb/lottie/model/layer/g;->a([CLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method private a(Landroid/graphics/Path;Landroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .locals 2

    .line 214
    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 217
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    return-void

    .line 220
    :cond_1
    invoke-virtual {p3, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private a(Ldef/bb;Landroid/graphics/Matrix;Ldef/bc;Landroid/graphics/Canvas;)V
    .locals 11

    .line 133
    iget-wide v0, p1, Ldef/bb;->ii:D

    double-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 134
    invoke-static {p2}, Ldef/dn;->b(Landroid/graphics/Matrix;)F

    move-result v1

    .line 135
    iget-object v8, p1, Ldef/bb;->text:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v9, 0x0

    .line 138
    :goto_0
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v9, v2, :cond_2

    .line 139
    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 140
    invoke-virtual {p3}, Ldef/bc;->getFamily()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Ldef/bc;->cs()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ldef/bd;->a(CLjava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 141
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v3}, Lcom/airbnb/lottie/f;->br()Landroid/support/v4/util/SparseArrayCompat;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/support/v4/util/SparseArrayCompat;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Ldef/bd;

    if-nez v10, :cond_0

    goto :goto_1

    :cond_0
    move-object v2, p0

    move-object v3, v10

    move-object v4, p2

    move v5, v0

    move-object v6, p1

    move-object v7, p4

    .line 146
    invoke-direct/range {v2 .. v7}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/bd;Landroid/graphics/Matrix;FLdef/bb;Landroid/graphics/Canvas;)V

    .line 147
    invoke-virtual {v10}, Ldef/bd;->cw()D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v0

    invoke-static {}, Ldef/dn;->eb()F

    move-result v3

    mul-float v2, v2, v3

    mul-float v2, v2, v1

    .line 149
    iget v3, p1, Ldef/bb;->ik:I

    int-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    .line 150
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    if-eqz v4, :cond_1

    .line 151
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    add-float/2addr v3, v4

    :cond_1
    mul-float v3, v3, v1

    add-float/2addr v2, v3

    const/4 v3, 0x0

    .line 154
    invoke-virtual {p4, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private a(Ldef/bb;Ldef/bc;Landroid/graphics/Matrix;Landroid/graphics/Canvas;)V
    .locals 5

    .line 160
    invoke-static {p3}, Ldef/dn;->b(Landroid/graphics/Matrix;)F

    move-result p3

    .line 161
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {p2}, Ldef/bc;->getFamily()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Ldef/bc;->cs()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Lcom/airbnb/lottie/h;->j(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object v0, p1, Ldef/bb;->text:Ljava/lang/String;

    .line 166
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v1}, Lcom/airbnb/lottie/h;->bB()Lcom/airbnb/lottie/s;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 168
    invoke-virtual {v1, v0}, Lcom/airbnb/lottie/s;->x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 170
    :cond_1
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 171
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    iget-wide v1, p1, Ldef/bb;->ii:D

    invoke-static {}, Ldef/dn;->eb()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 172
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 173
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 p2, 0x0

    const/4 v1, 0x0

    .line 174
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 176
    invoke-direct {p0, v2, p1, p4}, Lcom/airbnb/lottie/model/layer/g;->a(CLdef/bb;Landroid/graphics/Canvas;)V

    .line 177
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    aput-char v2, v3, p2

    .line 178
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kA:[C

    const/4 v4, 0x1

    invoke-virtual {v2, v3, p2, v4}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v2

    .line 180
    iget v3, p1, Ldef/bb;->ik:I

    int-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    .line 181
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    if-eqz v4, :cond_2

    .line 182
    iget-object v4, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    add-float/2addr v3, v4

    :cond_2
    mul-float v3, v3, p3

    add-float/2addr v2, v3

    const/4 v3, 0x0

    .line 185
    invoke-virtual {p4, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private a(Ldef/bd;Landroid/graphics/Matrix;FLdef/bb;Landroid/graphics/Canvas;)V
    .locals 7

    .line 195
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/bd;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 196
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 197
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/n;

    invoke-virtual {v2}, Ldef/n;->getPath()Landroid/graphics/Path;

    move-result-object v2

    .line 198
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 199
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 200
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->matrix:Landroid/graphics/Matrix;

    const/4 v4, 0x0

    iget-wide v5, p4, Ldef/bb;->im:D

    neg-double v5, v5

    double-to-float v5, v5

    invoke-static {}, Ldef/dn;->eb()F

    move-result v6

    mul-float v5, v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 201
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, p3, p3}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 202
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 203
    iget-boolean v3, p4, Ldef/bb;->iq:Z

    if-eqz v3, :cond_0

    .line 204
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v3, p5}, Lcom/airbnb/lottie/model/layer/g;->a(Landroid/graphics/Path;Landroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 205
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v3, p5}, Lcom/airbnb/lottie/model/layer/g;->a(Landroid/graphics/Path;Landroid/graphics/Paint;Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 207
    :cond_0
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v3, p5}, Lcom/airbnb/lottie/model/layer/g;->a(Landroid/graphics/Path;Landroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 208
    iget-object v3, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v3, p5}, Lcom/airbnb/lottie/model/layer/g;->a(Landroid/graphics/Path;Landroid/graphics/Paint;Landroid/graphics/Canvas;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a([CLandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .locals 8

    .line 235
    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p3

    move-object v2, p1

    move-object v7, p2

    .line 241
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .param p2    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 262
    invoke-super {p0, p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ljava/lang/Object;Ldef/dy;)V

    .line 263
    sget-object v0, Lcom/airbnb/lottie/l;->fD:Ljava/lang/Integer;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    if-eqz v0, :cond_0

    .line 264
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 265
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->fE:Ljava/lang/Integer;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    if-eqz v0, :cond_1

    .line 266
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 267
    :cond_1
    sget-object v0, Lcom/airbnb/lottie/l;->fN:Ljava/lang/Float;

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    if-eqz v0, :cond_2

    .line 268
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 269
    :cond_2
    sget-object v0, Lcom/airbnb/lottie/l;->fO:Ljava/lang/Float;

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    if-eqz p1, :cond_3

    .line 270
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/g;->kH:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    :cond_3
    :goto_0
    return-void
.end method

.method b(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 7

    .line 88
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 89
    iget-object p3, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {p3}, Lcom/airbnb/lottie/h;->bC()Z

    move-result p3

    if-nez p3, :cond_0

    .line 90
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 92
    :cond_0
    iget-object p3, p0, Lcom/airbnb/lottie/model/layer/g;->kE:Ldef/as;

    invoke-virtual {p3}, Ldef/as;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/bb;

    .line 93
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/g;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bs()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p3, Ldef/bb;->ih:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bc;

    if-nez v0, :cond_1

    .line 96
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 100
    :cond_1
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    if-eqz v1, :cond_2

    .line 101
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->gN:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 103
    :cond_2
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    iget v2, p3, Ldef/bb;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    :goto_0
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    if-eqz v1, :cond_3

    .line 107
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kF:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    .line 109
    :cond_3
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget v2, p3, Ldef/bb;->strokeColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    :goto_1
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->ho:Ldef/at;

    invoke-virtual {v1}, Ldef/at;->cm()Ldef/af;

    move-result-object v1

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x64

    .line 112
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kB:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 113
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 115
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    if-eqz v1, :cond_4

    .line 116
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kG:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_2

    .line 118
    :cond_4
    invoke-static {p2}, Ldef/dn;->b(Landroid/graphics/Matrix;)F

    move-result v1

    .line 119
    iget-object v2, p0, Lcom/airbnb/lottie/model/layer/g;->kC:Landroid/graphics/Paint;

    iget-wide v3, p3, Ldef/bb;->io:D

    invoke-static {}, Ldef/dn;->eb()F

    move-result v5

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-float v1, v3

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    :goto_2
    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/g;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v1}, Lcom/airbnb/lottie/h;->bC()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 123
    invoke-direct {p0, p3, p2, v0, p1}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/bb;Landroid/graphics/Matrix;Ldef/bc;Landroid/graphics/Canvas;)V

    goto :goto_3

    .line 125
    :cond_5
    invoke-direct {p0, p3, v0, p2, p1}, Lcom/airbnb/lottie/model/layer/g;->a(Ldef/bb;Ldef/bc;Landroid/graphics/Matrix;Landroid/graphics/Canvas;)V

    .line 128
    :goto_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
