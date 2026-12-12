.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/d;
.super Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
.source "AlbumPreviewFragment.java"


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

.field private cFG:Landroid/view/MenuItem;

.field private cFb:I

.field private cFd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cGh:Landroid/widget/TextView;

.field private cGi:Landroid/support/v7/widget/AppCompatCheckBox;

.field private cGj:Landroid/widget/FrameLayout;

.field private cGk:I

.field private cGl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private dx:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;-><init>()V

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFd:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/support/v7/widget/AppCompatCheckBox;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->mS(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;Ljava/lang/CharSequence;)V
    .locals 0

    .line 50
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private aqM()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqr()Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 105
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/AppCompatCheckBox;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private aqS()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1

    .line 155
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 158
    :cond_1
    :goto_0
    new-instance v0, Ldef/bcr;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Ldef/bcr;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 159
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 160
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)V

    .line 179
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 180
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->dx:I

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 182
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->dx:I

    invoke-interface {v0, v1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->dx:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;I)I
    .locals 0

    .line 50
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->dx:I

    return p1
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFd:Ljava/util/List;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGk:I

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFb:I

    return p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGh:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/FrameLayout;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGj:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private mS(I)V
    .locals 2

    .line 202
    sget v0, Ldef/bbg$n;->album_menu_finish:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGk:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 204
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFG:Landroid/view/MenuItem;

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;I)V"
        }
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGl:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 192
    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFd:Ljava/util/List;

    .line 193
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->dx:I

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 87
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onActivityCreated(Landroid/os/Bundle;)V

    .line 89
    sget p1, Ldef/bbg$g;->ic_photo_action_bar_back:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->mO(I)V

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "KEY_INPUT_WIDGET"

    .line 92
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const-string v0, "KEY_INPUT_FUNCTION"

    .line 94
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFb:I

    const-string v0, "KEY_INPUT_LIMIT_COUNT"

    const v1, 0x7fffffff

    .line 95
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGk:I

    .line 97
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->aqM()V

    .line 98
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->aqS()V

    .line 100
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFd:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->mS(I)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    .line 209
    sget v0, Ldef/bbg$l;->album_menu_preview:I

    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 210
    sget p2, Ldef/bbg$h;->album_menu_finish:I

    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cFG:Landroid/view/MenuItem;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 71
    sget p3, Ldef/bbg$k;->album_fragment_preview:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .line 215
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 216
    sget v0, Ldef/bbg$h;->album_menu_finish:I

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    .line 217
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->setResult(I)V

    .line 218
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->finish()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 76
    sget p2, Ldef/bbg$h;->toolbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/Toolbar;

    .line 77
    sget v0, Ldef/bbg$h;->view_pager:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->bYc:Landroid/support/v4/view/ViewPager;

    .line 78
    sget v0, Ldef/bbg$h;->tv_duration:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGh:Landroid/widget/TextView;

    .line 79
    sget v0, Ldef/bbg$h;->cb_album_check:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    .line 80
    sget v0, Ldef/bbg$h;->layout_layer:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->cGj:Landroid/widget/FrameLayout;

    .line 82
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Landroid/support/v7/widget/Toolbar;)V

    return-void
.end method
