.class public Lcom/android/launcher3/DeleteDropTarget;
.super Lcom/android/launcher3/ButtonDropTarget;
.source "DeleteDropTarget.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/DeleteDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/ButtonDropTarget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    .line 92
    invoke-virtual {p0, p2, p1, v0}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    .line 96
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$q;->item_removed:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static b(Lcom/android/launcher3/aa;)Z
    .locals 1

    .line 55
    instance-of v0, p0, Lcom/android/launcher3/bb;

    if-nez v0, :cond_1

    instance-of v0, p0, Lcom/android/launcher3/af;

    if-nez v0, :cond_1

    instance-of p0, p0, Lcom/android/launcher3/q;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    .line 49
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/ButtonDropTarget;->a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V

    .line 50
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/DeleteDropTarget;->setTextBasedOnDragSource(Lcom/android/launcher3/l;)V

    return-void
.end method

.method protected a(Lcom/android/launcher3/l;Lcom/android/launcher3/aa;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public f(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 79
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 80
    iget-object v1, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v1, v1, Lcom/android/launcher3/Workspace;

    if-nez v1, :cond_0

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of p1, p1, Lcom/android/launcher3/folder/Folder;

    if-eqz p1, :cond_1

    .line 81
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/DeleteDropTarget;->pD:Lcom/android/launcher3/Launcher;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/android/launcher3/DeleteDropTarget;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 40
    invoke-super {p0}, Lcom/android/launcher3/ButtonDropTarget;->onFinishInflate()V

    .line 42
    invoke-virtual {p0}, Lcom/android/launcher3/DeleteDropTarget;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$f;->delete_target_hover_tint:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/DeleteDropTarget;->rX:I

    .line 44
    sget v0, Lcom/android/launcher3/ba$h;->ic_remove_shadow:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/DeleteDropTarget;->setDrawable(I)V

    return-void
.end method

.method public setTextBasedOnDragSource(Lcom/android/launcher3/l;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/android/launcher3/DeleteDropTarget;->mText:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 70
    invoke-virtual {p0}, Lcom/android/launcher3/DeleteDropTarget;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/launcher3/l;->iq()Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Lcom/android/launcher3/ba$q;->remove_drop_target_label:I

    goto :goto_0

    :cond_0
    const/high16 p1, 0x1040000

    :goto_0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/DeleteDropTarget;->mText:Ljava/lang/CharSequence;

    .line 73
    invoke-virtual {p0}, Lcom/android/launcher3/DeleteDropTarget;->requestLayout()V

    :cond_1
    return-void
.end method
