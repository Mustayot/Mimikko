.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;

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

    check-cast p1, [Lcom/mimikko/servant/beans/ServantProductData;

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->lambda$uuAZPbs-HtnXIF6VJNf53X6j0SE([Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p1

    return p1
.end method
