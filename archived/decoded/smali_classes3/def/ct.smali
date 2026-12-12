.class Ldef/ct;
.super Ljava/lang/Object;
.source "PathKeyframeParser.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static s(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;)Ldef/am;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 22
    :goto_0
    invoke-static {}, Ldef/dn;->eb()F

    move-result v1

    sget-object v2, Ldef/cu;->kV:Ldef/cu;

    .line 21
    invoke-static {p0, p1, v1, v2, v0}, Ldef/cn;->a(Landroid/util/JsonReader;Lcom/airbnb/lottie/f;FLdef/dg;Z)Ldef/dp;

    move-result-object p0

    .line 24
    new-instance v0, Ldef/am;

    invoke-direct {v0, p1, p0}, Ldef/am;-><init>(Lcom/airbnb/lottie/f;Ldef/dp;)V

    return-object v0
.end method
