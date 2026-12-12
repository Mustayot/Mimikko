.class public final synthetic Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ldef/bbc;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>(Ldef/bbc;Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$0:Ldef/bbc;

    iput-object p2, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$2:Landroid/webkit/ValueCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$0:Ldef/bbc;

    iget-object v1, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;->f$2:Landroid/webkit/ValueCallback;

    invoke-static {v0, v1, v2}, Ldef/bbc;->lambda$xtJjtBjcYKDQJobbLbiIcp01-MY(Ldef/bbc;Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
