.class public final synthetic Ldef/-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bjy;


# direct methods
.method public synthetic constructor <init>(Ldef/bjy;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU;->f$0:Ldef/bjy;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU;->f$0:Ldef/bjy;

    invoke-static {v0, p1}, Ldef/bjy;->lambda$qxBbYgRZftBjJLkYDgGj5iQ4ZlU(Ldef/bjy;Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p1

    return-object p1
.end method
