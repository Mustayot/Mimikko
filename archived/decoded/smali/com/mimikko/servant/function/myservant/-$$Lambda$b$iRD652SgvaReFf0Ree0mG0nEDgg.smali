.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg;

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

    check-cast p1, Lcom/mimikko/servant/beans/ServantProductData;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$iRD652SgvaReFf0Ree0mG0nEDgg(Lcom/mimikko/servant/beans/ServantProductData;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
