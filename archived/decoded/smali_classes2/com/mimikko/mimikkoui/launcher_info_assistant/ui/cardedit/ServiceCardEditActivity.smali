.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "ServiceCardEditActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/serviceCard/edit"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServiceCardEditActivity"


# instance fields
.field private cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

.field cwk:Landroid/widget/TextView;

.field cwl:Landroid/support/v7/widget/RecyclerView;

.field cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

.field private cwn:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;"
        }
    .end annotation
.end field

.field private cwo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field

.field private cwp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    return-void
.end method

.method private Qz()V
    .locals 1

    .line 73
    sget v0, Ldef/bak$i;->rlv_service_card_edit:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwl:Landroid/support/v7/widget/RecyclerView;

    .line 74
    sget v0, Ldef/bak$i;->btn_service_card_confirm:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwk:Landroid/widget/TextView;

    return-void
.end method

.method private ZQ()V
    .locals 5

    .line 78
    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    .line 80
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->anx()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    const-string v0, "ServiceCardEditActivity"

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initData generateEditModels = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwl:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, p0, v3, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 86
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bak$l;->item_service_card_edit_head:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwl:Landroid/support/v7/widget/RecyclerView;

    .line 87
    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 88
    new-instance v1, Landroid/support/v7/widget/helper/ItemTouchHelper;

    new-instance v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-direct {v3, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;)V

    invoke-direct {v1, v3}, Landroid/support/v7/widget/helper/ItemTouchHelper;-><init>(Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;)V

    .line 89
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwl:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/helper/ItemTouchHelper;->attachToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 90
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {v1, v0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->addHeaderView(Landroid/view/View;I)I

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwl:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$9IyaK9AMDWR0WCpSVFRnmld0RpQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$9IyaK9AMDWR0WCpSVFRnmld0RpQ;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$A5TASzwztanlZqLzZ1Te5uMHqlM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$A5TASzwztanlZqLzZ1Te5uMHqlM;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwk:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$IOsX3KwqCRCr7gLBKiea_1wDMFM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/-$$Lambda$ServiceCardEditActivity$IOsX3KwqCRCr7gLBKiea_1wDMFM;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private anx()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anF()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwo:Ljava/util/List;

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anE()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwp:Ljava/util/List;

    const-string v0, "ServiceCardEditActivity"

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initData added model  = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwp:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " all models = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwo:Ljava/util/List;

    .line 140
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 139
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    sget v2, Ldef/bak$o;->service_card_edit_added_module:I

    const/16 v3, 0x10

    invoke-direct {v1, v2, v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwo:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 147
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwp:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 148
    new-instance v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    const/16 v4, 0x30

    invoke-direct {v3, v2, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;I)V

    .line 149
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    iget v5, v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-virtual {v4, v5}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z

    move-result v4

    iput-boolean v4, v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    .line 150
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 155
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    sget v3, Ldef/bak$o;->service_card_edit_can_add_module:I

    const/16 v4, 0x20

    invoke-direct {v2, v3, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 158
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    new-instance v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    const/16 v4, 0x40

    invoke-direct {v3, v1, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;I)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    return-object v0
.end method

.method private any()V
    .locals 4

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 165
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 166
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ans()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 167
    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 170
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->bc(Ljava/util/List;)V

    return-void
.end method

.method private synthetic bA(II)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 99
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->any()V

    return-void
.end method

.method private synthetic bz(Landroid/view/View;)V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->finish()V

    return-void
.end method

.method private synthetic g(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 94
    invoke-direct {p0, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->lX(I)V

    return-void
.end method

.method private lX(I)V
    .locals 4

    const-string v0, "ServiceCardEditActivity"

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onItemChildClick position = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 109
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->anu()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 114
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 115
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ans()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 116
    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 120
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ans()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 121
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 123
    :cond_3
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwm:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->bc(Ljava/util/List;)V

    .line 126
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->anx()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    .line 127
    new-instance p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->getData()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    .line 129
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->getHeaderLayoutCount()I

    move-result v2

    invoke-direct {p1, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;-><init>(Ljava/util/List;Ljava/util/List;I)V

    const/4 v0, 0x1

    .line 127
    invoke-static {p1, v0}, Landroid/support/v7/util/DiffUtil;->calculateDiff(Landroid/support/v7/util/DiffUtil$Callback;Z)Landroid/support/v7/util/DiffUtil$DiffResult;

    move-result-object p1

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/util/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 132
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwi:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->cwn:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->setData(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$9IyaK9AMDWR0WCpSVFRnmld0RpQ(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->g(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$A5TASzwztanlZqLzZ1Te5uMHqlM(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->bA(II)V

    return-void
.end method

.method public static synthetic lambda$IOsX3KwqCRCr7gLBKiea_1wDMFM(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->bz(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected anw()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 53
    sget v0, Ldef/bak$l;->activity_service_card_edit:I

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 63
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 64
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 65
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 67
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->Qz()V

    .line 69
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity;->ZQ()V

    return-void
.end method
