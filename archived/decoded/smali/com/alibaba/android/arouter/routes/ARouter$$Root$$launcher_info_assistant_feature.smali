.class public Lcom/alibaba/android/arouter/routes/ARouter$$Root$$launcher_info_assistant_feature;
.super Ljava/lang/Object;
.source "ARouter$$Root$$launcher_info_assistant_feature.java"

# interfaces
.implements Ldef/fy;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadInto(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ldef/fx;",
            ">;>;)V"
        }
    .end annotation

    const-string v0, "bangumi"

    .line 15
    const-class v1, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$bangumi;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "serviceCard"

    .line 16
    const-class v1, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$serviceCard;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
