.class public Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperSearchActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/wallpaper/search"
.end annotation


# instance fields
.field private cbp:Lio/reactivex/disposables/CompositeDisposable;

.field private ciP:Landroid/widget/EditText;

.field private dwZ:Landroid/view/View;

.field private dwj:Ldef/bmi;

.field private dxa:Landroid/widget/TextView;

.field private dxb:Landroid/widget/LinearLayout;

.field private dxc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

.field private dxe:Lcom/google/android/flexbox/FlexboxLayout;

.field private dxf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dxg:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/b;",
            ">;>;"
        }
    .end annotation
.end field

.field private flag:Z

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 60
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxf:Ljava/util/List;

    return-object p1
.end method

.method private aDl()V
    .locals 1

    .line 107
    new-instance v0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxg:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 0

    .line 156
    invoke-static {p0}, Ldef/bmo;->hF(Landroid/content/Context;)V

    .line 157
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->notifyDataSetChanged()V

    .line 158
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 159
    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->fF(Z)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->finish()V

    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 189
    iget-boolean p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->flag:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 190
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->flag:Z

    goto :goto_0

    .line 192
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    .line 193
    invoke-static {p0}, Ldef/bmo;->hE(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    const/4 p1, 0x1

    .line 194
    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->fF(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Ljava/util/List;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxf:Ljava/util/List;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)Lcom/google/android/flexbox/FlexboxLayout;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxe:Lcom/google/android/flexbox/FlexboxLayout;

    return-object p0
.end method

.method private synthetic c(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    .line 183
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->lL(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x1

    .line 185
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->flag:Z

    const/4 p1, 0x0

    return p1
.end method

.method private d(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x1

    .line 242
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 243
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 244
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 245
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    return-void
.end method

.method private f(Lio/reactivex/Observable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/b;",
            ">;>;>;)V"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxg:Lcom/mimikko/common/network/c;

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private fF(Z)V
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 223
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 224
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxb:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 226
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 227
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxb:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private lL(Ljava/lang/String;)V
    .locals 2

    .line 232
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 233
    invoke-static {p0, p1}, Ldef/bmo;->au(Landroid/content/Context;Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    invoke-virtual {v0}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->notifyDataSetChanged()V

    .line 235
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/wallpaper/searchresult"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "keyword"

    .line 236
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 237
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$1f-aucSFDZWP-RU-Af52nKRJxgo(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$DRjBQKl1OllA4ZQ_qbQlDbf348M(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->s(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$iQ6Wr3ZkRygnI_IJEs9o8gFRpEo(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$jzy7ykHu7eVqmlPJYzrguGMYjrM(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->c(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$r0WXHT9Agts__p0k9GevI_fSb2w(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->aT(Landroid/view/View;)V

    return-void
.end method

.method private synthetic s(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1

    .line 199
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    .line 200
    sget v0, Ldef/bmh$i;->clean_area:I

    if-ne p2, v0, :cond_0

    .line 201
    invoke-static {p0, p3}, Ldef/bmo;->Y(Landroid/content/Context;I)V

    .line 202
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->remove(I)V

    .line 203
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_1

    .line 204
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 205
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxb:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 208
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 209
    invoke-static {p0, p3}, Ldef/bmo;->Y(Landroid/content/Context;I)V

    .line 210
    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->lL(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    .line 69
    sget v0, Ldef/bmh$l;->common_search_toolbar:I

    return v0
.end method

.method public abY()V
    .locals 4

    .line 142
    sget v0, Ldef/bmh$i;->search_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxb:Landroid/widget/LinearLayout;

    .line 143
    sget v0, Ldef/bmh$i;->hotRecyclerView:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxe:Lcom/google/android/flexbox/FlexboxLayout;

    .line 144
    sget v0, Ldef/bmh$i;->search_history_recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 145
    sget v0, Ldef/bmh$i;->hot_key_hint:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxa:Landroid/widget/TextView;

    .line 146
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getSearchEditText()Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    .line 147
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    sget v1, Ldef/bmh$p;->wallpaper_search:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(I)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->d(Landroid/widget/EditText;)V

    .line 149
    new-instance v0, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    .line 150
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bmh$l;->item_wallpaper_history_foot:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    .line 151
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 152
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v1, 0x14

    .line 153
    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 154
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$1f-aucSFDZWP-RU-Af52nKRJxgo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$1f-aucSFDZWP-RU-Af52nKRJxgo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->addFooterView(Landroid/view/View;)I

    .line 163
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 164
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 165
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bmi;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bmi;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwj:Ldef/bmi;

    .line 166
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->aDl()V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwj:Ldef/bmi;

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-interface {v0, v1, v2}, Ldef/bmi;->bz(II)Lio/reactivex/Observable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->f(Lio/reactivex/Observable;)V

    .line 173
    invoke-static {p0}, Ldef/bml;->hv(Landroid/content/Context;)Z

    .line 174
    invoke-static {p0}, Ldef/bmo;->hE(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    return-void
.end method

.method public acf()V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$iQ6Wr3ZkRygnI_IJEs9o8gFRpEo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$iQ6Wr3ZkRygnI_IJEs9o8gFRpEo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setCancelOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$jzy7ykHu7eVqmlPJYzrguGMYjrM;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$jzy7ykHu7eVqmlPJYzrguGMYjrM;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 188
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$r0WXHT9Agts__p0k9GevI_fSb2w;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$r0WXHT9Agts__p0k9GevI_fSb2w;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$DRjBQKl1OllA4ZQ_qbQlDbf348M;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSearchActivity$DRjBQKl1OllA4ZQ_qbQlDbf348M;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method public aeq()V
    .locals 0

    .line 99
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 64
    sget v0, Ldef/bmh$l;->activity_new_wallpaper_search:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 74
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    sget p2, Ldef/bmh$i;->delete:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 75
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dwZ:Landroid/view/View;

    sget p2, Ldef/bmh$i;->text_hint:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 76
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxa:Landroid/widget/TextView;

    sget p2, Ldef/bmh$f;->white:I

    invoke-static {p0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 91
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->fF(Z)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 217
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 218
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 81
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->fF(Z)V

    .line 83
    invoke-static {p0}, Ldef/bmo;->hE(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    .line 84
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->ciP:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxd:Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->dxc:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSearchHistoryAdapter;->setNewData(Ljava/util/List;)V

    return-void
.end method
