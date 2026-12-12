.class public Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "CommodityRecommendationActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/store/commodityRecommendation"
.end annotation


# instance fields
.field ceS:Ljava/lang/String;
    .annotation build Ldef/fc;
        name = "commodityBannerId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->ceS:Ljava/lang/String;

    return-void
.end method

.method private h(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJs:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?commodityBannerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&isShare="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public abY()V
    .locals 2

    .line 29
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 30
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->abY()V

    const/4 v0, 0x1

    .line 31
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->eP(Z)V

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->ceS:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->h(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected agA()I
    .locals 1

    .line 24
    sget v0, Ldef/axq$l;->include_loading_failed:I

    return v0
.end method
