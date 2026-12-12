.class public final Ldef/boc;
.super Ldef/bob;
.source "GesturePattern.kt"


# annotations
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
        "\u0000M\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0018\u0018\u00002\u00020\u0001B\u001f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\u0008\u0010\u001a\u001a\u00020\u001bH\u0002J\u0008\u0010\u001c\u001a\u00020\u001dH\u0016J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0002\u001a\u00020\u0003H\u0016R\u000e\u0010\u0008\u001a\u00020\u0003X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0019\u00a8\u0006 "
    }
    aMD = {
        "Lcom/uchia/patternview/rules/GesturePattern;",
        "Lcom/uchia/patternview/rules/AbsPatternRule;",
        "row",
        "",
        "col",
        "hostView",
        "Lcom/uchia/patternview/IPatternView;",
        "(IILcom/uchia/patternview/IPatternView;)V",
        "MILLIS_PER_CIRCLE_ANIMATING",
        "bitmapBtnDefault",
        "Landroid/graphics/Bitmap;",
        "bitmapBtnTouched",
        "bitmapCircleDefault",
        "bitmapCircleRed",
        "bitmapCircleSelected",
        "bitmapHeight",
        "bitmapWidth",
        "circleMatrix",
        "Landroid/graphics/Matrix;",
        "currentPath",
        "Landroid/graphics/Path;",
        "diameterFactor",
        "",
        "drawProxy",
        "com/uchia/patternview/rules/GesturePattern$drawProxy$1",
        "Lcom/uchia/patternview/rules/GesturePattern$drawProxy$1;",
        "computeBitmapSize",
        "",
        "getDrawProxy",
        "Lcom/uchia/patternview/rules/IDrawRule;",
        "isInExcludeRow",
        "",
        "patternview_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dAv:F

.field private dBA:Landroid/graphics/Bitmap;

.field private dBB:Landroid/graphics/Bitmap;

.field private dBC:Landroid/graphics/Bitmap;

.field private dBD:Landroid/graphics/Bitmap;

.field private dBE:Landroid/graphics/Bitmap;

.field private dBF:I

.field private dBG:I

.field private final dBH:Landroid/graphics/Path;

.field private final dBI:Landroid/graphics/Matrix;

.field private dBJ:Ldef/boc$a;

.field private final dBz:I


# direct methods
.method public constructor <init>(IILcom/uchia/patternview/b;)V
    .locals 1
    .param p3    # Lcom/uchia/patternview/b;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "hostView"

    invoke-static {p3, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0, p1, p2, p3}, Ldef/bob;-><init>(IILcom/uchia/patternview/b;)V

    const/16 p1, 0x2bc

    .line 14
    iput p1, p0, Ldef/boc;->dBz:I

    const p1, 0x3dcccccd    # 0.1f

    .line 16
    iput p1, p0, Ldef/boc;->dAv:F

    .line 27
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Ldef/boc;->dBH:Landroid/graphics/Path;

    .line 29
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Ldef/boc;->dBI:Landroid/graphics/Matrix;

    .line 70
    new-instance p1, Ldef/boc$a;

    invoke-direct {p1, p0}, Ldef/boc$a;-><init>(Ldef/boc;)V

    iput-object p1, p0, Ldef/boc;->dBJ:Ldef/boc$a;

    .line 33
    sget p1, Lcom/uchia/patternview/c$f;->mk_hider_pattern_untouched:I

    invoke-virtual {p0, p1}, Ldef/boc;->qv(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ldef/boc;->dBA:Landroid/graphics/Bitmap;

    .line 34
    iget-object p1, p0, Ldef/boc;->dBA:Landroid/graphics/Bitmap;

    iput-object p1, p0, Ldef/boc;->dBC:Landroid/graphics/Bitmap;

    .line 36
    sget p1, Lcom/uchia/patternview/c$f;->mk_hider_pattern_touched:I

    invoke-virtual {p0, p1}, Ldef/boc;->qv(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ldef/boc;->dBB:Landroid/graphics/Bitmap;

    .line 37
    iget-object p1, p0, Ldef/boc;->dBB:Landroid/graphics/Bitmap;

    iput-object p1, p0, Ldef/boc;->dBD:Landroid/graphics/Bitmap;

    .line 38
    sget p1, Lcom/uchia/patternview/c$f;->mk_hider_pattern_red:I

    invoke-virtual {p0, p1}, Ldef/boc;->qv(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ldef/boc;->dBE:Landroid/graphics/Bitmap;

    .line 39
    invoke-direct {p0}, Ldef/boc;->computeBitmapSize()V

    .line 41
    invoke-virtual {p0}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 42
    invoke-virtual {p0}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object p1

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 43
    invoke-virtual {p0}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object p1

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 44
    invoke-virtual {p0}, Ldef/boc;->aFi()Landroid/graphics/Paint;

    move-result-object p1

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method public static final synthetic a(Ldef/boc;)I
    .locals 0

    .line 12
    iget p0, p0, Ldef/boc;->dBz:I

    return p0
.end method

.method public static final synthetic a(Ldef/boc;I)V
    .locals 0

    .line 12
    iput p1, p0, Ldef/boc;->dBF:I

    return-void
.end method

.method public static final synthetic a(Ldef/boc;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 12
    iput-object p1, p0, Ldef/boc;->dBC:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static final synthetic b(Ldef/boc;)F
    .locals 0

    .line 12
    iget p0, p0, Ldef/boc;->dAv:F

    return p0
.end method

.method public static final synthetic b(Ldef/boc;I)V
    .locals 0

    .line 12
    iput p1, p0, Ldef/boc;->dBG:I

    return-void
.end method

.method public static final synthetic b(Ldef/boc;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 12
    iput-object p1, p0, Ldef/boc;->dBD:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static final synthetic c(Ldef/boc;)Landroid/graphics/Path;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 12
    iget-object p0, p0, Ldef/boc;->dBH:Landroid/graphics/Path;

    return-object p0
.end method

.method public static final synthetic c(Ldef/boc;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 12
    iput-object p1, p0, Ldef/boc;->dBE:Landroid/graphics/Bitmap;

    return-void
.end method

.method private final computeBitmapSize()V
    .locals 6

    const/4 v0, 0x3

    .line 55
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldef/boc;->dBA:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Ldef/boc;->dBD:Landroid/graphics/Bitmap;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    iget-object v1, p0, Ldef/boc;->dBE:Landroid/graphics/Bitmap;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    .line 56
    invoke-virtual {p0}, Ldef/boc;->aFl()Lcom/uchia/patternview/b;

    move-result-object v1

    invoke-interface {v1}, Lcom/uchia/patternview/b;->aER()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v0, 0x32

    .line 57
    iput v0, p0, Ldef/boc;->dBF:I

    .line 58
    iput v0, p0, Ldef/boc;->dBG:I

    return-void

    .line 62
    :cond_0
    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 63
    iget v4, p0, Ldef/boc;->dBF:I

    if-nez v3, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Ldef/boc;->dBF:I

    .line 64
    iget v4, p0, Ldef/boc;->dBG:I

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Ldef/boc;->dBG:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static final synthetic d(Ldef/boc;)Landroid/graphics/Bitmap;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 12
    iget-object p0, p0, Ldef/boc;->dBC:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic e(Ldef/boc;)Landroid/graphics/Bitmap;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 12
    iget-object p0, p0, Ldef/boc;->dBD:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic f(Ldef/boc;)Landroid/graphics/Bitmap;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 12
    iget-object p0, p0, Ldef/boc;->dBE:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic g(Ldef/boc;)I
    .locals 0

    .line 12
    iget p0, p0, Ldef/boc;->dBF:I

    return p0
.end method

.method public static final synthetic h(Ldef/boc;)I
    .locals 0

    .line 12
    iget p0, p0, Ldef/boc;->dBG:I

    return p0
.end method

.method public static final synthetic i(Ldef/boc;)Landroid/graphics/Matrix;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 12
    iget-object p0, p0, Ldef/boc;->dBI:Landroid/graphics/Matrix;

    return-object p0
.end method


# virtual methods
.method public aFt()Ldef/bod;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 47
    iget-object v0, p0, Ldef/boc;->dBJ:Ldef/boc$a;

    check-cast v0, Ldef/bod;

    return-object v0
.end method

.method public qt(I)Z
    .locals 1

    const/4 v0, 0x3

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
