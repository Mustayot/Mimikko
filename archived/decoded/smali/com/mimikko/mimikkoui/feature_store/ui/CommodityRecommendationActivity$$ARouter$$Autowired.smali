.class public Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity$$ARouter$$Autowired;
.super Ljava/lang/Object;
.source "CommodityRecommendationActivity$$ARouter$$Autowired.java"

# interfaces
.implements Ldef/fz;


# instance fields
.field private serializationService:Ldef/fq;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public inject(Ljava/lang/Object;)V
    .locals 2

    .line 16
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fq;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fq;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity$$ARouter$$Autowired;->serializationService:Ldef/fq;

    .line 17
    check-cast p1, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;

    .line 18
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "commodityBannerId"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;->ceS:Ljava/lang/String;

    return-void
.end method
