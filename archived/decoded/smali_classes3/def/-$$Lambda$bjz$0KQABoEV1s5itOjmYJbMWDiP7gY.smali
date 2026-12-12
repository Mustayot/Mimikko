.class public final synthetic Ldef/-$$Lambda$bjz$0KQABoEV1s5itOjmYJbMWDiP7gY;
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

    iput-object p1, p0, Ldef/-$$Lambda$bjz$0KQABoEV1s5itOjmYJbMWDiP7gY;->f$0:Ldef/bjz;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjz$0KQABoEV1s5itOjmYJbMWDiP7gY;->f$0:Ldef/bjz;

    invoke-static {v0, p1}, Ldef/bjz;->lambda$0KQABoEV1s5itOjmYJbMWDiP7gY(Ldef/bjz;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
