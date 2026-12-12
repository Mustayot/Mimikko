.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;
.super Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;
.source "ItemDragCallBack.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ItemDragCallBack"

.field private static final cwj:I = 0x1


# instance fields
.field private cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    return-void
.end method


# virtual methods
.method public getMovementFlags(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;)I
    .locals 0

    .line 28
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 29
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->anp()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 31
    :goto_0
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->makeMovementFlags(II)I

    move-result p1

    return p1
.end method

.method public onMove(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;Landroid/support/v7/widget/RecyclerView$ViewHolder;)Z
    .locals 6

    .line 36
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 37
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v1

    const-string v3, "ItemDragCallBack"

    .line 38
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fromPos = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " toPos = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    if-eqz v3, :cond_1

    .line 40
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->anp()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->getData()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v0, v2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 44
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    .line 45
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    .line 46
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p3

    .line 45
    invoke-virtual {p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyItemMoved(II)V

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {p1, v0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->onMoved(II)V

    return v1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onSwiped(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    return-void
.end method
