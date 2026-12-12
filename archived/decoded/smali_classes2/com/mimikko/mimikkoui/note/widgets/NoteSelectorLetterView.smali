.class public Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;
.super Landroid/widget/FrameLayout;
.source "NoteSelectorLetterView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;,
        Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;
    }
.end annotation


# instance fields
.field cCE:Landroid/support/v7/widget/RecyclerView;

.field cCF:Landroid/support/v7/widget/RecyclerView;

.field cCG:Landroid/widget/TextView;

.field cCH:Landroid/widget/TextView;

.field cCI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field cCJ:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;

.field cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

.field cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

.field private cCM:Ldef/bav;

.field cCN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field

.field cCO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field

.field cCP:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;

.field ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

.field czX:Ldef/bat;

.field czd:Z

.field mInflater:Landroid/view/LayoutInflater;

.field private themeColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 58
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCI:Ljava/util/List;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    .line 60
    iput p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    .line 61
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czd:Z

    .line 62
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->mInflater:Landroid/view/LayoutInflater;

    .line 63
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cB(Landroid/content/Context;)V

    .line 64
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->eZ(Landroid/content/Context;)V

    .line 65
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->apS()V

    return-void
.end method

.method private apS()V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCG:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCH:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$NoteSelectorLetterView$HSa-gHHgtovNway3bKiIaSuryYQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$NoteSelectorLetterView$HSa-gHHgtovNway3bKiIaSuryYQ;-><init>(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$NoteSelectorLetterView$KM7Enn320wmXcBwVo6YX8iliizU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$NoteSelectorLetterView$KM7Enn320wmXcBwVo6YX8iliizU;-><init>(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method private c(Ldef/bav;)V
    .locals 4

    .line 155
    invoke-virtual {p1}, Ldef/bav;->aoq()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    invoke-virtual {v0}, Ldef/bav;->aoq()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 157
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    iget-object v3, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    iput-boolean v2, v1, Ldef/bav;->czx:Z

    goto :goto_0

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->notifyDataSetChanged()V

    goto/16 :goto_4

    .line 160
    :cond_1
    invoke-virtual {p1}, Ldef/bav;->aoq()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    invoke-virtual {v0}, Ldef/bav;->aoq()Z

    move-result v0

    if-nez v0, :cond_3

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 162
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    iget-object v3, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    iput-boolean v2, v1, Ldef/bav;->czx:Z

    goto :goto_1

    .line 164
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->notifyDataSetChanged()V

    goto :goto_4

    .line 166
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 167
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    iget-object v3, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    iput-boolean v2, v1, Ldef/bav;->czx:Z

    goto :goto_2

    .line 169
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->notifyDataSetChanged()V

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 172
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    iget-object v3, p1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    iput-boolean v2, v1, Ldef/bav;->czx:Z

    goto :goto_3

    .line 174
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->notifyDataSetChanged()V

    .line 176
    :goto_4
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 4

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Ldef/bbe$l;->layout_note_choose_letter:I

    const/4 v1, 0x0

    .line 72
    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 74
    sget v0, Ldef/bbe$i;->tv_note_letter_normal:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCG:Landroid/widget/TextView;

    .line 75
    sget v0, Ldef/bbe$i;->tv_note_letter_vip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCH:Landroid/widget/TextView;

    .line 76
    sget v0, Ldef/bbe$i;->vp_note_letter:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    .line 77
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->addView(Landroid/view/View;)V

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Ldef/bbe$l;->layout_note_letter_list:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    invoke-virtual {p1, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 80
    sget v0, Ldef/bbe$i;->rlv_note_letter_list:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCE:Landroid/support/v7/widget/RecyclerView;

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bbe$l;->layout_note_letter_list:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    invoke-virtual {v0, v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 83
    sget v1, Ldef/bbe$i;->rlv_note_letter_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCF:Landroid/support/v7/widget/RecyclerView;

    .line 85
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCI:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCI:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private eZ(Landroid/content/Context;)V
    .locals 5

    .line 90
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czX:Ldef/bat;

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setIsScrollable(Z)V

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCF:Landroid/support/v7/widget/RecyclerView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCE:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCF:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v2}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCE:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v2}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eQ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 100
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czX:Ldef/bat;

    invoke-virtual {v2, p1, v0}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czX:Ldef/bat;

    invoke-virtual {v0, p1}, Ldef/bat;->eO(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 103
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bav;

    .line 104
    iget-object v3, v2, Ldef/bav;->id:Ljava/lang/String;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    iget-object v4, v4, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    iput-boolean v3, v2, Ldef/bav;->czx:Z

    .line 105
    invoke-virtual {v2}, Ldef/bav;->aoq()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 106
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 108
    :cond_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 112
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    iget v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czd:Z

    invoke-direct {v0, v2, v3, v4}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;-><init>(Ljava/util/List;IZ)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    .line 113
    new-instance v0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    iget v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czd:Z

    invoke-direct {v0, v2, v3, v4}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;-><init>(Ljava/util/List;IZ)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    .line 114
    new-instance v0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCI:Ljava/util/List;

    invoke-direct {v0, p0, v2}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;-><init>(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCJ:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;

    .line 116
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czd:Z

    if-nez v0, :cond_2

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bbe$l;->layout_note_letter_vip_head:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    invoke-virtual {v0, v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 118
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->addHeaderView(Landroid/view/View;)I

    .line 121
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCF:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCE:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCJ:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    invoke-virtual {v0}, Ldef/bav;->aoq()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->eo(Z)V

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    invoke-virtual {v0}, Ldef/bav;->aoq()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCN:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czX:Ldef/bat;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    iget-object v3, v3, Ldef/bav;->id:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCF:Landroid/support/v7/widget/RecyclerView;

    if-lez p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {v0, p1}, Landroid/support/v7/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_3

    .line 131
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCO:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->czX:Ldef/bat;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    iget-object v3, v3, Ldef/bav;->id:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCE:Landroid/support/v7/widget/RecyclerView;

    if-lez p1, :cond_5

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    :goto_2
    invoke-virtual {v0, p1}, Landroid/support/v7/widget/RecyclerView;->scrollToPosition(I)V

    :goto_3
    return-void
.end method

.method private synthetic h(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 149
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCL:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bav;

    .line 150
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->c(Ldef/bav;)V

    return-void
.end method

.method private synthetic i(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 144
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCK:Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bav;

    .line 145
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->c(Ldef/bav;)V

    return-void
.end method

.method public static synthetic lambda$HSa-gHHgtovNway3bKiIaSuryYQ(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->i(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$KM7Enn320wmXcBwVo6YX8iliizU(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->h(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public eo(Z)V
    .locals 3

    .line 188
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$f;->textSizeSelectColor:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 189
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCH:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 190
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCG:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCH:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->themeColor:I

    :cond_2
    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 192
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->ciQ:Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public getSelectedLetter()Ldef/bav;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCM:Ldef/bav;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 197
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCP:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCP:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;

    sget v3, Ldef/bbe$i;->tv_note_letter_vip:I

    if-ne p1, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0, v3}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;->onChangedLetter(Z)V

    .line 202
    :cond_1
    sget v0, Ldef/bbe$i;->tv_note_letter_normal:I

    if-ne p1, v0, :cond_2

    .line 203
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->eo(Z)V

    goto :goto_1

    .line 204
    :cond_2
    sget v0, Ldef/bbe$i;->tv_note_letter_vip:I

    if-ne p1, v0, :cond_3

    .line 205
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->eo(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method public setLetterChangedListener(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->cCP:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;

    return-void
.end method
