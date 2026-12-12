.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;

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

    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-static {p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->lambda$fCt3W7LQy1UGSO10bgqdU2KsQCI(Lcom/mimikko/servant/models/ServantEntity;)Z

    move-result p1

    return p1
.end method
