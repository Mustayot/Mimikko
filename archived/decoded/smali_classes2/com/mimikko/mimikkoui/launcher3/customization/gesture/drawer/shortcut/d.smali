.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;
.super Ldef/ayk;
.source "ShortcutMenuManager.java"

# interfaces
.implements Ldef/ayo;


# static fields
.field private static final TAG:Ljava/lang/String; = "ShortcutMenuManager"


# instance fields
.field private coV:Z

.field private cox:Z

.field private cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;


# direct methods
.method private constructor <init>(Z)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ldef/ayk;-><init>()V

    .line 29
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cox:Z

    return-void
.end method

.method public static alk()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->dR(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    move-result-object v0

    return-object v0
.end method

.method private all()V
    .locals 2

    .line 58
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ez(Landroid/content/Context;)Z

    move-result v0

    .line 59
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->afS()Z

    move-result v1

    if-eq v1, v0, :cond_0

    .line 60
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setIsShowAppLabel(Z)V

    :cond_0
    return-void
.end method

.method public static dR(Z)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;
    .locals 1

    .line 37
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public aZ(F)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Ldef/ayk;->aZ(F)V

    return-void
.end method

.method public agG()V
    .locals 0

    return-void
.end method

.method public akE()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public akp()Landroid/view/View;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    return-object v0
.end method

.method public akq()Z
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akM()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    if-eqz v0, :cond_1

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 48
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 49
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    .line 50
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setShortcutMenuManager(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;)V

    .line 51
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cox:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setEnabled(Z)V

    .line 52
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cox:Z

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setIsPreview(Z)V

    .line 53
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->all()V

    .line 54
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    return-object p1
.end method

.method public isShowing()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    .line 67
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public kR()Z
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->onBackPressed()Z

    move-result v0

    return v0

    .line 148
    :cond_0
    invoke-super {p0}, Ldef/ayk;->kR()Z

    move-result v0

    return v0
.end method

.method public ly(I)V
    .locals 3

    .line 102
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->coV:Z

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->kR()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 109
    :cond_1
    invoke-static {p1}, Ldef/ayj;->lt(I)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 112
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->lD(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 113
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v2, 0x30016

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 114
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->coV:Z

    :cond_3
    return-void
.end method

.method public n(IZ)V
    .locals 0

    if-nez p2, :cond_0

    const-string p1, "ShortcutMenuManager"

    const-string p2, "hidden not alreadyOnHome"

    .line 123
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 126
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->ly(I)V

    return-void
.end method

.method public onHidden()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 77
    invoke-super {p0}, Ldef/ayk;->onResume()V

    .line 78
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->all()V

    return-void
.end method

.method public show(I)V
    .locals 4

    .line 88
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const v3, 0x30018

    invoke-virtual {v0, v3, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 89
    invoke-super {p0, p1}, Ldef/ayk;->show(I)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->cqs:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-static {p1}, Ldef/ayj;->lt(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->lC(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 91
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->coV:Z

    :cond_0
    return-void
.end method

.method public z(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
