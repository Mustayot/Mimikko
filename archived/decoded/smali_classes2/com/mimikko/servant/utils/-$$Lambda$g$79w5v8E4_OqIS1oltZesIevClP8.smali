.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;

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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->lambda$79w5v8E4_OqIS1oltZesIevClP8(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object p1

    return-object p1
.end method
