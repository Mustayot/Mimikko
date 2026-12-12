.class public final synthetic Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Ldef/bau;

.field private final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Ldef/bau;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$1:Ldef/bau;

    iput-wide p3, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$2:J

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$1:Ldef/bau;

    iget-wide v2, p0, Ldef/-$$Lambda$bat$jgOHnZPjYn73lw7yC09JGwWaBgk;->f$2:J

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/db/b;

    invoke-static {v0, v1, v2, v3, p1}, Ldef/bat;->lambda$jgOHnZPjYn73lw7yC09JGwWaBgk(Ldef/bat;Ldef/bau;JLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
