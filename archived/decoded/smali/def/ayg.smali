.class public Ldef/ayg;
.super Ljava/lang/Object;
.source "MimikkoSearchBarPresenter.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Lcom/android/launcher3/ExtendedEditText$a;
.implements Lcom/android/launcher3/allapps/search/a$a;


# instance fields
.field private QB:Lcom/android/launcher3/allapps/search/d;

.field private QC:Landroid/view/inputmethod/InputMethodManager;

.field private clO:I

.field private clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

.field private clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

.field private clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

.field private cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

.field private cmW:Ljava/lang/String;

.field private cmX:Ljava/lang/String;

.field private cmY:Ljava/lang/String;

.field private cmZ:Ljava/lang/String;

.field private cna:Ljava/lang/String;

.field private cnb:Landroid/view/View;

.field private cnc:Landroid/widget/ImageView;

.field private cnd:Landroid/widget/ImageView;

.field private cne:Landroid/widget/ImageView;

.field private cnf:Lcom/android/launcher3/ExtendedEditText;

.field private cng:Landroid/graphics/drawable/Drawable;

.field private cnh:Landroid/graphics/drawable/Drawable;

.field private cni:Landroid/graphics/drawable/Drawable;

.field private cnj:Landroid/graphics/drawable/Drawable;

.field private cnk:Landroid/graphics/drawable/Drawable;

.field private cnl:Landroid/graphics/drawable/Drawable;

.field private cnm:Landroid/graphics/drawable/Drawable;

.field private cnn:Landroid/graphics/drawable/Drawable;

.field private mContext:Landroid/content/Context;

.field private mQuery:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Ldef/ayg;->cnb:Landroid/view/View;

    return-void
.end method

.method private ajN()Ljava/lang/String;
    .locals 4

    .line 440
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayr;->als()I

    move-result v0

    .line 441
    iget-object v1, p0, Ldef/ayg;->cmX:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic ajO()V
    .locals 0

    .line 407
    invoke-virtual {p0}, Ldef/ayg;->ajI()V

    return-void
.end method

