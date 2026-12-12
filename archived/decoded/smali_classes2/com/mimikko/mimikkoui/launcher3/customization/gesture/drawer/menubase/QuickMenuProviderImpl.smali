.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/QuickMenuProviderImpl;
.super Ljava/lang/Object;
.source "QuickMenuProviderImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/providers/IQuickMenuProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Landroid/view/View;Z)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    if-eqz v0, :cond_0

    .line 34
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setIsShowAppLabel(Z)V

    :cond_0
    return-void
.end method

.method public i(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 27
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->dR(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->dP(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    move-result-object p2

    .line 28
    :goto_0
    invoke-interface {p2, p1}, Ldef/ayo;->i(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
