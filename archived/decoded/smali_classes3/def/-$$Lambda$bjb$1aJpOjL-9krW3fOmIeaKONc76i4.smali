.class public final synthetic Ldef/-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bjh;


# direct methods
.method public synthetic constructor <init>(Ldef/bjh;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4;->f$0:Ldef/bjh;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4;->f$0:Ldef/bjh;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Ldef/bjb;->lambda$1aJpOjL-9krW3fOmIeaKONc76i4(Ldef/bjh;Ljava/lang/Throwable;)V

    return-void
.end method