.method private synthetic bl(Landroid/view/View;)V
    .locals 2

    .line 118
    iget-object p1, p0, Ldef/ayg;->cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    if-nez p1, :cond_0

    return-void

    .line 122
    :cond_0
    iget p1, p0, Ldef/ayg;->clO:I

    const/4 v0, 0x1

    const/4 v1, 0x4

    if-eq p1, v0, :cond_4

    if-eq p1, v1, :cond_3

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 127
    :cond_1
    iget-object p1, p0, Ldef/ayg;->cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;->ajz()V

    goto :goto_0

    .line 124
    :cond_2
    iget-object p1, p0, Ldef/ayg;->cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;->ajx()V

    goto :goto_0

    .line 130
    :cond_3
    iget-object p1, p0, Ldef/ayg;->cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;->ajy()V

    goto :goto_0

    .line 134
    :cond_4
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30011

    .line 135
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 134
    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private synthetic bm(Landroid/view/View;)V
    .locals 2

    .line 104
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object p1

    invoke-virtual {p1}, Ldef/ayr;->als()I

    move-result p1

    if-gtz p1, :cond_0

    .line 106
    iget-object p1, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 107
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->mimikko_batch_add_no_space_hint:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {p1, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/16 p1, 0x10

    .line 111
    iput p1, p0, Ldef/ayg;->clO:I

    .line 112
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30011

    .line 113
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 112
    invoke-virtual {v0, v1, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$JF1pg4MUoErTekrTYdfhO7-MRJ0(Ldef/ayg;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/ayg;->bm(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$UAxD7QUrCavuZY2IXTQFnmIVdLQ(Ldef/ayg;)V
    .locals 0

    invoke-direct {p0}, Ldef/ayg;->ajO()V

    return-void
.end method

.method public static synthetic lambda$s9MMhaEbOEE2ZoKN0PuqNpb_hnA(Ldef/ayg;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/ayg;->bl(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/discovery/b;Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;)V
    .locals 0
    .param p1    # Lcom/android/launcher3/discovery/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 195
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    .line 198
    iget p1, p0, Ldef/ayg;->clO:I

    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    return-void

    .line 202
    :cond_0
    iget-object p1, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 203
    iget-object p1, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 204
    invoke-virtual {p0}, Ldef/ayg;->oy()V

    goto :goto_0

    .line 206
    :cond_1
    iget-object p1, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 207
    iget-object p1, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    iget-object v0, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    invoke-interface {p1, v0, p0}, Lcom/android/launcher3/allapps/search/d;->a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V

    :goto_0
    return-void
.end method

.method public ahv()V
    .locals 1

    .line 268
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public ajG()V
    .locals 1

    .line 272
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method protected ajH()V
    .locals 2

    .line 281
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 283
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method protected ajI()V
    .locals 2

    .line 289
    iget-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnm:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnn:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 292
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 294
    invoke-virtual {p0, v1}, Ldef/ayg;->dK(Z)V

    .line 295
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cng:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 296
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cmW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setImeOptions(I)V

    .line 298
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    .line 299
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnj:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    invoke-virtual {p0}, Ldef/ayg;->ou()V

    return-void
.end method

.method protected ajJ()V
    .locals 1

    const/4 v0, 0x0

    .line 305
    invoke-virtual {p0, v0}, Ldef/ayg;->dK(Z)V

    return-void
.end method

.method protected ajK()V
    .locals 2

    .line 309
    iget-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnh:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 311
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnn:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 312
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v0, 0x1

    .line 314
    invoke-virtual {p0, v0}, Ldef/ayg;->dK(Z)V

    .line 315
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-direct {p0}, Ldef/ayg;->ajN()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 318
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnl:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected ajL()V
    .locals 2

    .line 322
    iget-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnk:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 324
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnn:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 325
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v0, 0x1

    .line 327
    invoke-virtual {p0, v0}, Ldef/ayg;->dK(Z)V

    .line 328
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cmY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 329
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 331
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnl:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected ajM()V
    .locals 2

    .line 335
    iget-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cni:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 337
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnn:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 338
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v0, 0x0

    .line 340
    invoke-virtual {p0, v0}, Ldef/ayg;->dK(Z)V

    .line 341
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cmZ:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    .line 342
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cna:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 343
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cng:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 344
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setImeOptions(I)V

    .line 346
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    iget-object v1, p0, Ldef/ayg;->cnl:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public ajw()Z
    .locals 2

    .line 436
    iget v0, p0, Ldef/ayg;->clO:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V
    .locals 0

    .line 155
    iput-object p2, p0, Ldef/ayg;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 156
    iput-object p1, p0, Ldef/ayg;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 157
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    iput-object p1, p0, Ldef/ayg;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    .line 158
    new-instance p1, Lcom/android/launcher3/allapps/search/b;

    iget-object p2, p0, Ldef/ayg;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-direct {p1, p2}, Lcom/android/launcher3/allapps/search/b;-><init>(Lcom/android/launcher3/allapps/e;)V

    iput-object p1, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    .line 160
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 161
    sget p2, Lcom/android/launcher3/ba$q;->mimikko_search_bar_normal_hint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/ayg;->cmW:Ljava/lang/String;

    .line 162
    sget p2, Lcom/android/launcher3/ba$q;->mimikko_search_bar_batch_add_apps_hint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/ayg;->cmX:Ljava/lang/String;

    .line 163
    sget p2, Lcom/android/launcher3/ba$q;->mimikko_search_bar_add_folder:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/ayg;->cmZ:Ljava/lang/String;

    .line 164
    sget p2, Lcom/android/launcher3/ba$q;->mimikko_search_bar_hide_apps_hint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/ayg;->cmY:Ljava/lang/String;

    .line 165
    sget p2, Lcom/android/launcher3/ba$q;->mimikko_search_bar_add_folder_hint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldef/ayg;->cna:Ljava/lang/String;

    .line 166
    sget p2, Lcom/android/launcher3/ba$h;->mimikko_search_box_bg:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cng:Landroid/graphics/drawable/Drawable;

    .line 167
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_batch_add:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnh:Landroid/graphics/drawable/Drawable;

    .line 169
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_create_folder:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cni:Landroid/graphics/drawable/Drawable;

    .line 171
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_app_list_batch_add:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnj:Landroid/graphics/drawable/Drawable;

    .line 173
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_confrim:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnl:Landroid/graphics/drawable/Drawable;

    .line 175
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_search:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnm:Landroid/graphics/drawable/Drawable;

    .line 177
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_search_bar_batch_add_icon:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnn:Landroid/graphics/drawable/Drawable;

    .line 179
    iget-object p1, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_hide:I

    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/ayg;->cnk:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method protected dK(Z)V
    .locals 1

    .line 351
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ExtendedEditText;->setNeedBlockTouchEvent(Z)V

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

    .line 260
    iget-object v0, p0, Ldef/ayg;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->j(Ljava/util/ArrayList;)Z

    .line 261
    iget-object p2, p0, Ldef/ayg;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->lh(I)V

    .line 262
    iget-object p2, p0, Ldef/ayg;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->nS()V

    .line 263
    iget-object p2, p0, Ldef/ayg;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->aE(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getNewFolderTitle()Ljava/lang/String;
    .locals 2

    .line 428
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 429
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 430
    iget-object v0, p0, Ldef/ayg;->cmZ:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public initialize()V
    .locals 2

    .line 98
    iget-object v0, p0, Ldef/ayg;->cnb:Landroid/view/View;

    sget v1, Lcom/android/launcher3/ba$j;->left_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    .line 99
    iget-object v0, p0, Ldef/ayg;->cnb:Landroid/view/View;

    sget v1, Lcom/android/launcher3/ba$j;->right_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    .line 100
    iget-object v0, p0, Ldef/ayg;->cnb:Landroid/view/View;

    sget v1, Lcom/android/launcher3/ba$j;->batch_add_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    .line 103
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    new-instance v1, Ldef/-$$Lambda$ayg$JF1pg4MUoErTekrTYdfhO7-MRJ0;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$ayg$JF1pg4MUoErTekrTYdfhO7-MRJ0;-><init>(Ldef/ayg;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    new-instance v1, Ldef/-$$Lambda$ayg$s9MMhaEbOEE2ZoKN0PuqNpb_hnA;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$ayg$s9MMhaEbOEE2ZoKN0PuqNpb_hnA;-><init>(Ldef/ayg;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object v0, p0, Ldef/ayg;->cnb:Landroid/view/View;

    sget v1, Lcom/android/launcher3/ba$j;->mimikko_search_box:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ExtendedEditText;

    iput-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    .line 143
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 144
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 145
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnBackKeyListener(Lcom/android/launcher3/ExtendedEditText$a;)V

    .line 146
    iget-object v0, p0, Ldef/ayg;->cnb:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/a;

    iput-object v0, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 147
    iget-object v0, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    iput-object v0, p0, Ldef/ayg;->mContext:Landroid/content/Context;

    .line 148
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    .line 149
    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iput-object v0, p0, Ldef/ayg;->QC:Landroid/view/inputmethod/InputMethodManager;

    return-void
.end method

.method public iv()Z
    .locals 1

    .line 232
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {p0}, Ldef/ayg;->reset()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public lp(I)V
    .locals 1

    .line 376
    iget-object v0, p0, Ldef/ayg;->cnc:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 377
    iget-object v0, p0, Ldef/ayg;->cnd:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 378
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 379
    iget-object v0, p0, Ldef/ayg;->cne:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    return-void
.end method

.method public lq(I)V
    .locals 4
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30013
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 450
    iget v0, p0, Ldef/ayg;->clO:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    return-void

    .line 453
    :cond_0
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    iget-object v1, p0, Ldef/ayg;->cmX:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 p3, 0x0

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    return p3

    .line 219
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 220
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return p3

    .line 223
    :cond_1
    iget-object p3, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    iget-object v0, p0, Ldef/ayg;->cmU:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 225
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 224
    invoke-static {v0, p2}, Lcom/android/launcher3/util/t;->q(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const/4 v0, 0x0

    .line 223
    invoke-interface {p3, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    move-result p1

    return p1
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public ot()V
    .locals 2

    .line 367
    iget-object v0, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 371
    :cond_0
    iget-object v0, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 372
    iget-object v0, p0, Ldef/ayg;->QB:Lcom/android/launcher3/allapps/search/d;

    iget-object v1, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/android/launcher3/allapps/search/d;->a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V

    return-void
.end method

.method protected ou()V
    .locals 3

    .line 277
    iget-object v0, p0, Ldef/ayg;->QC:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Lcom/android/launcher3/ExtendedEditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public oy()V
    .locals 2

    .line 242
    iget-object v0, p0, Ldef/ayg;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->j(Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Ldef/ayg;->clx:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->nS()V

    .line 245
    :cond_0
    iget-object v0, p0, Ldef/ayg;->clw:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->lh(I)V

    return-void
.end method

.method public reset()V
    .locals 2

    .line 359
    invoke-virtual {p0}, Ldef/ayg;->ajH()V

    .line 360
    invoke-virtual {p0}, Ldef/ayg;->oy()V

    .line 361
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 362
    iput-object v0, p0, Ldef/ayg;->mQuery:Ljava/lang/String;

    .line 363
    invoke-virtual {p0}, Ldef/ayg;->ou()V

    return-void
.end method

.method public setRightIconClickCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;)V
    .locals 0

    .line 424
    iput-object p1, p0, Ldef/ayg;->cmV:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    return-void
.end method

.method public setSearchBarMode(I)V
    .locals 3

    .line 394
    iput p1, p0, Ldef/ayg;->clO:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 411
    :pswitch_0
    invoke-virtual {p0}, Ldef/ayg;->ajJ()V

    goto :goto_0

    .line 407
    :pswitch_1
    iget-object p1, p0, Ldef/ayg;->cnb:Landroid/view/View;

    new-instance v0, Ldef/-$$Lambda$ayg$UAxD7QUrCavuZY2IXTQFnmIVdLQ;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$ayg$UAxD7QUrCavuZY2IXTQFnmIVdLQ;-><init>(Ldef/ayg;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 397
    :cond_0
    invoke-virtual {p0}, Ldef/ayg;->ajM()V

    goto :goto_0

    .line 403
    :cond_1
    invoke-virtual {p0}, Ldef/ayg;->ajL()V

    goto :goto_0

    .line 400
    :cond_2
    invoke-virtual {p0}, Ldef/ayg;->ajK()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setVisibility(I)V
    .locals 1

    .line 383
    iget-object v0, p0, Ldef/ayg;->cnf:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ExtendedEditText;->setVisibility(I)V

    return-void
.end method
