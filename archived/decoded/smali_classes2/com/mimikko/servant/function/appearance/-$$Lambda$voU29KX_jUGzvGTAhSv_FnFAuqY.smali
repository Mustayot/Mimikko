.class public final synthetic Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;

    invoke-direct {v0}, Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;->INSTANCE:Lcom/mimikko/servant/function/appearance/-$$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-static {p1}, Ldef/bhe;->nonNull(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
