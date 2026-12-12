.class public final synthetic Ldef/-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bkb;


# direct methods
.method public synthetic constructor <init>(Ldef/bkb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw;->f$0:Ldef/bkb;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw;->f$0:Ldef/bkb;

    invoke-static {v0, p1}, Ldef/bkb;->lambda$TjfacLQ4YZxF1rxKQ8r_fwSOVsw(Ldef/bkb;Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p1

    return-object p1
.end method
