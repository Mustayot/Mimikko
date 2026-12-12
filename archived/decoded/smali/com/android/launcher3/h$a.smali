.class Lcom/android/launcher3/h$a;
.super Ljava/lang/Object;
.source "CheckLongPressHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic uE:Lcom/android/launcher3/h;


# direct methods
.method constructor <init>(Lcom/android/launcher3/h;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-boolean v0, v0, Lcom/android/launcher3/h;->uC:Z

    if-nez v0, :cond_1

    .line 38
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->uB:Landroid/view/View$OnLongClickListener;

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->uB:Landroid/view/View$OnLongClickListener;

    iget-object v1, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v1, v1, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    move-result v0

    goto :goto_0

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 44
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    iget-object v0, v0, Lcom/android/launcher3/h;->mView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 45
    iget-object v0, p0, Lcom/android/launcher3/h$a;->uE:Lcom/android/launcher3/h;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/launcher3/h;->uC:Z

    :cond_1
    return-void
.end method
