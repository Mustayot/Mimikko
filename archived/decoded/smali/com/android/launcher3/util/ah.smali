.class public Lcom/android/launcher3/util/ah;
.super Ljava/lang/Object;
.source "ViewOnDrawExecutor.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnDrawListener;
.implements Ljava/lang/Runnable;
.implements Ljava/util/concurrent/Executor;


# instance fields
.field private anJ:Landroid/view/View;

.field private anK:Z

.field private anL:Z

.field private anM:Z

.field private anN:Z

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/util/ah;->mTasks:Ljava/util/ArrayList;

    .line 48
    iput-object p1, p0, Lcom/android/launcher3/util/ah;->mExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method private te()V
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anK:Z

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->mTasks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 p1, 0xa

    .line 71
    invoke-static {p1}, Lcom/android/launcher3/LauncherModel;->ae(I)V

    return-void
.end method

.method public j(Lcom/android/launcher3/Launcher;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/launcher3/util/ah;->pD:Lcom/android/launcher3/Launcher;

    .line 53
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    .line 54
    iget-object p1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    if-nez p1, :cond_0

    return-void

    .line 57
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 59
    invoke-direct {p0}, Lcom/android/launcher3/util/ah;->te()V

    return-void
.end method

.method public onDraw()V
    .locals 1

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Lcom/android/launcher3/util/ah;->anN:Z

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/android/launcher3/util/ah;->te()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public run()V
    .locals 3

    .line 105
    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anM:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anN:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anK:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Lcom/android/launcher3/util/ah;->anL:Z

    .line 107
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->mTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 108
    iget-object v2, p0, Lcom/android/launcher3/util/ah;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/util/ah;->th()V

    :cond_1
    return-void
.end method

.method public tf()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anL:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/util/ah;->anK:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public tg()V
    .locals 1

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/android/launcher3/util/ah;->anM:Z

    .line 97
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public th()V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/android/launcher3/util/ah;->mTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x1

    .line 116
    iput-boolean v0, p0, Lcom/android/launcher3/util/ah;->anK:Z

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Lcom/android/launcher3/util/ah;->anL:Z

    .line 118
    iget-object v1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 119
    iget-object v1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 120
    iget-object v1, p0, Lcom/android/launcher3/util/ah;->anJ:Landroid/view/View;

    invoke-virtual {v1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 122
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/util/ah;->pD:Lcom/android/launcher3/Launcher;

    if-eqz v1, :cond_1

    .line 123
    iget-object v1, p0, Lcom/android/launcher3/util/ah;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, p0}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/util/ah;)V

    .line 125
    :cond_1
    invoke-static {v0}, Lcom/android/launcher3/LauncherModel;->ae(I)V

    return-void
.end method
