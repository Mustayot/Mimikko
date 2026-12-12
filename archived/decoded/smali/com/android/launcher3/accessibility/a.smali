.class public Lcom/android/launcher3/accessibility/a;
.super Ljava/lang/Object;
.source "AccessibleDragListenerAdapter.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;


# instance fields
.field private final Nb:I

.field private final mViewGroup:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/launcher3/accessibility/a;->mViewGroup:Landroid/view/ViewGroup;

    .line 43
    iput p2, p0, Lcom/android/launcher3/accessibility/a;->Nb:I

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    const/4 p1, 0x1

    .line 48
    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/a;->aC(Z)V

    return-void
.end method

.method protected aC(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 58
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/accessibility/a;->mViewGroup:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 59
    iget-object v1, p0, Lcom/android/launcher3/accessibility/a;->mViewGroup:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    invoke-virtual {p0, v1, p1}, Lcom/android/launcher3/accessibility/a;->c(Lcom/android/launcher3/CellLayout;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected final c(Lcom/android/launcher3/CellLayout;Z)V
    .locals 1

    .line 64
    iget v0, p0, Lcom/android/launcher3/accessibility/a;->Nb:I

    invoke-virtual {p1, p2, v0}, Lcom/android/launcher3/CellLayout;->d(ZI)V

    return-void
.end method

.method public hk()V
    .locals 1

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p0, v0}, Lcom/android/launcher3/accessibility/a;->aC(Z)V

    .line 54
    iget-object v0, p0, Lcom/android/launcher3/accessibility/a;->mViewGroup:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    return-void
.end method
