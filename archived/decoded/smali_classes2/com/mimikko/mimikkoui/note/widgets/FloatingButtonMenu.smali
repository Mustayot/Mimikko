.class public Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;
.super Landroid/widget/LinearLayout;
.source "FloatingButtonMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;,
        Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$a;
    }
.end annotation


# static fields
.field private static final cCp:J = 0xc8L

.field private static final cCq:I = 0x1

.field private static final cCr:I = 0x2


# instance fields
.field private cCs:Landroid/support/design/widget/FloatingActionButton;

.field private cCt:Landroid/support/design/widget/FloatingActionButton;

.field private cCu:Landroid/support/design/widget/FloatingActionButton;

.field private cCv:Landroid/graphics/drawable/Drawable;

.field private cCw:Landroid/graphics/drawable/Drawable;

.field cCx:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;

.field private cCy:Z

.field private mAnimator:Landroid/animation/Animator;

.field private mMode:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 64
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private Qz()V
    .locals 1

    .line 78
    sget v0, Ldef/bbe$i;->fab_menu_note_visible:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/FloatingActionButton;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCs:Landroid/support/design/widget/FloatingActionButton;

    .line 79
    sget v0, Ldef/bbe$i;->fab_menu_note_gone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/FloatingActionButton;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    .line 80
    sget v0, Ldef/bbe$i;->fab_menu_add:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/FloatingActionButton;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCu:Landroid/support/design/widget/FloatingActionButton;

    return-void
.end method

.method private ZQ()V
    .locals 3

    .line 84
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/bbe$h;->ic_note_fab_menu_todo:I

    invoke-static {v0, v1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCv:Landroid/graphics/drawable/Drawable;

    .line 85
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/bbe$h;->ic_note_fab_menu_memo:I

    invoke-static {v0, v1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCw:Landroid/graphics/drawable/Drawable;

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCu:Landroid/support/design/widget/FloatingActionButton;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbe$h;->ic_note_fab_menu_add_dir:I

    invoke-static {v1, v2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 89
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eS(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setVisibility(I)V

    .line 93
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apO()V

    .line 94
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apN()V

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCs:Landroid/support/design/widget/FloatingActionButton;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$S1BYoTdhxYbwyE6xoXnqgViUo4U;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$S1BYoTdhxYbwyE6xoXnqgViUo4U;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$mehtxvhLh_GeRjlLZr39PNO0F7E;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$mehtxvhLh_GeRjlLZr39PNO0F7E;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCu:Landroid/support/design/widget/FloatingActionButton;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$sfPVMRuBiQ1creEMG2w_rOmsyvU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$sfPVMRuBiQ1creEMG2w_rOmsyvU;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private a(Landroid/view/View;ZLjava/lang/Runnable;)Landroid/animation/Animator;
    .locals 8
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 175
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    const/4 v0, 0x0

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz p2, :cond_2

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_1
    if-eqz p2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 180
    :goto_2
    sget-object v4, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v6, 0x2

    new-array v7, v6, [F

    int-to-float v2, v2

    aput v2, v7, v1

    int-to-float v0, v0

    const/4 v2, 0x1

    aput v0, v7, v2

    .line 181
    invoke-static {v4, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 183
    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v7, v6, [F

    aput v5, v7, v1

    aput v3, v7, v2

    .line 184
    invoke-static {v4, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    .line 186
    new-array v4, v6, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, v4, v1

    aput-object v3, v4, v2

    invoke-static {p1, v4}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 188
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 189
    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;ZLandroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method private synthetic aF(Landroid/view/View;)V
    .locals 1

    .line 109
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCx:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;

    if-eqz p1, :cond_0

    .line 110
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCx:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getCurrentCategory()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;->onCreateNote(I)V

    :cond_0
    return-void
.end method

.method private synthetic aG(Landroid/view/View;)V
    .locals 0

    .line 99
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 100
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->em(Z)V

    goto :goto_0

    .line 102
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apP()V

    :goto_0
    return-void
.end method

.method private apN()V
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCv:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCw:Landroid/graphics/drawable/Drawable;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private apO()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCs:Landroid/support/design/widget/FloatingActionButton;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCw:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCv:Landroid/graphics/drawable/Drawable;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 129
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    :goto_1
    invoke-static {v0, v1}, Ldef/bay;->z(Landroid/content/Context;I)V

    return-void
.end method

.method private apP()V
    .locals 3

    .line 134
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->bh()V

    .line 138
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apN()V

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    const/4 v1, 0x1

    new-instance v2, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$8yAxrxg409gxsdPj1D4XwnyuAD0;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$8yAxrxg409gxsdPj1D4XwnyuAD0;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->a(Landroid/view/View;ZLjava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic apR()V
    .locals 1

    const/4 v0, 0x1

    .line 140
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    return-void
.end method

.method private synthetic bJ(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 106
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->em(Z)V

    return-void
.end method

.method private bh()V
    .locals 1

    .line 164
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    return-void
.end method

.method private em(Z)V
    .locals 3

    .line 146
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->bh()V

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCt:Landroid/support/design/widget/FloatingActionButton;

    const/4 v1, 0x0

    new-instance v2, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$V5UgGXz6c5HX39DdeOIW7kIJILw;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$FloatingButtonMenu$V5UgGXz6c5HX39DdeOIW7kIJILw;-><init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;Z)V

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->a(Landroid/view/View;ZLjava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    .line 156
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic en(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCy:Z

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    .line 152
    iget v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mr(I)V

    return-void
.end method

.method private isRunning()Z
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static synthetic lambda$8yAxrxg409gxsdPj1D4XwnyuAD0(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apR()V

    return-void
.end method

.method public static synthetic lambda$S1BYoTdhxYbwyE6xoXnqgViUo4U(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->aG(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$V5UgGXz6c5HX39DdeOIW7kIJILw(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->en(Z)V

    return-void
.end method

.method public static synthetic lambda$mehtxvhLh_GeRjlLZr39PNO0F7E(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->bJ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$sfPVMRuBiQ1creEMG2w_rOmsyvU(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->aF(Landroid/view/View;)V

    return-void
.end method

.method private mr(I)V
    .locals 1

    .line 116
    iget v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    if-ne v0, p1, :cond_0

    return-void

    .line 119
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    .line 120
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apO()V

    return-void
.end method


# virtual methods
.method public apQ()V
    .locals 1

    const/4 v0, 0x1

    .line 160
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->em(Z)V

    return-void
.end method

.method public getCurrentCategory()I
    .locals 2

    .line 216
    iget v0, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 69
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 71
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->Qz()V

    .line 72
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->ZQ()V

    .line 73
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->ZR()V

    return-void
.end method

.method public setOnItemClickListener(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->cCx:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;

    return-void
.end method
