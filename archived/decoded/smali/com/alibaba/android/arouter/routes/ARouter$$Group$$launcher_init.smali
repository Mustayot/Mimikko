.class public Lcom/alibaba/android/arouter/routes/ARouter$$Group$$launcher_init;
.super Ljava/lang/Object;
.source "ARouter$$Group$$launcher_init.java"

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

    const-string v0, "/launcher_init/guide"

    .line 17
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    const-string v3, "/launcher_init/guide"

    const-string v4, "launcher_init"

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/high16 v7, -0x80000000

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/launcher_init/new_features"

    .line 18
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    const-string v3, "/launcher_init/new_features"

    const-string v4, "launcher_init"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$launcher_init$1;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$launcher_init$1;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$launcher_init;)V

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
