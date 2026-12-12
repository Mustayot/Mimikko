.class public Lcom/android/launcher3/widget/WidgetsContainerView;
.super Lcom/android/launcher3/BaseContainerView;
.source "WidgetsContainerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/l;


# static fields
.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetsContainerView"


# instance fields
.field private apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

.field private apo:Lcom/android/launcher3/widget/h;

.field private apq:Landroid/widget/Toast;

.field pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/widget/WidgetsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/widget/WidgetsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 8

    .line 79
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/BaseContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 80
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 81
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p2

    .line 82
    new-instance p3, Lcom/android/launcher3/widget/h;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 83
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v3

    new-instance v4, Lcom/android/launcher3/compat/a;

    invoke-direct {v4, p1}, Lcom/android/launcher3/compat/a;-><init>(Landroid/content/Context;)V

    new-instance v7, Lcom/android/launcher3/widget/g;

    .line 84
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p2

    invoke-direct {v7, p2}, Lcom/android/launcher3/widget/g;-><init>(Lcom/android/launcher3/t;)V

    move-object v0, p3

    move-object v1, p1

    move-object v5, p0

    move-object v6, p0

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/widget/h;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Lcom/android/launcher3/bh;Lcom/android/launcher3/compat/a;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;Lcom/android/launcher3/widget/g;)V

    iput-object p3, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    .line 85
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {p1}, Lcom/android/launcher3/widget/h;->tC()V

    return-void
.end method

.method private V(Landroid/view/View;)Z
    .locals 3

    .line 171
    instance-of v0, p1, Lcom/android/launcher3/widget/WidgetCell;

    if-eqz v0, :cond_0

    .line 172
    check-cast p1, Lcom/android/launcher3/widget/WidgetCell;

    invoke-direct {p0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->a(Lcom/android/launcher3/widget/WidgetCell;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_0
    const-string v0, "WidgetsContainerView"

    .line 176
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected dragging view: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 182
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jP()V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method private a(Lcom/android/launcher3/widget/WidgetCell;)Z
    .locals 11

    .line 190
    sget v0, Lcom/android/launcher3/ba$j;->widget_preview:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/widget/WidgetCell;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetImageView;

    .line 194
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x2

    .line 198
    new-array v1, v1, [I

    .line 199
    iget-object v3, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;[I)F

    .line 201
    new-instance v4, Lcom/android/launcher3/widget/c;

    invoke-direct {v4, p1}, Lcom/android/launcher3/widget/c;-><init>(Landroid/view/View;)V

    .line 202
    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmapBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->getWidth()I

    move-result v7

    new-instance v8, Landroid/graphics/Point;

    aget p1, v1, v2

    const/4 v0, 0x1

    aget v1, v1, v0

    invoke-direct {v8, p1, v1}, Landroid/graphics/Point;-><init>(II)V

    new-instance v10, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v10}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    move-object v9, p0

    .line 201
    invoke-virtual/range {v4 .. v10}, Lcom/android/launcher3/widget/c;->a(Landroid/graphics/Rect;IILandroid/graphics/Point;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    return v0
.end method


# virtual methods
.method public U(Landroid/view/View;)Z
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 167
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->V(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/android/launcher3/util/u;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/u;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->f(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    const/4 p1, 0x5

    .line 272
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 2

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    .line 236
    iget-object p3, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p3

    if-eq p1, p3, :cond_1

    instance-of p3, p1, Lcom/android/launcher3/DeleteDropTarget;

    if-nez p3, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_1

    .line 240
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x1

    const/16 v0, 0x1f4

    const/4 v1, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    .line 243
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lcom/android/launcher3/Launcher;->ae(Z)V

    if-nez p4, :cond_2

    .line 246
    iput-boolean p3, p2, Lcom/android/launcher3/m$a;->wq:Z

    :cond_2
    return-void
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTouchDelegateTargetView()Landroid/view/View;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

    return-object v0
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0}, Lcom/android/launcher3/widget/h;->getItemCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nR()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jN()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 120
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    if-nez v0, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/widget/WidgetCell;

    if-nez p1, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->tB()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 98
    invoke-super {p0}, Lcom/android/launcher3/BaseContainerView;->onFinishInflate()V

    .line 99
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$j;->widgets_list_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetsRecyclerView;

    iput-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apn:Lcom/android/launcher3/widget/WidgetsRecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/WidgetsRecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jN()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 152
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->U(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public setWidgets(Lcom/android/launcher3/util/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/model/l;",
            "Lcom/android/launcher3/model/p;",
            ">;)V"
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apo:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->setWidgets(Lcom/android/launcher3/util/r;)V

    .line 256
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContentView()Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$j;->loader:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 258
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public tB()V
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apq:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apq:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 134
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_1

    .line 136
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->long_press_widget_to_add:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 137
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$q;->long_accessible_way_to_add:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 135
    invoke-static {v0, v1}, Lcom/android/launcher3/bf;->a(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetsContainerView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apq:Landroid/widget/Toast;

    .line 139
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetsContainerView;->apq:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method
