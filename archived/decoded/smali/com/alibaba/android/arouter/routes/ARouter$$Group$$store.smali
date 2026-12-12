.class public Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;
.super Ljava/lang/Object;
.source "ARouter$$Group$$store.java"

# interfaces
.implements Ldef/fx;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadInto(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldef/fj;",
            ">;)V"
        }
    .end annotation

    const-string v0, "/store/commodityRecommendation"

    .line 17
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/mimikkoui/feature_store/ui/CommodityRecommendationActivity;

    const-string v3, "/store/commodityrecommendation"

    const-string v4, "store"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$1;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$1;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;)V

    const/4 v6, -0x1

    const/high16 v7, -0x80000000

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/store/shopcenter"

    .line 18
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;

    const-string v3, "/store/shopcenter"

    const-string v4, "store"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$2;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$2;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;)V

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
