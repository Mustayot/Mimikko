.class public Ldef/awh;
.super Ldef/awi;
.source "AgreementFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AgreementFragment"


# instance fields
.field private bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

.field bYt:Ldef/awr;

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/awi;-><init>()V

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 50
    iget-object v0, p0, Ldef/awh;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    invoke-virtual {p0, v0}, Ldef/awh;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awh$b6ApcJOW93QCDqoNsI-ifmxVu34;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awh$b6ApcJOW93QCDqoNsI-ifmxVu34;-><init>(Ldef/awh;)V

    .line 51
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 53
    sget v0, Ldef/awf$i;->btn_agree_back:I

    invoke-virtual {p0, v0}, Ldef/awh;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awh$vcMhxh2CTCG8qWmD2VHtlHsbDXY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awh$vcMhxh2CTCG8qWmD2VHtlHsbDXY;-><init>(Ldef/awh;)V

    .line 54
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic as(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    iget-object p1, p0, Ldef/awh;->bYt:Ldef/awr;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic at(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    iget-object p1, p0, Ldef/awh;->bYt:Ldef/awr;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$b6ApcJOW93QCDqoNsI-ifmxVu34(Ldef/awh;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awh;->at(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$vcMhxh2CTCG8qWmD2VHtlHsbDXY(Ldef/awh;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awh;->as(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 33
    invoke-virtual {p0}, Ldef/awh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awh;->bYt:Ldef/awr;

    .line 35
    sget v0, Ldef/awf$i;->btn_agree_next:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    iput-object v0, p0, Ldef/awh;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    .line 36
    sget v0, Ldef/awf$i;->webView_agreement:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Ldef/awh;->mWebView:Landroid/webkit/WebView;

    .line 38
    iget-object p1, p0, Ldef/awh;->mWebView:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    .line 39
    iget-object p1, p0, Ldef/awh;->mWebView:Landroid/webkit/WebView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 40
    iget-object p1, p0, Ldef/awh;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0x33

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 41
    iget-object p1, p0, Ldef/awh;->mWebView:Landroid/webkit/WebView;

    const-string v0, "file:///android_asset/agreement.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 44
    :cond_0
    invoke-direct {p0}, Ldef/awh;->ZR()V

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 28
    sget v0, Ldef/awf$l;->fragment_new_agreement:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 0

    .line 60
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Ldef/awh;->bYt:Ldef/awr;

    invoke-virtual {p1}, Ldef/awr;->adq()V

    :cond_0
    return-void
.end method
