.class public Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;
.super Landroid/widget/FrameLayout;
.source "CellDeleteDropButton.java"

# interfaces
.implements Lcom/android/launcher3/m;


# instance fields
.field private bI:Z

.field private crX:Landroid/widget/ImageView;

.field private pD:Lcom/android/launcher3/Launcher;

.field private rW:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 43
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->pD:Lcom/android/launcher3/Launcher;

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->drag_distanceThreshold:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->rW:I

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;)V
    .locals 1

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->crX:Landroid/widget/ImageView;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-static {p1, v0}, Ldef/bhs;->x(Landroid/view/View;I)V

    return-void
.end method

.method public b(Lcom/android/launcher3/m$a;)V
    .locals 0

    return-void
.end method

.method public c(Landroid/graphics/Rect;)V
    .locals 3

    .line 95
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->getHitRect(Landroid/graphics/Rect;)V

    const/4 v0, 0x2

    .line 97
    new-array v0, v0, [I

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    const/4 v1, 0x0

    .line 99
    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Rect;->offsetTo(II)V

    return-void
.end method

.method public c(Lcom/android/launcher3/m$a;)V
    .locals 1

    .line 80
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->crX:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Ldef/bhs;->x(Landroid/view/View;I)V

    return-void
.end method

.method public d(Lcom/android/launcher3/m$a;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 0

    return-void
.end method

.method public hj()Z
    .locals 2

    .line 59
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->bI:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->pD:Lcom/android/launcher3/Launcher;

    .line 60
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pr()F

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->rW:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hl()V
    .locals 0

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 49
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 50
    sget v0, Lcom/android/launcher3/ba$j;->cell_delete_image:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->crX:Landroid/widget/ImageView;

    return-void
.end method

.method public setActive(Z)V
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->bI:Z

    return-void
.end method
