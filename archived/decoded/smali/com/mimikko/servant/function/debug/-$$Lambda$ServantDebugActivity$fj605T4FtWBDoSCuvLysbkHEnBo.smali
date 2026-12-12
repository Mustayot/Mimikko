.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;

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

    check-cast p1, Lio/requery/query/au;

    invoke-static {p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->lambda$fj605T4FtWBDoSCuvLysbkHEnBo(Lio/requery/query/au;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
