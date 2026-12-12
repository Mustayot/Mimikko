.class public Ldef/ays;
.super Ljava/lang/Object;
.source "CellLayoutHoldAreaMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ays$a;
    }
.end annotation


# instance fields
.field private clB:I

.field private cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

.field private cqZ:Ldef/ays$a;

.field private cra:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation
.end field

.field private workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ldef/ays;->cra:Ljava/util/ArrayList;

    .line 43
    new-instance v0, Ldef/ays$1;

    invoke-direct {v0, p0}, Ldef/ays$1;-><init>(Ldef/ays;)V

    iput-object v0, p0, Ldef/ays;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    return-void
.end method

.method static synthetic a(Ldef/ays;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Ldef/ays;->lH(I)V

    return-void
.end method

.method private aK(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 88
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 91
    :cond_0
    iget-object v0, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    invoke-interface {v0, p1}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 92
    iget-object p1, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-interface {p1, v0}, Ldef/ays$a;->bb(F)V

    goto :goto_0

    .line 94
    :cond_1
    iget-object p1, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ldef/ays$a;->bb(F)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private h(Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;I)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 105
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 108
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    const/4 v1, 0x1

    .line 109
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 113
    iget v1, p0, Ldef/ays;->clB:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v1

    iget v2, p0, Ldef/ays;->clB:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    int-to-float v2, p2

    sub-float/2addr v1, v2

    .line 114
    iget v2, p0, Ldef/ays;->clB:I

    add-int/2addr p2, v2

    int-to-float p2, p2

    iget v2, p0, Ldef/ays;->clB:I

    invoke-virtual {p1, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    sub-float/2addr p2, v2

    .line 117
    iget-object v2, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {v2, v0}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    add-float/2addr v1, v2

    .line 118
    iget-object v0, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {v0, p1}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    add-float/2addr v1, p2

    .line 120
    iget p1, p0, Ldef/ays;->clB:I

    int-to-float p1, p1

    div-float/2addr v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    .line 121
    invoke-static {v1, v2, p1}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    .line 122
    iget-object p2, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {p2, p1}, Ldef/ays$a;->bb(F)V

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private i(Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/CellLayout;",
            ">;I)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 133
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    .line 136
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    const/4 v1, 0x1

    .line 137
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    const/4 v2, 0x2

    .line 138
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 142
    iget v2, p0, Ldef/ays;->clB:I

    invoke-virtual {v0, v2}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v2

    iget v3, p0, Ldef/ays;->clB:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    int-to-float v3, p2

    sub-float/2addr v2, v3

    .line 143
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    .line 144
    iget v4, p0, Ldef/ays;->clB:I

    add-int/2addr p2, v4

    int-to-float p2, p2

    iget v4, p0, Ldef/ays;->clB:I

    invoke-virtual {p1, v4}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result v4

    sub-float/2addr p2, v4

    .line 147
    iget-object v4, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {v4, v0}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    add-float/2addr v2, v4

    .line 148
    iget-object v0, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {v0, v1}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    add-float/2addr v2, v3

    .line 149
    iget-object v0, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {v0, p1}, Ldef/ays$a;->h(Lcom/android/launcher3/CellLayout;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    :goto_2
    add-float/2addr v2, p2

    .line 151
    iget p1, p0, Ldef/ays;->clB:I

    int-to-float p1, p1

    div-float/2addr v2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    .line 152
    invoke-static {v2, v4, p1}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    .line 153
    iget-object p2, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    invoke-interface {p2, p1}, Ldef/ays$a;->bb(F)V

    return-void

    :cond_4
    :goto_3
    return-void
.end method

.method private lH(I)V
    .locals 3

    .line 64
    iget-object v0, p0, Ldef/ays;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getWorkspacePresenter()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    move-result-object v0

    iget-object v1, p0, Ldef/ays;->cra:Ljava/util/ArrayList;

    .line 65
    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->e(ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 66
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 69
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 71
    invoke-direct {p0, v0}, Ldef/ays;->aK(Ljava/util/List;)V

    goto :goto_0

    .line 72
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 74
    invoke-direct {p0, v0, p1}, Ldef/ays;->h(Ljava/util/List;I)V

    goto :goto_0

    .line 75
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 77
    invoke-direct {p0, v0, p1}, Ldef/ays;->i(Ljava/util/List;I)V

    .line 79
    :cond_3
    :goto_0
    iget-object p1, p0, Ldef/ays;->cra:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;Ldef/ays$a;)V
    .locals 1

    .line 33
    iput-object p1, p0, Ldef/ays;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    .line 34
    iput-object p2, p0, Ldef/ays;->cqZ:Ldef/ays$a;

    .line 35
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Ldef/ays;->clB:I

    .line 36
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object p1

    iget-object p2, p0, Ldef/ays;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Ldef/ayt;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    return-void
.end method

.method public alC()V
    .locals 3

    .line 40
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object v0

    iget-object v1, p0, Ldef/ays;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/ayt;->b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    return-void
.end method
