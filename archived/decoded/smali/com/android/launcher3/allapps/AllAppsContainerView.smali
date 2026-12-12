.class public Lcom/android/launcher3/allapps/AllAppsContainerView;
.super Lcom/android/launcher3/BaseContainerView;
.source "AllAppsContainerView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/android/launcher3/l;
.implements Lcom/android/launcher3/w;


# instance fields
.field private final NW:Lcom/android/launcher3/allapps/e;

.field private final NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

.field private final NY:Landroid/support/v7/widget/LinearLayoutManager;

.field private NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

.field private Oa:Lcom/android/launcher3/allapps/g;

.field private Ob:Landroid/view/View;

.field private Oc:Landroid/text/SpannableStringBuilder;

.field private Od:I

.field private Oe:I

.field private Of:Ldef/gr;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 86
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 90
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/BaseContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 74
    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oc:Landroid/text/SpannableStringBuilder;

    .line 92
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 93
    new-instance p2, Lcom/android/launcher3/allapps/e;

    invoke-direct {p2, p1}, Lcom/android/launcher3/allapps/e;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    .line 94
    new-instance p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    iget-object p3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, p2, p3, v0, p0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/e;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    .line 95
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->getSpringAnimationHandler()Ldef/gr;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Of:Ldef/gr;

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/allapps/e;->g(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    .line 97
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->nQ()Landroid/support/v7/widget/GridLayoutManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NY:Landroid/support/v7/widget/LinearLayoutManager;

    .line 98
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oc:Landroid/text/SpannableStringBuilder;

    .line 100
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oc:Landroid/text/SpannableStringBuilder;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/AllAppsContainerView;)Lcom/android/launcher3/allapps/AllAppsRecyclerView;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    return-object p0
.end method


# virtual methods
.method protected a(IIII)V
    .locals 8

    .line 106
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getRevealView()Landroid/view/View;

    move-result-object v0

    new-instance v7, Landroid/graphics/drawable/InsetDrawable;

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->rm:Landroid/graphics/drawable/Drawable;

    move-object v1, v7

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    new-instance v7, Landroid/graphics/drawable/InsetDrawable;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getRevealView()Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->rm:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 2

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    .line 316
    iget-object p3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p3

    if-eq p1, p3, :cond_1

    instance-of p3, p1, Lcom/android/launcher3/DeleteDropTarget;

    if-nez p3, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_1

    .line 320
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x1

    const/16 v0, 0x1f4

    const/4 v1, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    .line 323
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lcom/android/launcher3/Launcher;->ae(Z)V

    if-nez p4, :cond_2

    .line 326
    iput-boolean p3, p2, Lcom/android/launcher3/m$a;->wq:Z

    :cond_2
    return-void
.end method

