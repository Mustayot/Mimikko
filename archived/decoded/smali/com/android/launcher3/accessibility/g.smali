.class public Lcom/android/launcher3/accessibility/g;
.super Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;
.source "ShortcutMenuAccessibilityDelegate.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation


# static fields
.field private static final ND:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    sget v0, Lcom/android/launcher3/ba$j;->action_dismiss_notification:I

    sput v0, Lcom/android/launcher3/accessibility/g;->ND:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 5

    .line 46
    invoke-direct {p0, p1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 47
    iget-object v0, p0, Lcom/android/launcher3/accessibility/g;->Nm:Landroid/util/SparseArray;

    sget v1, Lcom/android/launcher3/accessibility/g;->ND:I

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v3, Lcom/android/launcher3/accessibility/g;->ND:I

    sget v4, Lcom/android/launcher3/ba$q;->action_dismiss_notification:I

    .line 48
    invoke-virtual {p1, v4}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 47
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;Z)V
    .locals 0

    .line 53
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-eqz p3, :cond_0

    .line 54
    iget-object p1, p0, Lcom/android/launcher3/accessibility/g;->Nm:Landroid/util/SparseArray;

    sget p3, Lcom/android/launcher3/accessibility/g;->Ni:I

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    .line 55
    :cond_0
    instance-of p3, p1, Lcom/android/launcher3/notification/NotificationMainView;

    if-eqz p3, :cond_1

    .line 56
    check-cast p1, Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationMainView;->rV()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 57
    iget-object p1, p0, Lcom/android/launcher3/accessibility/g;->Nm:Landroid/util/SparseArray;

    sget p3, Lcom/android/launcher3/accessibility/g;->ND:I

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z
    .locals 8

    .line 64
    sget v0, Lcom/android/launcher3/accessibility/g;->Ni:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p3, v0, :cond_2

    .line 65
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-nez p3, :cond_0

    return v2

    .line 68
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getFinalInfo()Lcom/android/launcher3/bb;

    move-result-object v4

    const/4 p1, 0x2

    .line 69
    new-array v7, p1, [I

    .line 70
    invoke-virtual {p0, p2, v7}, Lcom/android/launcher3/accessibility/g;->a(Lcom/android/launcher3/aa;[I)J

    move-result-wide v5

    .line 71
    new-instance p1, Lcom/android/launcher3/accessibility/g$1;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/launcher3/accessibility/g$1;-><init>(Lcom/android/launcher3/accessibility/g;Lcom/android/launcher3/bb;J[I)V

    .line 85
    iget-object p2, p0, Lcom/android/launcher3/accessibility/g;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2, v1, p1}, Lcom/android/launcher3/Launcher;->a(ZLjava/lang/Runnable;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 86
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return v1

    .line 89
    :cond_2
    sget p2, Lcom/android/launcher3/accessibility/g;->ND:I

    if-ne p3, p2, :cond_4

    .line 90
    instance-of p2, p1, Lcom/android/launcher3/notification/NotificationMainView;

    if-nez p2, :cond_3

    return v2

    .line 93
    :cond_3
    check-cast p1, Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {p1}, Lcom/android/launcher3/notification/NotificationMainView;->rW()V

    .line 94
    sget p1, Lcom/android/launcher3/ba$q;->notification_dismissed:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/accessibility/g;->aH(I)V

    return v1

    :cond_4
    return v2
.end method
