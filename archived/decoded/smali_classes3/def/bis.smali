.class public abstract Ldef/bis;
.super Landroid/support/v4/app/Fragment;
.source "PreferenceFragmentCompat.java"

# interfaces
.implements Ldef/bir$b;


# static fields
.field private static final TAG:Ljava/lang/String; = "PreferenceFragment"


# instance fields
.field private cWU:Landroid/view/View;

.field private cWX:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bit;",
            ">;"
        }
    .end annotation
.end field

.field public cWY:Landroid/support/v7/widget/RecyclerView;

.field private cWZ:Ldef/bir;

.field private cXa:Z

.field private cXb:Z

.field private cvG:I

.field protected mContext:Landroid/content/Context;

.field private mHeaderView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Ldef/bis;->cXa:Z

    .line 38
    iput-boolean v0, p0, Ldef/bis;->cXb:Z

    return-void
.end method

.method private a(Landroid/content/Intent;Landroid/os/Bundle;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 196
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ldef/bis;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_0

    .line 198
    :cond_0
    invoke-virtual {p0, p1}, Ldef/bis;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p2, "PreferenceFragment"

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startActivitySafe error intent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private afM()V
    .locals 4

    .line 229
    iget-object v0, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bio;

    invoke-virtual {p0}, Ldef/bis;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/bic$g;->preference_header_item_space:I

    .line 230
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bio;-><init>(I)V

    .line 229
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 231
    iget-boolean v0, p0, Ldef/bis;->cXa:Z

    if-eqz v0, :cond_0

    .line 232
    new-instance v0, Ldef/bin;

    invoke-direct {v0}, Ldef/bin;-><init>()V

    .line 233
    invoke-virtual {p0}, Ldef/bis;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget v2, Ldef/bic$h;->preference_divider:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bin;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 234
    iget-object v1, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    :cond_0
    return-void
.end method

.method private auO()V
    .locals 0

    .line 118
    invoke-virtual {p0}, Ldef/bis;->abU()V

    .line 119
    invoke-virtual {p0}, Ldef/bis;->auN()V

    return-void
.end method


# virtual methods
.method protected varargs a([Ldef/bit;)V
    .locals 3
    .param p1    # [Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 163
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 164
    invoke-virtual {p0, v2}, Ldef/bis;->c(Ldef/bit;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    return p1
.end method

.method protected abstract abU()V
.end method

.method protected afc()V
    .locals 0

    return-void
.end method

.method public auM()Landroid/content/Context;
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/bis;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method auN()V
    .locals 3

    .line 106
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bit;

    .line 110
    iget-boolean v2, p0, Ldef/bis;->cXb:Z

    invoke-virtual {v1, v2}, Ldef/bit;->eN(Z)V

    .line 111
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Ldef/bit;->setTintColor(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected auP()Ldef/bir;
    .locals 3

    .line 123
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-nez v0, :cond_0

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    .line 126
    :cond_0
    invoke-direct {p0}, Ldef/bis;->auO()V

    .line 127
    new-instance v0, Ldef/bir;

    invoke-virtual {p0}, Ldef/bis;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Ldef/bir;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-object v0
.end method

.method public auQ()V
    .locals 1

    .line 131
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method protected final auR()Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bit;",
            ">;"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 259
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method protected final b(Ldef/bit;)V
    .locals 1
    .param p1    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 99
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected c(Ldef/bit;)V
    .locals 1
    .param p1    # Ldef/bit;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 169
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 172
    invoke-virtual {p0, p1}, Ldef/bis;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method protected final ce(Landroid/view/View;)V
    .locals 1

    .line 239
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    if-eqz v0, :cond_0

    .line 240
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0, p1}, Ldef/bir;->ce(Landroid/view/View;)V

    goto :goto_0

    .line 242
    :cond_0
    iput-object p1, p0, Ldef/bis;->mHeaderView:Landroid/view/View;

    :goto_0
    return-void
.end method

.method public final cf(Landroid/view/View;)V
    .locals 1

    .line 247
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    if-eqz v0, :cond_0

    .line 248
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0, p1}, Ldef/bir;->cf(Landroid/view/View;)V

    goto :goto_0

    .line 250
    :cond_0
    iput-object p1, p0, Ldef/bis;->cWU:Landroid/view/View;

    :goto_0
    return-void
.end method

.method public eN(Z)V
    .locals 1

    .line 218
    iget-boolean v0, p0, Ldef/bis;->cXb:Z

    if-eq v0, p1, :cond_0

    .line 219
    iput-boolean p1, p0, Ldef/bis;->cXb:Z

    .line 220
    invoke-virtual {p0}, Ldef/bis;->auN()V

    :cond_0
    return-void
.end method

.method public eO(Z)V
    .locals 0

    .line 225
    iput-boolean p1, p0, Ldef/bis;->cXa:Z

    return-void
.end method

.method protected getLayoutId()I
    .locals 1
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation

    .line 57
    sget v0, Ldef/bic$l;->preference_list_fragment:I

    return v0
.end method

.method protected h(Landroid/view/ViewGroup;)V
    .locals 0

    .line 91
    invoke-virtual {p0}, Ldef/bis;->afc()V

    return-void
.end method

.method protected notifyDataSetChanged()V
    .locals 1

    .line 137
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    if-eqz v0, :cond_0

    .line 138
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0}, Ldef/bir;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method protected notifyItemChanged(I)V
    .locals 1

    .line 143
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    if-eqz v0, :cond_1

    .line 144
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0}, Ldef/bir;->auL()Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 147
    :cond_0
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0, p1}, Ldef/bir;->notifyItemChanged(I)V

    :cond_1
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 48
    iput-object p1, p0, Ldef/bis;->mContext:Landroid/content/Context;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 63
    invoke-virtual {p0}, Ldef/bis;->getLayoutId()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;I)V
    .locals 2

    .line 180
    iget-object v0, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {v0, p2}, Ldef/bir;->og(I)Ldef/bit;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "PreferenceFragment"

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onItemClick error position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 186
    :cond_0
    invoke-virtual {v0}, Ldef/bit;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ldef/bit;->auI()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0, p1, v0, p2}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 187
    iget-object p1, v0, Ldef/bit;->intent:Landroid/content/Intent;

    if-eqz p1, :cond_1

    iget-object p1, v0, Ldef/bit;->cXe:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 188
    iget-object p1, v0, Ldef/bit;->intent:Landroid/content/Intent;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ldef/bis;->a(Landroid/content/Intent;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 68
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 69
    sget p2, Ldef/bic$i;->list:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    .line 71
    iget-object p2, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 72
    iget-object p1, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p0, p1}, Ldef/bis;->h(Landroid/view/ViewGroup;)V

    .line 73
    iget-object p1, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getItemAnimator()Landroid/support/v7/widget/RecyclerView$ItemAnimator;

    move-result-object p1

    instance-of p1, p1, Landroid/support/v7/widget/SimpleItemAnimator;

    if-eqz p1, :cond_0

    .line 74
    iget-object p1, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getItemAnimator()Landroid/support/v7/widget/RecyclerView$ItemAnimator;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/SimpleItemAnimator;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/SimpleItemAnimator;->setSupportsChangeAnimations(Z)V

    .line 76
    :cond_0
    invoke-virtual {p0}, Ldef/bis;->auP()Ldef/bir;

    move-result-object p1

    iput-object p1, p0, Ldef/bis;->cWZ:Ldef/bir;

    .line 77
    iget-object p1, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {p1, p0}, Ldef/bir;->a(Ldef/bir$b;)V

    .line 78
    iget-object p1, p0, Ldef/bis;->cWY:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Ldef/bis;->cWZ:Ldef/bir;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 79
    invoke-direct {p0}, Ldef/bis;->afM()V

    .line 80
    iget-object p1, p0, Ldef/bis;->mHeaderView:Landroid/view/View;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 81
    iget-object p1, p0, Ldef/bis;->cWZ:Ldef/bir;

    iget-object v0, p0, Ldef/bis;->mHeaderView:Landroid/view/View;

    invoke-virtual {p1, v0}, Ldef/bir;->ce(Landroid/view/View;)V

    .line 82
    iput-object p2, p0, Ldef/bis;->mHeaderView:Landroid/view/View;

    .line 84
    :cond_1
    iget-object p1, p0, Ldef/bis;->cWU:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 85
    iget-object p1, p0, Ldef/bis;->cWZ:Ldef/bir;

    iget-object v0, p0, Ldef/bis;->cWU:Landroid/view/View;

    invoke-virtual {p1, v0}, Ldef/bir;->cf(Landroid/view/View;)V

    .line 86
    iput-object p2, p0, Ldef/bis;->cWU:Landroid/view/View;

    :cond_2
    return-void
.end method

.method protected s(Ljava/lang/CharSequence;)V
    .locals 2
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 152
    iget-object v0, p0, Ldef/bis;->cWX:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 153
    :goto_0
    iget-object v1, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 154
    iget-object v1, p0, Ldef/bis;->cWX:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bit;

    iget-object v1, v1, Ldef/bit;->title:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 155
    invoke-virtual {p0, v0}, Ldef/bis;->notifyItemChanged(I)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setThemeColor(I)V
    .locals 1

    .line 211
    iget v0, p0, Ldef/bis;->cvG:I

    if-eq v0, p1, :cond_0

    .line 212
    iput p1, p0, Ldef/bis;->cvG:I

    .line 213
    invoke-virtual {p0}, Ldef/bis;->auN()V

    :cond_0
    return-void
.end method
