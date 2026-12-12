.class public Lcom/android/launcher3/accessibility/f;
.super Landroid/view/View$AccessibilityDelegate;
.source "OverviewScreenAccessibilityDelegate.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation


# static fields
.field private static final NB:I

.field private static final NC:I


# instance fields
.field private final Nm:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;",
            ">;"
        }
    .end annotation
.end field

.field private final zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    sget v0, Lcom/android/launcher3/ba$j;->action_move_screen_backwards:I

    sput v0, Lcom/android/launcher3/accessibility/f;->NB:I

    .line 38
    sget v0, Lcom/android/launcher3/ba$j;->action_move_screen_forwards:I

    sput v0, Lcom/android/launcher3/accessibility/f;->NC:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 6

    .line 43
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 40
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/accessibility/f;->Nm:Landroid/util/SparseArray;

    .line 44
    iput-object p1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    .line 46
    iget-object p1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 47
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v0

    .line 48
    iget-object v1, p0, Lcom/android/launcher3/accessibility/f;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/f;->NB:I

    new-instance v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v4, Lcom/android/launcher3/accessibility/f;->NB:I

    if-eqz v0, :cond_0

    sget v5, Lcom/android/launcher3/ba$q;->action_move_screen_right:I

    goto :goto_0

    :cond_0
    sget v5, Lcom/android/launcher3/ba$q;->action_move_screen_left:I

    .line 49
    :goto_0
    invoke-virtual {p1, v5}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 48
    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 51
    iget-object v1, p0, Lcom/android/launcher3/accessibility/f;->Nm:Landroid/util/SparseArray;

    sget v2, Lcom/android/launcher3/accessibility/f;->NC:I

    new-instance v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v4, Lcom/android/launcher3/accessibility/f;->NC:I

    if-eqz v0, :cond_1

    sget v0, Lcom/android/launcher3/ba$q;->action_move_screen_left:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/android/launcher3/ba$q;->action_move_screen_right:I

    .line 52
    :goto_1
    invoke-virtual {p1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {v3, v4, p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 51
    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private c(ILandroid/view/View;)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->lU()V

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/Workspace;->removeView(Landroid/view/View;)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p2, p1}, Lcom/android/launcher3/Workspace;->addView(Landroid/view/View;I)V

    .line 78
    iget-object p1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->lW()V

    .line 79
    iget-object p1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->screen_moved:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 81
    iget-object p1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nt()V

    const/16 p1, 0x40

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p2, p1, v0}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .line 87
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 89
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 90
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/f;->NC:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    if-le p1, v0, :cond_1

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/accessibility/f;->Nm:Landroid/util/SparseArray;

    sget v0, Lcom/android/launcher3/accessibility/f;->NB:I

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_1
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 2

    if-eqz p1, :cond_2

    const/16 v0, 0x40

    if-ne p2, v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 61
    iget-object v1, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    goto :goto_0

    .line 62
    :cond_0
    sget v0, Lcom/android/launcher3/accessibility/f;->NC:I

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    .line 63
    iget-object p2, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p2

    add-int/2addr p2, v1

    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/accessibility/f;->c(ILandroid/view/View;)V

    return v1

    .line 65
    :cond_1
    sget v0, Lcom/android/launcher3/accessibility/f;->NB:I

    if-ne p2, v0, :cond_2

    .line 66
    iget-object p2, p0, Lcom/android/launcher3/accessibility/f;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p2, v1

    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/accessibility/f;->c(ILandroid/view/View;)V

    return v1

    .line 71
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
