.class public Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;
.super Ljava/lang/Object;
.source "ARouter$$Group$$wallpaper.java"

# interfaces
.implements Ldef/fx;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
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

    const-string v0, "/wallpaper/categories"

    .line 24
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperCategoryActivity;

    const-string v3, "/wallpaper/categories"

    const-string v4, "wallpaper"

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/high16 v7, -0x80000000

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/collections"

    .line 25
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperCollectionActivity;

    const-string v3, "/wallpaper/collections"

    const-string v4, "wallpaper"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$1;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$1;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;)V

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/list"

    .line 26
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperListActivity;

    const-string v3, "/wallpaper/list"

    const-string v4, "wallpaper"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$2;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$2;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;)V

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/main"

    .line 27
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity;

    const-string v3, "/wallpaper/main"

    const-string v4, "wallpaper"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/picker"

    .line 28
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;

    const-string v3, "/wallpaper/picker"

    const-string v4, "wallpaper"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$3;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$3;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;)V

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/search"

    .line 29
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;

    const-string v3, "/wallpaper/search"

    const-string v4, "wallpaper"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/searchresult"

    .line 30
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperSearchResultActivity;

    const-string v3, "/wallpaper/searchresult"

    const-string v4, "wallpaper"

    new-instance v5, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$4;

    invoke-direct {v5, p0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$4;-><init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;)V

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/setting"

    .line 31
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;

    const-string v3, "/wallpaper/setting"

    const-string v4, "wallpaper"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "/wallpaper/special"

    .line 32
    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ACTIVITY:Lcom/alibaba/android/arouter/facade/enums/RouteType;

    const-class v2, Lcom/mimikko/wallpaper/activity/WallpaperSpecialActivity;

    const-string v3, "/wallpaper/special"

    const-string v4, "wallpaper"

    invoke-static/range {v1 .. v7}, Ldef/fj;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;II)Ldef/fj;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
