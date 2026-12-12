.class public Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;
.super Lcom/android/launcher3/pageindicators/PageIndicator;
.source "PageIndicatorCaretLandscape.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/pageindicators/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$g;->all_apps_caret_size:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 46
    new-instance p3, Lcom/android/launcher3/pageindicators/a;

    invoke-direct {p3, p1}, Lcom/android/launcher3/pageindicators/a;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p3, v0, v0, p2, p2}, Lcom/android/launcher3/pageindicators/a;->setBounds(IIII)V

    .line 48
    invoke-virtual {p0, p3}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->setCaretDrawable(Lcom/android/launcher3/pageindicators/a;)V

    .line 50
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    iget-object p1, p1, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 57
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->getCaretDrawable()Lcom/android/launcher3/pageindicators/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/pageindicators/a;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 58
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 59
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 60
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorCaretLandscape;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 59
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 67
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method
