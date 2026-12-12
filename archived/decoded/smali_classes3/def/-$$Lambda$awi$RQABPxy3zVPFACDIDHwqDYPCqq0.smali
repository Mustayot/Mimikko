.class public final synthetic Ldef/-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Ldef/awi;


# direct methods
.method public synthetic constructor <init>(Ldef/awi;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0;->f$0:Ldef/awi;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$awi$RQABPxy3zVPFACDIDHwqDYPCqq0;->f$0:Ldef/awi;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Ldef/awi;->lambda$RQABPxy3zVPFACDIDHwqDYPCqq0(Ldef/awi;Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method
