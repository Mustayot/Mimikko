.class public Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;
.super Landroid/widget/FrameLayout;
.source "AppsSearchContainerLayout.java"

# interfaces
.implements Lcom/android/launcher3/allapps/g;
.implements Lcom/android/launcher3/allapps/search/a$a;


# instance fields
.field private NW:Lcom/android/launcher3/allapps/e;

.field private NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

.field private NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

.field private final Oc:Landroid/text/SpannableStringBuilder;

.field private final QD:I

.field private final QE:Lcom/android/launcher3/allapps/search/a;

.field private QF:Lcom/android/launcher3/ExtendedEditText;

.field private QG:Landroid/view/View;

.field private QH:Lcom/android/launcher3/allapps/search/c;

.field private QI:Landroid/support/animation/SpringAnimation;

.field private final mMinHeight:I

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 76
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 82
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    .line 83
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->all_apps_search_bar_height:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->mMinHeight:I

    .line 84
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->all_apps_search_bar_field_height:I

    .line 85
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QD:I

    .line 86
    new-instance p1, Lcom/android/launcher3/allapps/search/a;

    invoke-direct {p1}, Lcom/android/launcher3/allapps/search/a;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    .line 88
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    .line 89
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 92
    new-instance p1, Landroid/support/animation/SpringAnimation;

    new-instance p2, Landroid/support/animation/FloatValueHolder;

    invoke-direct {p2}, Landroid/support/animation/FloatValueHolder;-><init>()V

    invoke-direct {p1, p2}, Landroid/support/animation/SpringAnimation;-><init>(Landroid/support/animation/FloatValueHolder;)V

    new-instance p2, Landroid/support/animation/SpringForce;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Landroid/support/animation/SpringForce;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/support/animation/SpringAnimation;->setSpring(Landroid/support/animation/SpringForce;)Landroid/support/animation/SpringAnimation;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QI:Landroid/support/animation/SpringAnimation;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->mMinHeight:I

    return p0
.end method

.method static synthetic c(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QD:I

    return p0
.end method

.method private oz()V
    .locals 1

    .line 209
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QH:Lcom/android/launcher3/allapps/search/c;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/search/c;->reset()V

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->nS()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/KeyEvent;)V
    .locals 3

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/search/a;->ox()Z

    move-result v0

    if-nez v0, :cond_1

    .line 164
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    .line 165
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    if-lez v0, :cond_0

    .line 167
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Character;->isSpaceChar(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 169
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    .line 170
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 169
    invoke-virtual {v0, p0, v1, v2, p1}, Landroid/text/method/TextKeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 171
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 172
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/search/a;->ow()V

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/allapps/e;Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V
    .locals 2

    .line 132
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NW:Lcom/android/launcher3/allapps/e;

    .line 133
    iput-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 134
    sget-boolean p2, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p2, :cond_0

    .line 135
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QH:Lcom/android/launcher3/allapps/search/c;

    invoke-virtual {p2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    .line 137
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NZ:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    iput-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    .line 138
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    new-instance v0, Lcom/android/launcher3/allapps/search/b;

    .line 139
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/e;->od()Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/android/launcher3/allapps/search/b;-><init>(Ljava/util/List;)V

    iget-object p1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QF:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    .line 138
    invoke-virtual {p2, v0, p1, v1, p0}, Lcom/android/launcher3/allapps/search/a;->a(Lcom/android/launcher3/allapps/search/d;Lcom/android/launcher3/ExtendedEditText;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/search/a$a;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/allapps/g$a;)V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    new-instance v1, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout$1;-><init>(Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;Lcom/android/launcher3/allapps/g$a;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Hotseat;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/discovery/b;Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/discovery/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 202
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/allapps/e;->a(Lcom/android/launcher3/discovery/b;Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;)V

    .line 204
    invoke-direct {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->oz()V

    :cond_0
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/util/b;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 181
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/allapps/e;->j(Ljava/util/ArrayList;)Z

    .line 182
    invoke-direct {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->oz()V

    .line 183
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NX:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aE(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getSpringForFling()Landroid/support/animation/SpringAnimation;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QI:Landroid/support/animation/SpringAnimation;

    return-object v0
.end method

.method protected onFinishInflate()V
    .locals 5

    .line 97
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 98
    sget v0, Lcom/android/launcher3/ba$j;->search_box_input:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ExtendedEditText;

    iput-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QF:Lcom/android/launcher3/ExtendedEditText;

    .line 99
    sget v0, Lcom/android/launcher3/ba$j;->search_divider:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QG:Landroid/view/View;

    .line 101
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 102
    new-instance v0, Lcom/android/launcher3/allapps/search/c;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QG:Landroid/view/View;

    invoke-direct {v0, v1}, Lcom/android/launcher3/allapps/search/c;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QH:Lcom/android/launcher3/allapps/search/c;

    .line 107
    new-instance v0, Landroid/text/SpannableString;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QF:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v2}, Lcom/android/launcher3/ExtendedEditText;->getHint()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 108
    new-instance v1, Lcom/android/launcher3/graphics/TintedDrawableSpan;

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_allapps_search:I

    invoke-direct {v1, v2, v3}, Lcom/android/launcher3/graphics/TintedDrawableSpan;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x22

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 110
    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QF:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    if-nez v1, :cond_1

    .line 115
    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QG:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 116
    iget v0, v0, Lcom/android/launcher3/k;->vo:I

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getInsets()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->mMinHeight:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 125
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public ot()V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/search/a;->ot()V

    return-void
.end method

.method public oy()V
    .locals 2

    .line 189
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->NW:Lcom/android/launcher3/allapps/e;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/e;->j(Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    invoke-direct {p0}, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->oz()V

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 195
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 196
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->Oc:Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 153
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QH:Lcom/android/launcher3/allapps/search/c;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/search/c;->reset()V

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/AppsSearchContainerLayout;->QE:Lcom/android/launcher3/allapps/search/a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/search/a;->reset()V

    return-void
.end method
