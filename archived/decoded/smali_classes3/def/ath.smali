.class public Ldef/ath;
.super Ljava/lang/Object;
.source "Keys.java"


# static fields
.field public static final APP_ID:Ljava/lang/String; = "wjB7LOP2sYkaMGLC"

.field public static final bIS:Ljava/lang/String; = "mimikkouiaeskey2016"

.field public static bIT:Z = false

.field public static final bIU:Z = false

.field public static final bIV:Ljava/lang/String; = "https://api3.mimikko.cn"

.field public static final bIW:Ljava/lang/String; = "https://api1.mimikko.cn/"

.field public static final bIX:Ljava/lang/String; = "http://api1.dev.mimikko.cn/"

.field public static final bIY:Ljava/lang/String; = "http://test.api1.mimikko.cn/"

.field public static final bIZ:Ljava/lang/String; = "http://rap2api.taobao.org/app/mock/18391/"

.field public static final bJa:Ljava/lang/String; = "http://p-c1.int.mimikko.cn/api/v1/"

.field public static final bJb:Ljava/lang/String; = "https://www.mimikko.cn"

.field public static final bJc:I = 0x1

.field public static final bJd:I = 0x3e8

.field public static final bJe:I = 0x7d0

.field public static final bJf:Ljava/lang/String; = "mimikkoui"

.field public static final bJg:Ljava/lang/String; = "http://dev.static001.mimikko.cn"

.field public static final bJh:Ljava/lang/String; = "https://www.mimikko.cn/client/web_store"

.field public static final bJi:Ljava/lang/String;

.field public static final bJj:Ljava/lang/String;

.field public static final bJk:Ljava/lang/String; = "http://dev.bms2.mimikko.cn/shop_v2/"

.field private static final bJl:Ljava/lang/String;

.field private static final bJm:Ljava/lang/String;

.field private static final bJn:Ljava/lang/String;

.field private static final bJo:Ljava/lang/String; = "https://www.mimikko.cn/client/web_store/steam/"

.field public static bJp:Ljava/lang/String;

.field public static bJq:Ljava/lang/String;

.field public static bJr:Ljava/lang/String;

.field public static bJs:Ljava/lang/String;

.field public static bJt:Ljava/lang/String;

.field public static bJu:Z

.field public static bJv:Z

.field public static bJw:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 37
    sget-boolean v0, Ldef/ath;->bIT:Z

    if-eqz v0, :cond_0

    const-string v0, "http://dev.static001.mimikko.cn"

    goto :goto_0

    :cond_0
    const-string v0, "https://www.mimikko.cn/client/web_store"

    :goto_0
    sput-object v0, Ldef/ath;->bJi:Ljava/lang/String;

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/shop_v2/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJj:Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/daily_amway_detail/html/dailyAmway.html"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJl:Ljava/lang/String;

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/news_detail/html/news.html"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJm:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/ath;->bJi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/shop_activity_detail/html/shopBanner.html"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJn:Ljava/lang/String;

    .line 48
    sget-boolean v0, Ldef/ath;->bIT:Z

    if-eqz v0, :cond_1

    const-string v0, "http://dev.bms2.mimikko.cn/shop_v2/"

    goto :goto_1

    :cond_1
    sget-object v0, Ldef/ath;->bJj:Ljava/lang/String;

    :goto_1
    sput-object v0, Ldef/ath;->bJp:Ljava/lang/String;

    .line 50
    sget-object v0, Ldef/ath;->bJl:Ljava/lang/String;

    sput-object v0, Ldef/ath;->bJq:Ljava/lang/String;

    .line 51
    sget-object v0, Ldef/ath;->bJm:Ljava/lang/String;

    sput-object v0, Ldef/ath;->bJr:Ljava/lang/String;

    .line 52
    sget-object v0, Ldef/ath;->bJn:Ljava/lang/String;

    sput-object v0, Ldef/ath;->bJs:Ljava/lang/String;

    const-string v0, "https://www.mimikko.cn/client/web_store/steam/"

    .line 53
    sput-object v0, Ldef/ath;->bJt:Ljava/lang/String;

    const/4 v0, 0x0

    .line 55
    sput-boolean v0, Ldef/ath;->bJu:Z

    const/4 v1, 0x1

    .line 57
    sput-boolean v1, Ldef/ath;->bJv:Z

    .line 59
    sput-boolean v0, Ldef/ath;->bJw:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
