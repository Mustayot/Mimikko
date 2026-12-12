.class public Ldef/gt;
.super Ljava/lang/Object;
.source "BadgeRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/gt$a;
    }
.end annotation


# static fields
.field private static final RF:Z = true

.field private static final RG:F = 0.38f

.field private static final RH:F = 0.12f

.field private static final RI:F = 0.26f

.field private static final RJ:F = 0.02f

.field private static final RK:F = 0.05f

.field private static final RL:F = 0.06f

.field private static final RM:F = 0.6f


# instance fields
.field private final RN:I

.field private final RO:I

.field private final RP:I

.field private final RQ:I

.field private final RR:Ldef/gt$a;

.field private final RS:Ldef/gt$a;

.field private final RT:Landroid/graphics/Paint;

.field private final RU:Landroid/graphics/Paint;

.field private final RV:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mOffset:I

.field private final mSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/gt;->RT:Landroid/graphics/Paint;

    .line 65
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/gt;->RU:Landroid/graphics/Paint;

    .line 70
    iput-object p1, p0, Ldef/gt;->mContext:Landroid/content/Context;

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    int-to-float p2, p2

    const v0, 0x3ec28f5c    # 0.38f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 72
    iput v0, p0, Ldef/gt;->mSize:I

    const v0, 0x3df5c28f    # 0.12f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 73
    iput v0, p0, Ldef/gt;->RN:I

    const v0, 0x3ca3d70a    # 0.02f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 74
    iput v0, p0, Ldef/gt;->mOffset:I

    const v0, 0x3d4ccccd    # 0.05f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 75
    iput v0, p0, Ldef/gt;->RP:I

    const v0, 0x3d75c28f    # 0.06f

    mul-float v0, v0, p2

    float-to-int v0, v0

    .line 76
    iput v0, p0, Ldef/gt;->RQ:I

    .line 77
    iget-object v0, p0, Ldef/gt;->RT:Landroid/graphics/Paint;

    const v3, 0x3e851eb8    # 0.26f

    mul-float p2, p2, v3

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 78
    iget-object p2, p0, Ldef/gt;->RT:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 79
    new-instance p2, Ldef/gt$a;

    sget v0, Lcom/android/launcher3/ba$g;->badge_small_padding:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-direct {p2, p0, v0}, Ldef/gt$a;-><init>(Ldef/gt;I)V

    iput-object p2, p0, Ldef/gt;->RR:Ldef/gt$a;

    .line 80
    new-instance p2, Ldef/gt$a;

    sget v0, Lcom/android/launcher3/ba$g;->badge_large_padding:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-direct {p2, p0, p1}, Ldef/gt$a;-><init>(Ldef/gt;I)V

    iput-object p2, p0, Ldef/gt;->RS:Ldef/gt$a;

    .line 82
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 83
    iget-object p2, p0, Ldef/gt;->RT:Landroid/graphics/Paint;

    const-string v0, "0"

    const/4 v3, 0x0

    invoke-virtual {p2, v0, v3, v1, p1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 84
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, p0, Ldef/gt;->RO:I

    .line 86
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1, v2}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Ldef/gt;->RV:Landroid/util/SparseArray;

    return-void
.end method

.method static synthetic a(Ldef/gt;)I
    .locals 0

    .line 41
    iget p0, p0, Ldef/gt;->mSize:I

    return p0
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Lcom/android/launcher3/graphics/IconPalette;Ldef/gs;Landroid/graphics/Rect;FLandroid/graphics/Point;)V
    .locals 4
    .param p3    # Ldef/gs;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 100
    iget-object v0, p0, Ldef/gt;->RT:Landroid/graphics/Paint;

    iget v1, p2, Lcom/android/launcher3/graphics/IconPalette;->textColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p3, :cond_0

    .line 101
    invoke-virtual {p3}, Ldef/gs;->oJ()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/gt;->RR:Ldef/gt$a;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/gt;->RS:Ldef/gt$a;

    :goto_0
    if-nez p3, :cond_1

    goto :goto_1

    .line 103
    :cond_1
    iget-object v1, p0, Ldef/gt;->mContext:Landroid/content/Context;

    iget v2, p2, Lcom/android/launcher3/graphics/IconPalette;->backgroundColor:I

    iget v3, p0, Ldef/gt;->mSize:I

    .line 104
    invoke-static {v0}, Ldef/gt$a;->a(Ldef/gt$a;)I

    move-result v0

    .line 103
    invoke-virtual {p3, v1, v2, v3, v0}, Ldef/gs;->a(Landroid/content/Context;III)Landroid/graphics/Shader;

    :goto_1
    if-nez p3, :cond_2

    const-string p3, "0"

    goto :goto_2

    .line 106
    :cond_2
    invoke-virtual {p3}, Ldef/gs;->oH()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    .line 107
    :goto_2
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    .line 108
    iget v0, p0, Ldef/gt;->mSize:I

    .line 110
    iget-object v1, p0, Ldef/gt;->RV:Landroid/util/SparseArray;

    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_3

    .line 112
    new-instance v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;-><init>(I)V

    iget v2, p0, Ldef/gt;->mSize:I

    .line 113
    invoke-virtual {v1, v2}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->setupBlurForSize(I)Lcom/android/launcher3/graphics/ShadowGenerator$Builder;

    move-result-object v1

    iget v2, p0, Ldef/gt;->mSize:I

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->createPill(II)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 114
    iget-object v2, p0, Ldef/gt;->RV:Landroid/util/SparseArray;

    invoke-virtual {v2, p3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 117
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 119
    sget p3, Lcom/android/launcher3/folder/f;->aat:I

    const/4 v2, 0x1

    const v3, 0x3f19999a    # 0.6f

    if-ne p3, v2, :cond_4

    const p3, 0x3f19999a    # 0.6f

    goto :goto_3

    :cond_4
    const/high16 p3, 0x3f800000    # 1.0f

    .line 121
    :goto_3
    iget v2, p4, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float v0, v0, p3

    sub-float/2addr v2, v0

    .line 122
    iget p4, p4, Landroid/graphics/Rect;->top:I

    int-to-float p4, p4

    iget v0, p0, Ldef/gt;->mSize:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float v0, v0, p3

    add-float/2addr p4, v0

    mul-float p5, p5, v3

    .line 129
    iget p3, p0, Ldef/gt;->mOffset:I

    iget v0, p6, Landroid/graphics/Point;->x:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 130
    iget v0, p0, Ldef/gt;->mOffset:I

    iget p6, p6, Landroid/graphics/Point;->y:I

    invoke-static {v0, p6}, Ljava/lang/Math;->min(II)I

    move-result p6

    int-to-float p3, p3

    add-float/2addr v2, p3

    int-to-float p3, p6

    sub-float/2addr p4, p3

    .line 131
    invoke-virtual {p1, v2, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 132
    invoke-virtual {p1, p5, p5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 134
    iget-object p3, p0, Ldef/gt;->RU:Landroid/graphics/Paint;

    iget-object p4, p2, Lcom/android/launcher3/graphics/IconPalette;->backgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 135
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    .line 156
    iget-object p4, p0, Ldef/gt;->RU:Landroid/graphics/Paint;

    iget-object p2, p2, Lcom/android/launcher3/graphics/IconPalette;->saturatedBackgroundColorMatrixFilter:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    neg-int p2, p3

    .line 157
    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iget-object p3, p0, Ldef/gt;->RU:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 160
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
