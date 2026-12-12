.class public abstract Lcom/android/launcher3/accessibility/b;
.super Landroid/support/v4/widget/ExploreByTouchHelper;
.source "DragAndDropAccessibilityDelegate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field protected static final INVALID_POSITION:I = -0x1

.field private static final Nc:[I


# instance fields
.field protected final Nd:Lcom/android/launcher3/CellLayout;

.field protected final Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

.field protected final mContext:Landroid/content/Context;

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    .line 41
    new-array v0, v0, [I

    sput-object v0, Lcom/android/launcher3/accessibility/b;->Nc:[I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/CellLayout;)V
    .locals 1

    .line 50
    invoke-direct {p0, p1}, Landroid/support/v4/widget/ExploreByTouchHelper;-><init>(Landroid/view/View;)V

    .line 47
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/accessibility/b;->mTempRect:Landroid/graphics/Rect;

    .line 51
    iput-object p1, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/accessibility/b;->mContext:Landroid/content/Context;

    .line 53
    iget-object p1, p0, Lcom/android/launcher3/accessibility/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/accessibility/b;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    return-void
.end method

.method private aF(I)Landroid/graphics/Rect;
    .locals 7

    .line 130
    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    rem-int v2, p1, v0

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    div-int v3, p1, v0

    .line 132
    iget-object p1, p0, Lcom/android/launcher3/accessibility/b;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nL()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    move-result-object p1

    .line 133
    iget-object v1, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    iget-object v0, p1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nu:Lcom/android/launcher3/aa;

    iget v4, v0, Lcom/android/launcher3/aa;->spanX:I

    iget-object p1, p1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nu:Lcom/android/launcher3/aa;

    iget v5, p1, Lcom/android/launcher3/aa;->spanY:I

    iget-object v6, p0, Lcom/android/launcher3/accessibility/b;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->b(IIIILandroid/graphics/Rect;)V

    .line 134
    iget-object p1, p0, Lcom/android/launcher3/accessibility/b;->mTempRect:Landroid/graphics/Rect;

    return-object p1
.end method


# virtual methods
.method protected abstract aC(I)I
.end method

.method protected abstract aD(I)Ljava/lang/String;
.end method

.method protected abstract aE(I)Ljava/lang/String;
.end method

.method protected getVirtualViewAt(FF)I
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_1

    cmpg-float v0, p2, v0

    if-ltz v0, :cond_1

    .line 58
    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    float-to-int p1, p1

    float-to-int p2, p2

    sget-object v1, Lcom/android/launcher3/accessibility/b;->Nc:[I

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/launcher3/CellLayout;->a(II[I)V

    .line 64
    sget-object p1, Lcom/android/launcher3/accessibility/b;->Nc:[I

    const/4 p2, 0x0

    aget p1, p1, p2

    sget-object p2, Lcom/android/launcher3/accessibility/b;->Nc:[I

    const/4 v0, 0x1

    aget p2, p2, v0

    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    mul-int p2, p2, v0

    add-int/2addr p1, p2

    .line 65
    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/b;->aC(I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/high16 p1, -0x80000000

    return p1
.end method

.method protected getVisibleVirtualViews(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v1

    mul-int v0, v0, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 81
    invoke-virtual {p0, v1}, Lcom/android/launcher3/accessibility/b;->aC(I)I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 82
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 99
    invoke-virtual {p0}, Lcom/android/launcher3/accessibility/b;->getFocusedVirtualView()I

    move-result p1

    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/launcher3/accessibility/b;->onPerformActionForVirtualView(IILandroid/os/Bundle;)Z

    return-void
.end method

.method protected onPerformActionForVirtualView(IILandroid/os/Bundle;)Z
    .locals 1

    const/16 p3, 0x10

    if-ne p2, p3, :cond_0

    const/high16 p2, -0x80000000

    if-eq p1, p2, :cond_0

    .line 90
    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/b;->aE(I)Ljava/lang/String;

    move-result-object p2

    .line 91
    iget-object p3, p0, Lcom/android/launcher3/accessibility/b;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v0, p0, Lcom/android/launcher3/accessibility/b;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-direct {p0, p1}, Lcom/android/launcher3/accessibility/b;->aF(I)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p3, v0, p1, p2}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Landroid/graphics/Rect;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onPopulateEventForVirtualView(ILandroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_0

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/accessibility/b;->mContext:Landroid/content/Context;

    sget v0, Lcom/android/launcher3/ba$q;->action_move_here:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityEvent;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    .line 106
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid virtual view id"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected onPopulateNodeForVirtualView(ILandroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;)V
    .locals 1

    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_0

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/b;->aD(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 118
    invoke-direct {p0, p1}, Lcom/android/launcher3/accessibility/b;->aF(I)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->setBoundsInParent(Landroid/graphics/Rect;)V

    const/16 p1, 0x10

    .line 120
    invoke-virtual {p2, p1}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V

    const/4 p1, 0x1

    .line 121
    invoke-virtual {p2, p1}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->setClickable(Z)V

    .line 122
    invoke-virtual {p2, p1}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->setFocusable(Z)V

    return-void

    .line 114
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid virtual view id"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
