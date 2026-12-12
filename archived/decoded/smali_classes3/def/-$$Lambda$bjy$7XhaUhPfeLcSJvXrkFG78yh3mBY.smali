.class public final synthetic Ldef/-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Ldef/bjy;


# direct methods
.method public synthetic constructor <init>(Ldef/bjy;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY;->f$0:Ldef/bjy;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY;->f$0:Ldef/bjy;

    invoke-static {v0, p1}, Ldef/bjy;->lambda$7XhaUhPfeLcSJvXrkFG78yh3mBY(Ldef/bjy;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
