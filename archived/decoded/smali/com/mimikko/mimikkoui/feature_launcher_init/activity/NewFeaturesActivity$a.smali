.class Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;
.super Landroid/support/v4/view/PagerAdapter;
.source "NewFeaturesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private bYp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private bYq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 228
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    .line 229
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page1:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page2:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page3:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page4:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page5:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page6:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    sget v1, Ldef/awf$h;->features_page7:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYp:Ljava/util/List;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8;

    invoke-direct {v1, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$XJD-BE-EijzjmmB8c6y8Dyn5dCQ;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$XJD-BE-EijzjmmB8c6y8Dyn5dCQ;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;)V

    .line 244
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/widget/ImageView;
    .locals 1

    .line 239
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 240
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 241
    sget p0, Ldef/awf$h;->ui_panel_aero_light:I

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-object v0
.end method

.method private synthetic e(Landroid/widget/ImageView;)V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic lambda$TeX6Wx8oLVr1-7PdQE2v385Y4w8(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/widget/ImageView;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$XJD-BE-EijzjmmB8c6y8Dyn5dCQ(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->e(Landroid/widget/ImageView;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 261
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 255
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 256
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->bYq:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
