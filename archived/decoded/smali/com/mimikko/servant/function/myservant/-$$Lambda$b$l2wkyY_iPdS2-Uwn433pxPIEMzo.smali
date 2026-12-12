.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo;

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

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$l2wkyY_iPdS2-Uwn433pxPIEMzo(Lcom/mimikko/servant/beans/ServantAppearance;)Z

    move-result p1

    return p1
.end method
