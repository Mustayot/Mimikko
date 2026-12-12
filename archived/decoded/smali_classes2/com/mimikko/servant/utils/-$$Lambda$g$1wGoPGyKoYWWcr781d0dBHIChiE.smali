.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/servant/beans/PackageVerify;

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->lambda$1wGoPGyKoYWWcr781d0dBHIChiE(Lcom/mimikko/servant/beans/PackageVerify;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
