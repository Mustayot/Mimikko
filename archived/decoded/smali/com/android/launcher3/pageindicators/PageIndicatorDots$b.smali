.class Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;
.super Landroid/view/ViewOutlineProvider;
.source "PageIndicatorDots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/pageindicators/PageIndicatorDots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;)V
    .locals 0

    .line 333
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    .line 337
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-static {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->b(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)[F

    move-result-object p1

    if-nez p1, :cond_0

    .line 338
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-static {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->c(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)Landroid/graphics/RectF;

    move-result-object p1

    .line 339
    iget v0, p1, Landroid/graphics/RectF;->left:F

    float-to-int v2, v0

    iget v0, p1, Landroid/graphics/RectF;->top:F

    float-to-int v3, v0

    iget v0, p1, Landroid/graphics/RectF;->right:F

    float-to-int v4, v0

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-int v5, p1

    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;->agV:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    .line 344
    invoke-static {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->d(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)F

    move-result v6

    move-object v1, p2

    .line 339
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    :cond_0
    return-void
.end method
