.class public Ldef/azj;
.super Ldef/azg;
.source "ServicePageProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AssistantViewProxy"


# instance fields
.field private ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

.field private ctI:Ldef/ayq;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 29
    invoke-direct {p0, p1}, Ldef/azg;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    .line 30
    const-class v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    iput-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    .line 32
    new-instance v0, Ldef/ayq;

    invoke-direct {v0}, Ldef/ayq;-><init>()V

    iput-object v0, p0, Ldef/azj;->ctI:Ldef/ayq;

    .line 33
    iget-object v0, p0, Ldef/azj;->ctI:Ldef/ayq;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-virtual {v0, p1}, Ldef/ayq;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V

    return-void
.end method


# virtual methods
.method public D(FF)V
    .locals 0

    return-void
.end method

.method public j(Lcom/android/launcher3/CellLayout;)V
    .locals 8

    .line 38
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    iget-object v1, p0, Ldef/azj;->mContext:Landroid/content/Context;

    invoke-interface {v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;->f(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v3

    if-nez v3, :cond_1

    const-string p1, "AssistantViewProxy"

    const-string v0, "can\'t create assistant widget view by invoke."

    .line 43
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 46
    :cond_1
    iget-object v0, p0, Ldef/azj;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, v1}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    .line 47
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->removeAllViews()V

    .line 48
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    .line 49
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v2

    .line 50
    new-instance v6, Lcom/android/launcher3/CellLayout$LayoutParams;

    invoke-direct {v6, v1, v1, v0, v2}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(IIII)V

    .line 51
    iput-boolean v1, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    .line 53
    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    .line 54
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->requestLayout()V

    .line 55
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->invalidate()V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 89
    iget-object v0, p0, Ldef/azj;->ctI:Ldef/ayq;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Ldef/azj;->ctI:Ldef/ayq;

    invoke-virtual {v0}, Ldef/ayq;->destroy()V

    .line 92
    :cond_0
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    if-eqz v0, :cond_1

    .line 93
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;->onDestroy()V

    :cond_1
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 77
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;->onPause()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Ldef/azj;->ctH:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServicePage;->onResume()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method
