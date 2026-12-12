.class public Ldef/ca;
.super Ljava/lang/Object;
.source "AnimatableValueParser.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Z)Ldef/bj;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    new-instance v0, Ldef/bj;

    if-eqz p2, :cond_0

    .line 33
    invoke-static {}, Ldef/dn;->eb()F

    move-result p2

    goto :goto_0

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    sget-object v1, Ldef/cf;->kP:Ldef/cf;

    invoke-static {p0, p2, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;FLcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bj;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;I)Ldef/bk;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    new-instance v0, Ldef/bk;

    new-instance v1, Ldef/ci;

    invoke-direct {v1, p2}, Ldef/ci;-><init>(I)V

    .line 71
    invoke-static {p0, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bk;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private static a(Landroid/util/JsonReader;FLcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/util/JsonReader;",
            "F",
            "Lcom/airbnb/lottie/f;",
            "Ldef/dg<",
            "TT;>;)",
            "Ljava/util/List<",
            "Ldef/dp<",
            "TT;>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-static {p0, p2, p1, p3}, Ldef/co;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;FLdef/dg;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/util/JsonReader;",
            "Lcom/airbnb/lottie/f;",
            "Ldef/dg<",
            "TT;>;)",
            "Ljava/util/List<",
            "Ldef/dp<",
            "TT;>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    .line 79
    invoke-static {p0, p1, v0, p2}, Ldef/co;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;FLdef/dg;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static f(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bj;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 27
    invoke-static {p0, p1, v0}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Z)Ldef/bj;

    move-result-object p0

    return-object p0
.end method

.method static g(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bl;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Ldef/bl;

    sget-object v1, Ldef/cl;->kR:Ldef/cl;

    invoke-static {p0, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bl;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static h(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bn;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Ldef/bn;

    .line 44
    invoke-static {}, Ldef/dn;->eb()F

    move-result v1

    sget-object v2, Ldef/cv;->kW:Ldef/cv;

    invoke-static {p0, v1, p1, v2}, Ldef/ca;->a(Landroid/util/JsonReader;FLcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bn;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static i(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Ldef/bo;

    sget-object v1, Ldef/cz;->kX:Ldef/cz;

    invoke-static {p0, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bo;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static j(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bp;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    new-instance v0, Ldef/bp;

    .line 55
    invoke-static {}, Ldef/dn;->eb()F

    move-result v1

    sget-object v2, Ldef/da;->kY:Ldef/da;

    invoke-static {p0, v1, p1, v2}, Ldef/ca;->a(Landroid/util/JsonReader;FLcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bp;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static k(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/br;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Ldef/br;

    sget-object v1, Ldef/ce;->kO:Ldef/ce;

    invoke-static {p0, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/br;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static l(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/bi;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    new-instance v0, Ldef/bi;

    sget-object v1, Ldef/cc;->kN:Ldef/cc;

    invoke-static {p0, p1, v1}, Ldef/ca;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;Ldef/dg;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/bi;-><init>(Ljava/util/List;)V

    return-object v0
.end method
