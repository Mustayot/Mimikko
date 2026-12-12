.class public final synthetic Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Lio/reactivex/functions/Function;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Lio/reactivex/functions/Function;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;->f$1:Lio/reactivex/functions/Function;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$FTreFjilOC3K5sX1rQFQlcCYaxY;->f$1:Lio/reactivex/functions/Function;

    invoke-static {v0, v1}, Ldef/bat;->lambda$FTreFjilOC3K5sX1rQFQlcCYaxY(Ldef/bat;Lio/reactivex/functions/Function;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
