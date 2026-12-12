.class public Ldef/ayt;
.super Ljava/lang/Object;
.source "WorkspaceEventMonitor.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static crd:Ldef/ayt;


# instance fields
.field private cre:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Ldef/ayt;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ayt;->TAG:Ljava/lang/String;

    .line 19
    new-instance v0, Ldef/ayt;

    invoke-direct {v0}, Ldef/ayt;-><init>()V

    sput-object v0, Ldef/ayt;->crd:Ldef/ayt;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;)V
    .locals 0

    .line 82
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;->kq()V

    return-void
.end method

.method public static alD()Ldef/ayt;
    .locals 1

    .line 26
    sget-object v0, Ldef/ayt;->crd:Ldef/ayt;

    return-object v0
.end method

.method private b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;)V
    .locals 0

    .line 86
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;->kr()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 40
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    invoke-direct {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    .line 42
    iget-object p1, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 43
    sget-object p1, Ldef/ayt;->TAG:Ljava/lang/String;

    const-string p2, "this listener had been added."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 46
    :cond_1
    iget-object p1, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public alE()V
    .locals 2

    .line 64
    iget-object v0, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    .line 65
    invoke-direct {p0, v1}, Ldef/ayt;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public alF()V
    .locals 2

    .line 70
    iget-object v0, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    .line 71
    invoke-direct {p0, v1}, Ldef/ayt;->b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Landroid/view/MotionEvent;I)V
    .locals 1

    .line 76
    iget-object p2, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {p2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    .line 77
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;->B(Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    invoke-direct {v1, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public bw(II)V
    .locals 2

    .line 58
    iget-object v0, p0, Ldef/ayt;->cre:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    .line 59
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;->bv(II)V

    goto :goto_0

    :cond_0
    return-void
.end method
