.class public final synthetic Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;

    invoke-direct {v0}, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;->INSTANCE:Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;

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

    check-cast p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->lambda$aOGCU8T3zLPLaL0vPynMAIvZbAE(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)Lcom/mimikko/user/beans/UserTitle;

    move-result-object p1

    return-object p1
.end method
