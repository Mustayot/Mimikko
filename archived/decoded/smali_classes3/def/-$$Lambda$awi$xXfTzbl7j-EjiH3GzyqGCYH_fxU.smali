.class public final synthetic Ldef/-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/awi;


# direct methods
.method public synthetic constructor <init>(Ldef/awi;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU;->f$0:Ldef/awi;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$awi$xXfTzbl7j-EjiH3GzyqGCYH_fxU;->f$0:Ldef/awi;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Ldef/awi;->lambda$xXfTzbl7j-EjiH3GzyqGCYH_fxU(Ldef/awi;Ljava/lang/Integer;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
