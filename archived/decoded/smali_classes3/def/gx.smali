.class public Ldef/gx;
.super Ljava/lang/Object;
.source "CustomActionsPopup.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field private final Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

.field private final abL:Landroid/view/View;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Landroid/view/View;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Ldef/gx;->pD:Lcom/android/launcher3/Launcher;

    .line 49
    iput-object p2, p0, Ldef/gx;->abL:Landroid/view/View;

    .line 50
    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 52
    invoke-virtual {p2}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    iput-object p1, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    iput-object p1, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    :goto_0
    return-void
.end method

.method private getActionList()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Ldef/gx;->abL:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/gx;->abL:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/aa;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    if-nez v0, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 64
    iget-object v1, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v2, p0, Ldef/gx;->abL:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 66
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getActionList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    .line 69
    :cond_1
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 71
    :goto_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-object v1

    .line 60
    :cond_2
    :goto_1
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 97
    iget-object v0, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/gx;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    iget-object v1, p0, Ldef/gx;->abL:Landroid/view/View;

    iget-object v2, p0, Ldef/gx;->abL:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public qT()Z
    .locals 1

    .line 76
    invoke-direct {p0}, Ldef/gx;->getActionList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public qU()Z
    .locals 6

    .line 80
    invoke-direct {p0}, Ldef/gx;->getActionList()Ljava/util/List;

    move-result-object v0

    .line 81
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 85
    :cond_0
    new-instance v1, Landroid/widget/PopupMenu;

    iget-object v3, p0, Ldef/gx;->pD:Lcom/android/launcher3/Launcher;

    iget-object v4, p0, Ldef/gx;->abL:Landroid/view/View;

    invoke-direct {v1, v3, v4}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 86
    invoke-virtual {v1, p0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 87
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v3

    .line 88
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 89
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v5

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v3, v2, v5, v2, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    goto :goto_0

    .line 91
    :cond_1
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->show()V

    const/4 v0, 0x1

    return v0
.end method
