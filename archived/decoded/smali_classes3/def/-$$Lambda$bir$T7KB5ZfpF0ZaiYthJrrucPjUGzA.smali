.class public final synthetic Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Ldef/bir;

.field private final synthetic f$1:Ldef/biu;


# direct methods
.method public synthetic constructor <init>(Ldef/bir;Ldef/biu;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;->f$0:Ldef/bir;

    iput-object p2, p0, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;->f$1:Ldef/biu;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;->f$0:Ldef/bir;

    iget-object v1, p0, Ldef/-$$Lambda$bir$T7KB5ZfpF0ZaiYthJrrucPjUGzA;->f$1:Ldef/biu;

    invoke-static {v0, v1, p1}, Ldef/bir;->lambda$T7KB5ZfpF0ZaiYthJrrucPjUGzA(Ldef/bir;Ldef/biu;Landroid/view/View;)V

    return-void
.end method
