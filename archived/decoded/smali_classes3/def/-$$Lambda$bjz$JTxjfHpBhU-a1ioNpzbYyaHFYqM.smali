.class public final synthetic Ldef/-$$Lambda$bjz$JTxjfHpBhU-a1ioNpzbYyaHFYqM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Ldef/bjz;


# direct methods
.method public synthetic constructor <init>(Ldef/bjz;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjz$JTxjfHpBhU-a1ioNpzbYyaHFYqM;->f$0:Ldef/bjz;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjz$JTxjfHpBhU-a1ioNpzbYyaHFYqM;->f$0:Ldef/bjz;

    invoke-static {v0, p1}, Ldef/bjz;->lambda$JTxjfHpBhU-a1ioNpzbYyaHFYqM(Ldef/bjz;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
