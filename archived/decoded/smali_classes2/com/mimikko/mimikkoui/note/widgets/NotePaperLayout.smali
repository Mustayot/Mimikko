.class public Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;
.super Landroid/widget/FrameLayout;
.source "NotePaperLayout.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private cCB:Landroid/support/v7/widget/RecyclerView;

.field private cCC:Lcom/mimikko/mimikkoui/note/adapter/a;

.field private cCD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->TAG:Ljava/lang/String;

    .line 32
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCD:Ljava/util/List;

    .line 45
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private c(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 58
    sget v0, Ldef/bbe$i;->rlv_note_paper:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCB:Landroid/support/v7/widget/RecyclerView;

    .line 59
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCB:Landroid/support/v7/widget/RecyclerView;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 60
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCB:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCB:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v0}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCD:Ljava/util/List;

    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bat;->eO(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 63
    new-instance p1, Lcom/mimikko/mimikkoui/note/adapter/a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCD:Ljava/util/List;

    invoke-direct {p1, p2, v0}, Lcom/mimikko/mimikkoui/note/adapter/a;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCC:Lcom/mimikko/mimikkoui/note/adapter/a;

    .line 64
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCB:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCC:Lcom/mimikko/mimikkoui/note/adapter/a;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 3

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbe$l;->layout_note_papers:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->c(Landroid/content/Context;Landroid/view/View;)V

    .line 54
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setOnPaperClickListener(Lcom/mimikko/mimikkoui/note/adapter/a$b;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCC:Lcom/mimikko/mimikkoui/note/adapter/a;

    if-nez v0, :cond_0

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->TAG:Ljava/lang/String;

    const-string v0, " mNotePaperAdapter is null "

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NotePaperLayout;->cCC:Lcom/mimikko/mimikkoui/note/adapter/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/adapter/a;->setOnPaperClickListener(Lcom/mimikko/mimikkoui/note/adapter/a$b;)V

    return-void
.end method
