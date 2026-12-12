.class public final synthetic Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ldef/bfw;

.field private final synthetic f$1:Landroid/view/View;

.field private final synthetic f$2:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Ldef/bfw;Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$0:Ldef/bfw;

    iput-object p2, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$1:Landroid/view/View;

    iput-object p3, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$2:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$0:Ldef/bfw;

    iget-object v1, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$1:Landroid/view/View;

    iget-object v2, p0, Ldef/-$$Lambda$bfw$iWrg8bTHjlIJdGhKVUQECV1gzmY;->f$2:Landroid/os/Bundle;

    invoke-static {v0, v1, v2}, Ldef/bfw;->lambda$iWrg8bTHjlIJdGhKVUQECV1gzmY(Ldef/bfw;Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method
