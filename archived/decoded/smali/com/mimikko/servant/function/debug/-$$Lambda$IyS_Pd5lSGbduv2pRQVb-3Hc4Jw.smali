.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;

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

    check-cast p1, Lcom/mimikko/servant/models/ActionCategory;

    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
