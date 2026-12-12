.class public Ldef/aet$b;
.super Ljava/lang/Object;
.source "AudioSpecificConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic bkE:Ldef/aet;

.field public bkF:Z

.field public bkG:I

.field public bkH:I

.field public bkI:I

.field public bkJ:I

.field public bkK:Z

.field public bkL:Z

.field public bkM:I

.field public bkN:Z

.field public bkO:I

.field public bkP:I

.field public bkQ:I

.field public bkR:Z

.field public bkS:Z


# direct methods
.method public constructor <init>(Ldef/aet;Ldef/aev;)V
    .locals 1

    .line 602
    iput-object p1, p0, Ldef/aet$b;->bkE:Ldef/aet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 603
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$b;->bkF:Z

    const/4 p1, 0x4

    .line 604
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet$b;->bkG:I

    .line 605
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet$b;->bkH:I

    const/4 p1, 0x3

    .line 606
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet$b;->bkI:I

    const/4 p1, 0x2

    .line 607
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet$b;->bkJ:I

    .line 608
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/aet$b;->bkK:Z

    .line 609
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/aet$b;->bkL:Z

    .line 610
    iget-boolean v0, p0, Ldef/aet$b;->bkK:Z

    if-eqz v0, :cond_0

    .line 611
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet$b;->bkM:I

    .line 612
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/aet$b;->bkN:Z

    .line 613
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet$b;->bkO:I

    .line 615
    :cond_0
    iget-boolean v0, p0, Ldef/aet$b;->bkL:Z

    if-eqz v0, :cond_1

    .line 616
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet$b;->bkP:I

    .line 617
    invoke-virtual {p2, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet$b;->bkQ:I

    .line 618
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$b;->bkR:Z

    .line 620
    :cond_1
    invoke-virtual {p2}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$b;->bkS:Z

    return-void
.end method
