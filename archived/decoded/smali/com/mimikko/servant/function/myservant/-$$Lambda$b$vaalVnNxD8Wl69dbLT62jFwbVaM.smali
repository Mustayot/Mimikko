.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM;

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

    check-cast p1, Lcom/mimikko/servant/beans/ServantProductData;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$vaalVnNxD8Wl69dbLT62jFwbVaM(Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p1

    return p1
.end method
