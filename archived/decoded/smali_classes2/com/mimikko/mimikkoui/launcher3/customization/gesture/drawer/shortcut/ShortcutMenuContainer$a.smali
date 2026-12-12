.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;
.super Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;
.source "ShortcutMenuContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

.field cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

.field cqm:Z

.field cqn:J


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;)V
    .locals 0

    .line 639
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-direct {p0}, Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;-><init>()V

    .line 640
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    return-void
.end method


# virtual methods
.method public getMovementFlags(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;)I
    .locals 0

    .line 645
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 648
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x33

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 652
    :goto_0
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->makeMovementFlags(II)I

    move-result p1

    return p1
.end method

.method public isLongPressDragEnabled()Z
    .locals 1

    .line 715
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onMove(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/support/v7/widget/RecyclerView$ViewHolder;)Z
    .locals 5

    .line 657
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    .line 658
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p3

    .line 660
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    .line 661
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 666
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 669
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 670
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-ge p2, p3, :cond_2

    move v0, p2

    :goto_0
    if-ge v0, p3, :cond_3

    .line 674
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v1

    add-int/lit8 v3, v0, 0x1

    invoke-static {v1, v0, v3}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, p2

    :goto_1
    if-le v0, p3, :cond_3

    .line 678
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v1

    add-int/lit8 v3, v0, -0x1

    invoke-static {v1, v0, v3}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 681
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->aD(Ljava/util/List;)I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_5

    const-string p2, "ShortcutMenuContainer"

    const-string p3, "onMove: checkCountValid=false"

    .line 683
    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 685
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 686
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqn:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x1388

    cmp-long v3, p2, v0

    if-lez v3, :cond_4

    .line 687
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqn:J

    .line 688
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$q;->shortcut_menu_no_replace:I

    invoke-static {p1, p2}, Ldef/bht;->K(Landroid/content/Context;I)V

    :cond_4
    return v2

    .line 692
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object p1

    .line 693
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 694
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-ne v0, v1, :cond_6

    .line 696
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 697
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 698
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemRemoved(I)V

    goto :goto_2

    .line 701
    :cond_6
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v0

    if-nez v0, :cond_7

    .line 702
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqi:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ep(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 703
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    add-int/2addr v2, v3

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemInserted(I)V

    .line 708
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemMoved(II)V

    .line 709
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqm:Z

    return v3

    :cond_8
    :goto_3
    return v2

    :cond_9
    :goto_4
    return v2
.end method

.method public onSelectedChanged(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 725
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;->onSelectedChanged(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V

    const-string p1, "ShortcutMenuContainer"

    .line 726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSelectedChanged: actionState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDataChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqm:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 728
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqm:Z

    if-eqz p1, :cond_0

    .line 729
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cql:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->akJ()V

    const/4 p1, 0x0

    .line 730
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;->cqm:Z

    :cond_0
    return-void
.end method

.method public onSwiped(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    return-void
.end method
