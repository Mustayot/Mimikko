.class public final synthetic Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/app/Activity;

.field private final synthetic f$1:Landroid/support/v4/app/Fragment;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;->f$1:Landroid/support/v4/app/Fragment;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;->f$1:Landroid/support/v4/app/Fragment;

    invoke-static {v0, v1}, Ldef/aya;->lambda$Po-bSw8AFHQBlWn0hn9EaeFzwGw(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    return-void
.end method
