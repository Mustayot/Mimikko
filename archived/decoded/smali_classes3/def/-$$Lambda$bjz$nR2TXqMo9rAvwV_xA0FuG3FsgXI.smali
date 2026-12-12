.class public final synthetic Ldef/-$$Lambda$bjz$nR2TXqMo9rAvwV_xA0FuG3FsgXI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bjz;


# direct methods
.method public synthetic constructor <init>(Ldef/bjz;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjz$nR2TXqMo9rAvwV_xA0FuG3FsgXI;->f$0:Ldef/bjz;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjz$nR2TXqMo9rAvwV_xA0FuG3FsgXI;->f$0:Ldef/bjz;

    invoke-static {v0, p1}, Ldef/bjz;->lambda$nR2TXqMo9rAvwV_xA0FuG3FsgXI(Ldef/bjz;Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p1

    return-object p1
.end method