.method public b(Lcom/android/launcher3/az;)V
    .locals 4

    .line 140
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 142
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 143
    instance-of v3, v2, Lcom/android/launcher3/BubbleTextView;

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p1, :cond_0

    .line 144
    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    .line 145
    iget v3, p1, Lcom/android/launcher3/az;->level:I

    invoke-virtual {v2, v3}, Lcom/android/launcher3/BubbleTextView;->N(I)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public c(Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    .line 357
    new-instance v0, Lcom/android/launcher3/util/u;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 358
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 360
    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 361
    instance-of v4, v3, Lcom/android/launcher3/BubbleTextView;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/android/launcher3/aa;

    if-nez v4, :cond_0

    goto :goto_1

    .line 364
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 365
    invoke-virtual {v0, v4}, Lcom/android/launcher3/util/u;->v(Lcom/android/launcher3/aa;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 366
    check-cast v3, Lcom/android/launcher3/BubbleTextView;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/aa;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    invoke-interface {v0, p1}, Lcom/android/launcher3/allapps/g;->a(Landroid/view/KeyEvent;)V

    .line 267
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseContainerView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 310
    iget v1, v0, Lcom/android/launcher3/k;->wa:I

    int-to-float v1, v1

    iget v0, v0, Lcom/android/launcher3/k;->vy:I

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1
.end method

.method public getSearchUiManager()Lcom/android/launcher3/allapps/g;
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    return-object v0
.end method

.method public getSpringAnimationHandler()Ldef/gr;
    .locals 1

    .line 372
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Of:Ldef/gr;

    return-object v0
.end method

.method public getTouchDelegateTargetView()Landroid/view/View;
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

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

.method public k(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/e;->k(Ljava/util/List;)V

    .line 136
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    invoke-interface {p1}, Lcom/android/launcher3/allapps/g;->ot()V

    return-void
.end method

.method public l(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/e;->l(Ljava/util/List;)V

    .line 155
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    invoke-interface {p1}, Lcom/android/launcher3/allapps/g;->ot()V

    return-void
.end method

.method public o(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 164
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Ob:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x2

    .line 168
    new-array v0, v0, [I

    .line 169
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x0

    aput v2, v0, v3

    .line 170
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    aput p1, v0, v1

    .line 171
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 172
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getScrollBar()Lcom/android/launcher3/views/RecyclerViewFastScroller;

    move-result-object p1

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v2

    .line 171
    invoke-static {p1, v2, v0}, Lcom/android/launcher3/bf;->a(Landroid/view/View;Landroid/view/View;[I)V

    .line 174
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getScrollBar()Lcom/android/launcher3/views/RecyclerViewFastScroller;

    move-result-object p1

    aget v2, v0, v3

    aget v0, v0, v1

    invoke-virtual {p1, v2, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->C(II)Z

    move-result p1

    if-eqz p1, :cond_1

    return v3

    .line 180
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getCurrentScrollY()I

    move-result p1

    if-nez p1, :cond_2

    return v1

    :cond_2
    return v3
.end method

.method protected onFinishInflate()V
    .locals 4

    .line 197
    invoke-super {p0}, Lcom/android/launcher3/BaseContainerView;->onFinishInflate()V

    .line 201
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/android/launcher3/allapps/AllAppsContainerView$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/allapps/AllAppsContainerView$1;-><init>(Lcom/android/launcher3/allapps/AllAppsContainerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 211
    sget v0, Lcom/android/launcher3/ba$j;->apps_list_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 212
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setApps(Lcom/android/launcher3/allapps/e;)V

    .line 213
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NY:Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 214
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 215
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setHasFixedSize(Z)V

    .line 217
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 219
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Of:Ldef/gr;

    invoke-virtual {v0, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setSpringAnimationHandler(Ldef/gr;)V

    .line 222
    sget v0, Lcom/android/launcher3/ba$j;->search_container_all_apps:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Ob:Landroid/view/View;

    .line 223
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Ob:Landroid/view/View;

    check-cast v0, Lcom/android/launcher3/allapps/g;

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    .line 224
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-interface {v0, v2, v3}, Lcom/android/launcher3/allapps/g;->a(Lcom/android/launcher3/allapps/e;Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V

    .line 227
    new-instance v0, Ldef/gz;

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-direct {v0, v2}, Ldef/gz;-><init>(Landroid/view/View;)V

    .line 228
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 229
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->f(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    .line 230
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {v0}, Ldef/gz;->qY()Landroid/view/View$OnFocusChangeListener;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->a(Landroid/view/View$OnFocusChangeListener;)V

    .line 232
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getRevealView()Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 233
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 234
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 273
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    .line 274
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 276
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 277
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 280
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    .line 281
    new-instance v2, Lcom/android/launcher3/allapps/AllAppsContainerView$2;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView$2;-><init>(Lcom/android/launcher3/allapps/AllAppsContainerView;Landroid/view/View;Lcom/android/launcher3/dragndrop/b;)V

    invoke-virtual {v0, v2}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 293
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    new-instance v2, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v2}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    invoke-virtual {v0, p1, p0, v2}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    return v1

    :cond_3
    :goto_0
    return v1
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ia()V

    .line 252
    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Od:I

    iget-object v2, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numColumns:I

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oe:I

    iget-object v2, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v2, v2, Lcom/android/launcher3/y;->numColumns:I

    if-eq v1, v2, :cond_1

    .line 254
    :cond_0
    iget-object v1, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numColumns:I

    iput v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Od:I

    .line 255
    iget-object v1, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numColumns:I

    iput v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oe:I

    .line 257
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Od:I

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setNumAppsPerRow(Lcom/android/launcher3/k;I)V

    .line 258
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Od:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aK(I)V

    .line 259
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Od:I

    iget v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oe:I

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/allapps/e;->A(II)V

    .line 261
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/BaseContainerView;->onMeasure(II)V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->nR()V

    .line 192
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->Oa:Lcom/android/launcher3/allapps/g;

    invoke-interface {v0}, Lcom/android/launcher3/allapps/g;->reset()V

    return-void
.end method

.method public setApps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/e;->setApps(Ljava/util/List;)V

    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 6

    .line 337
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 338
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 339
    invoke-virtual {v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 340
    invoke-virtual {v4}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingRight()I

    move-result v4

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    .line 338
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setPadding(IIII)V

    .line 342
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 343
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 344
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 345
    iget v1, p1, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 346
    iget p1, p1, Landroid/graphics/Rect;->right:I

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 347
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 349
    :cond_0
    sget v0, Lcom/android/launcher3/ba$j;->nav_bar_bg:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 351
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 352
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    return-void
.end method

.method public setPredictedApps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;)V"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsContainerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/e;->setPredictedApps(Ljava/util/List;)V

    return-void
.end method
