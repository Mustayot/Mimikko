.class public Lcom/android/launcher3/accessibility/e;
.super Landroid/view/View$AccessibilityDelegate;
.source "OverviewAccessibilityDelegate.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
.end annotation


# static fields
.field private static final NA:I

.field private static final Nx:I

.field private static final Ny:I

.field private static final Nz:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    sget v0, Lcom/android/launcher3/ba$q;->accessibility_action_overview:I

    sput v0, Lcom/android/launcher3/accessibility/e;->Nx:I

    .line 39
    sget v0, Lcom/android/launcher3/ba$q;->wallpaper_button_text:I

    sput v0, Lcom/android/launcher3/accessibility/e;->Ny:I

    .line 40
    sget v0, Lcom/android/launcher3/ba$q;->widget_button_text:I

    sput v0, Lcom/android/launcher3/accessibility/e;->Nz:I

    .line 41
    sget v0, Lcom/android/launcher3/ba$q;->settings_button_text:I

    sput v0, Lcom/android/launcher3/accessibility/e;->NA:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 3

    .line 45
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 48
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v1, Lcom/android/launcher3/accessibility/e;->Nx:I

    sget v2, Lcom/android/launcher3/accessibility/e;->Nx:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 50
    invoke-static {p1}, Lcom/android/launcher3/bf;->ah(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v1, Lcom/android/launcher3/accessibility/e;->Ny:I

    sget v2, Lcom/android/launcher3/accessibility/e;->Ny:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 53
    :cond_0
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v1, Lcom/android/launcher3/accessibility/e;->Nz:I

    sget v2, Lcom/android/launcher3/accessibility/e;->Nz:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 54
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    sget v1, Lcom/android/launcher3/accessibility/e;->NA:I

    sget v2, Lcom/android/launcher3/accessibility/e;->NA:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 3

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 60
    sget v1, Lcom/android/launcher3/accessibility/e;->Nx:I

    const/4 v2, 0x1

    if-ne p2, v1, :cond_0

    .line 61
    invoke-virtual {v0, v2}, Lcom/android/launcher3/Launcher;->ad(Z)V

    return v2

    .line 63
    :cond_0
    sget v1, Lcom/android/launcher3/accessibility/e;->Ny:I

    if-ne p2, v1, :cond_1

    .line 64
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onClickWallpaperPicker(Landroid/view/View;)V

    return v2

    .line 66
    :cond_1
    sget v1, Lcom/android/launcher3/accessibility/e;->Nz:I

    if-ne p2, v1, :cond_2

    .line 67
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onClickAddWidgetButton(Landroid/view/View;)V

    return v2

    .line 69
    :cond_2
    sget v1, Lcom/android/launcher3/accessibility/e;->NA:I

    if-ne p2, v1, :cond_3

    .line 70
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onClickSettingsButton(Landroid/view/View;)V

    return v2

    .line 73
    :cond_3
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
