.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g;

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

    check-cast p1, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
