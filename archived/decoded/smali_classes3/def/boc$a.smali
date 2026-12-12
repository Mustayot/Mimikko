.class public final Ldef/boc$a;
.super Ljava/lang/Object;
.source "GesturePattern.kt"

# interfaces
.implements Ldef/bod;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/boc;-><init>(IILcom/uchia/patternview/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u00003\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0016J(\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002\u00a8\u0006\u0010"
    }
    aMD = {
        "com/uchia/patternview/rules/GesturePattern$drawProxy$1",
        "Lcom/uchia/patternview/rules/IDrawRule;",
        "(Lcom/uchia/patternview/rules/GesturePattern;)V",
        "draw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "pattern",
        "Ljava/util/ArrayList;",
        "Lcom/uchia/patternview/Cell;",
        "drawCircle",
        "leftX",
        "",
        "topY",
        "partOfPattern",
        "",
        "patternview_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dBK:Ldef/boc;


# direct methods
.method constructor <init>(Ldef/boc;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Landroid/graphics/Canvas;IIZ)V
    .locals 4

    if-eqz p4, :cond_6

    .line 211
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFn()Z

    move-result p4

    if-eqz p4, :cond_0

    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p4

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-eq p4, v0, :cond_6

    :cond_0
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFo()Z

    move-result p4

    if-eqz p4, :cond_1

    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p4

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne p4, v0, :cond_1

    goto :goto_1

    .line 214
    :cond_1
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFp()Z

    move-result p4

    if-eqz p4, :cond_2

    .line 216
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {p4}, Ldef/boc;->e(Ldef/boc;)Landroid/graphics/Bitmap;

    move-result-object p4

    goto :goto_2

    .line 217
    :cond_2
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p4

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne p4, v0, :cond_3

    .line 219
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {p4}, Ldef/boc;->f(Ldef/boc;)Landroid/graphics/Bitmap;

    move-result-object p4

    goto :goto_2

    .line 221
    :cond_3
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p4

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-eq p4, v0, :cond_5

    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p4

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne p4, v0, :cond_4

    goto :goto_0

    .line 224
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "unknown display mode "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p3}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1

    .line 222
    :cond_5
    :goto_0
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {p4}, Ldef/boc;->e(Ldef/boc;)Landroid/graphics/Bitmap;

    move-result-object p4

    goto :goto_2

    .line 213
    :cond_6
    :goto_1
    iget-object p4, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {p4}, Ldef/boc;->d(Ldef/boc;)Landroid/graphics/Bitmap;

    move-result-object p4

    .line 227
    :goto_2
    iget-object v0, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v0}, Ldef/boc;->g(Ldef/boc;)I

    move-result v0

    .line 228
    iget-object v1, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v1}, Ldef/boc;->h(Ldef/boc;)I

    move-result v1

    .line 230
    iget-object v2, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v2}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v2

    invoke-interface {v2}, Lcom/uchia/patternview/b;->getSquareWidth()F

    move-result v2

    .line 231
    iget-object v3, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v3}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v3

    invoke-interface {v3}, Lcom/uchia/patternview/b;->getSquareHeight()F

    move-result v3

    int-to-float v0, v0

    sub-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    float-to-int v2, v2

    int-to-float v1, v1

    sub-float/2addr v3, v1

    div-float/2addr v3, v0

    float-to-int v0, v3

    .line 236
    iget-object v1, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v1}, Ldef/boc;->i(Ldef/boc;)Landroid/graphics/Matrix;

    move-result-object v1

    add-int/2addr p2, v2

    int-to-float p2, p2

    const/4 v2, 0x0

    add-float/2addr p2, v2

    add-int/2addr p3, v0

    int-to-float p3, p3

    add-float/2addr p3, v2

    invoke-virtual {v1, p2, p3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 238
    iget-object p2, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {p2}, Ldef/boc;->i(Ldef/boc;)Landroid/graphics/Matrix;

    move-result-object p2

    iget-object p3, p0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {p3}, Ldef/boc;->aFj()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p1, p4, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Ljava/util/ArrayList;)V
    .locals 18
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/util/ArrayList;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/ArrayList<",
            "Lcom/uchia/patternview/Cell;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "canvas"

    invoke-static {v1, v3}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pattern"

    invoke-static {v2, v3}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 77
    iget-object v3, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v3}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v3

    invoke-interface {v3}, Lcom/uchia/patternview/b;->getLeftRealPadding()I

    move-result v3

    int-to-float v3, v3

    .line 78
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v4

    invoke-interface {v4}, Lcom/uchia/patternview/b;->getTopRealPadding()I

    move-result v4

    int-to-float v4, v4

    .line 79
    iget-object v5, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v5}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v5

    invoke-interface {v5}, Lcom/uchia/patternview/b;->getHostViewWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v6}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v6

    invoke-interface {v6}, Lcom/uchia/patternview/b;->getRightRealPadding()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 80
    iget-object v6, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v6}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v6

    invoke-interface {v6}, Lcom/uchia/patternview/b;->getHostViewHeight()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v7}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v7

    invoke-interface {v7}, Lcom/uchia/patternview/b;->getSquareHeight()F

    move-result v7

    sub-float/2addr v6, v7

    iget-object v7, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v7}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v7

    invoke-interface {v7}, Lcom/uchia/patternview/b;->getBottomRealPadding()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v6, v7

    .line 76
    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 82
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 84
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object v4

    sget-object v5, Lcom/uchia/patternview/rules/enums/DisplayMode;->Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v4, v5, :cond_3

    add-int/lit8 v4, v3, 0x1

    .line 86
    iget-object v5, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v5}, Ldef/boc;->a(Ldef/boc;)I

    move-result v5

    mul-int v4, v4, v5

    .line 87
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-object v5, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v5}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v5

    invoke-interface {v5}, Lcom/uchia/patternview/b;->getAnimatingPeriodStart()J

    move-result-wide v10

    sub-long/2addr v8, v10

    long-to-int v5, v8

    .line 88
    rem-int/2addr v5, v4

    .line 89
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v4}, Ldef/boc;->a(Ldef/boc;)I

    move-result v4

    div-int v4, v5, v4

    .line 91
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v8}, Ldef/boc;->akc()V

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v4, :cond_0

    .line 94
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/uchia/patternview/Cell;

    .line 95
    iget-object v10, v0, Ldef/boc$a;->dBK:Ldef/boc;

    const-string v11, "cell"

    invoke-static {v9, v11}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v9, v7}, Ldef/boc;->a(Lcom/uchia/patternview/Cell;Z)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    if-lez v4, :cond_1

    if-ge v4, v3, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_2

    .line 101
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v8}, Ldef/boc;->a(Ldef/boc;)I

    move-result v8

    rem-int/2addr v5, v8

    int-to-float v5, v5

    .line 102
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v8}, Ldef/boc;->a(Ldef/boc;)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v5, v8

    add-int/lit8 v8, v4, -0x1

    .line 104
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/uchia/patternview/Cell;

    .line 105
    iget-object v9, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v9}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v9

    invoke-virtual {v8}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v10

    invoke-interface {v9, v10}, Lcom/uchia/patternview/b;->qp(I)F

    move-result v9

    .line 106
    iget-object v10, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v10}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v10

    invoke-virtual {v8}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v8

    invoke-interface {v10, v8}, Lcom/uchia/patternview/b;->qq(I)F

    move-result v8

    .line 108
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/uchia/patternview/Cell;

    .line 110
    iget-object v10, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v10}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v10

    invoke-virtual {v4}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v11

    invoke-interface {v10, v11}, Lcom/uchia/patternview/b;->qp(I)F

    move-result v10

    sub-float/2addr v10, v9

    mul-float v10, v10, v5

    .line 112
    iget-object v11, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v11}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v11

    invoke-virtual {v4}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v4

    invoke-interface {v11, v4}, Lcom/uchia/patternview/b;->qq(I)F

    move-result v4

    sub-float/2addr v4, v8

    mul-float v5, v5, v4

    .line 113
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v4

    add-float/2addr v9, v10

    invoke-interface {v4, v9}, Lcom/uchia/patternview/b;->setInProgressX(F)V

    .line 114
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v4

    add-float/2addr v8, v5

    invoke-interface {v4, v8}, Lcom/uchia/patternview/b;->setInProgressY(F)V

    .line 116
    :cond_2
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v4

    invoke-interface {v4}, Lcom/uchia/patternview/b;->invalidate()V

    .line 119
    :cond_3
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v4

    invoke-interface {v4}, Lcom/uchia/patternview/b;->getSquareWidth()F

    move-result v4

    .line 120
    iget-object v5, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v5}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v5

    invoke-interface {v5}, Lcom/uchia/patternview/b;->getSquareHeight()F

    move-result v5

    .line 122
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v8}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v8

    invoke-interface {v8}, Lcom/uchia/patternview/b;->getPathWidth()F

    move-result v8

    int-to-float v9, v6

    cmpl-float v8, v8, v9

    if-lez v8, :cond_4

    .line 123
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v8}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v8

    invoke-interface {v8}, Lcom/uchia/patternview/b;->getPathWidth()F

    move-result v8

    goto :goto_2

    .line 125
    :cond_4
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v8}, Ldef/boc;->b(Ldef/boc;)F

    move-result v8

    mul-float v8, v8, v4

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float v8, v8, v9

    .line 127
    :goto_2
    iget-object v9, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v9}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 129
    iget-object v8, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-static {v8}, Ldef/boc;->c(Ldef/boc;)Landroid/graphics/Path;

    move-result-object v8

    .line 130
    invoke-virtual {v8}, Landroid/graphics/Path;->rewind()V

    .line 132
    iget-object v9, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v9}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v9

    invoke-interface {v9}, Lcom/uchia/patternview/b;->getPaddingTop()I

    move-result v9

    .line 133
    iget-object v10, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v10}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v10

    invoke-interface {v10}, Lcom/uchia/patternview/b;->getPaddingLeft()I

    move-result v10

    .line 135
    iget-object v11, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v11}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v11

    invoke-interface {v11}, Lcom/uchia/patternview/b;->getGridRows()I

    move-result v11

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v11, :cond_9

    int-to-float v13, v9

    int-to-float v14, v12

    mul-float v14, v14, v5

    add-float/2addr v13, v14

    .line 137
    iget-object v14, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v14, v12}, Ldef/boc;->qt(I)Z

    move-result v14

    if-eqz v14, :cond_6

    :cond_5
    move/from16 v17, v4

    goto :goto_7

    .line 140
    :cond_6
    iget-object v14, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v14}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v14

    invoke-interface {v14}, Lcom/uchia/patternview/b;->getGridColumns()I

    move-result v14

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v14, :cond_5

    .line 142
    iget-object v6, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v6, v15}, Ldef/boc;->qs(I)Z

    move-result v6

    if-eqz v6, :cond_7

    :goto_5
    move/from16 v17, v4

    goto :goto_6

    .line 146
    :cond_7
    iget-object v6, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v6, v12, v15}, Ldef/boc;->ck(II)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_5

    :cond_8
    int-to-float v6, v10

    int-to-float v7, v15

    mul-float v7, v7, v4

    add-float/2addr v6, v7

    float-to-int v6, v6

    float-to-int v7, v13

    move/from16 v17, v4

    .line 151
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4, v12, v15}, Ldef/boc;->bt(II)Z

    move-result v4

    invoke-direct {v0, v1, v6, v7, v4}, Ldef/boc$a;->a(Landroid/graphics/Canvas;IIZ)V

    :goto_6
    add-int/lit8 v15, v15, 0x1

    move/from16 v4, v17

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto :goto_4

    :goto_7
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v17

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto :goto_3

    .line 158
    :cond_9
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFn()Z

    move-result v4

    if-nez v4, :cond_a

    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object v4

    sget-object v5, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-eq v4, v5, :cond_b

    :cond_a
    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFo()Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v4}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object v4

    sget-object v5, Lcom/uchia/patternview/rules/enums/DisplayMode;->Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne v4, v5, :cond_c

    :cond_b
    const/4 v4, 0x1

    goto :goto_8

    :cond_c
    const/4 v4, 0x0

    .line 164
    :goto_8
    iget-object v5, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v5}, Ldef/boc;->aFj()Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Paint;->getFlags()I

    move-result v5

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_d

    const/4 v5, 0x1

    goto :goto_9

    :cond_d
    const/4 v5, 0x0

    .line 165
    :goto_9
    iget-object v6, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v6}, Ldef/boc;->aFk()Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Paint;->getFlags()I

    move-result v6

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_e

    const/4 v6, 0x1

    goto :goto_a

    :cond_e
    const/4 v6, 0x0

    .line 166
    :goto_a
    iget-object v7, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v7}, Ldef/boc;->aFj()Landroid/graphics/Paint;

    move-result-object v7

    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 167
    iget-object v7, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v7}, Ldef/boc;->aFk()Landroid/graphics/Paint;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    if-eqz v4, :cond_14

    const/4 v4, 0x0

    const/16 v16, 0x0

    :goto_b
    if-ge v4, v3, :cond_11

    .line 172
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/uchia/patternview/Cell;

    .line 177
    iget-object v9, v0, Ldef/boc$a;->dBK:Ldef/boc;

    const-string v10, "cell"

    invoke-static {v7, v10}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ldef/boc;->c(Lcom/uchia/patternview/Cell;)Z

    move-result v9

    if-nez v9, :cond_f

    goto :goto_d

    .line 182
    :cond_f
    iget-object v9, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v9}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v9

    invoke-virtual {v7}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v10

    invoke-interface {v9, v10}, Lcom/uchia/patternview/b;->qp(I)F

    move-result v9

    .line 183
    iget-object v10, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v10}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v10

    invoke-virtual {v7}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v7

    invoke-interface {v10, v7}, Lcom/uchia/patternview/b;->qq(I)F

    move-result v7

    if-nez v4, :cond_10

    .line 185
    invoke-virtual {v8, v9, v7}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_c

    .line 187
    :cond_10
    invoke-virtual {v8, v9, v7}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_c
    add-int/lit8 v4, v4, 0x1

    const/16 v16, 0x1

    goto :goto_b

    .line 193
    :cond_11
    :goto_d
    iget-object v2, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v2}, Ldef/boc;->aFp()Z

    move-result v2

    if-nez v2, :cond_12

    iget-object v2, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v2}, Ldef/boc;->aFm()Lcom/uchia/patternview/rules/enums/DisplayMode;

    move-result-object v2

    sget-object v4, Lcom/uchia/patternview/rules/enums/DisplayMode;->Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne v2, v4, :cond_13

    :cond_12
    if-eqz v16, :cond_13

    const/4 v2, 0x1

    if-le v3, v2, :cond_13

    .line 194
    iget-object v2, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v2}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v2

    invoke-interface {v2}, Lcom/uchia/patternview/b;->getInProgressX()F

    move-result v2

    iget-object v3, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v3}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v3

    invoke-interface {v3}, Lcom/uchia/patternview/b;->getInProgressY()F

    move-result v3

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 196
    :cond_13
    iget-object v2, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v2}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 199
    :cond_14
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 201
    iget-object v1, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v1}, Ldef/boc;->aFj()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 202
    iget-object v1, v0, Ldef/boc$a;->dBK:Ldef/boc;

    invoke-virtual {v1}, Ldef/boc;->aFk()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method
