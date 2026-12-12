.class public final synthetic Ldef/-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Ldef/bka;


# direct methods
.method public synthetic constructor <init>(Ldef/bka;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw;->f$0:Ldef/bka;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw;->f$0:Ldef/bka;

    invoke-static {v0, p1}, Ldef/bka;->lambda$QhIHhmhZavA_6Ccq6qRSZySw6lw(Ldef/bka;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
