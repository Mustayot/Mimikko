.class public final synthetic Ldef/-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Ldef/bkb;


# direct methods
.method public synthetic constructor <init>(Ldef/bkb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU;->f$0:Ldef/bkb;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU;->f$0:Ldef/bkb;

    invoke-static {v0, p1}, Ldef/bkb;->lambda$-9IK21j973yOp839WNWvolyV5TU(Ldef/bkb;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
