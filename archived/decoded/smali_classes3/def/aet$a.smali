.class public Ldef/aet$a;
.super Ljava/lang/Object;
.source "AudioSpecificConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# static fields
.field private static final bkz:I


# instance fields
.field public bkA:Z

.field public bkB:Z

.field public bkC:Z

.field public bkD:Z

.field final synthetic bkE:Ldef/aet;

.field public bkf:Z

.field public bkg:Z

.field public bkh:Z


# direct methods
.method public constructor <init>(Ldef/aet;ILdef/aev;)V
    .locals 3

    .line 518
    iput-object p1, p0, Ldef/aet$a;->bkE:Ldef/aet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 520
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkA:Z

    .line 521
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkf:Z

    .line 522
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkg:Z

    .line 523
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkh:Z

    .line 525
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkB:Z

    .line 526
    iget-boolean p1, p0, Ldef/aet$a;->bkB:Z

    if-eqz p1, :cond_0

    .line 527
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkC:Z

    .line 528
    invoke-virtual {p3}, Ldef/aev;->IY()Z

    move-result p1

    iput-boolean p1, p0, Ldef/aet$a;->bkD:Z

    .line 529
    invoke-virtual {p0, p2, p3}, Ldef/aet$a;->a(ILdef/aev;)V

    :cond_0
    :goto_0
    const/4 p1, 0x4

    .line 532
    invoke-virtual {p3, p1}, Ldef/aev;->gK(I)I

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 533
    :cond_1
    invoke-virtual {p3, p1}, Ldef/aev;->gK(I)I

    move-result p1

    const/16 p2, 0xf

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ne p1, p2, :cond_2

    .line 537
    invoke-virtual {p3, v0}, Ldef/aev;->gK(I)I

    move-result p2

    add-int/2addr p1, p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    const/16 v2, 0xff

    if-ne p2, v2, :cond_3

    const/16 p2, 0x10

    .line 541
    invoke-virtual {p3, p2}, Ldef/aev;->gK(I)I

    move-result p2

    add-int/2addr p1, p2

    :cond_3
    :goto_2
    if-lt v1, p1, :cond_4

    goto :goto_0

    .line 548
    :cond_4
    invoke-virtual {p3, v0}, Ldef/aev;->gK(I)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method


# virtual methods
.method public a(ILdef/aev;)V
    .locals 3

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x4

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x2

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x1

    :goto_0
    if-lt v0, p1, :cond_0

    return-void

    .line 579
    :cond_0
    new-instance v1, Ldef/aet$b;

    iget-object v2, p0, Ldef/aet$a;->bkE:Ldef/aet;

    invoke-direct {v1, v2, p2}, Ldef/aet$b;-><init>(Ldef/aet;Ldef/aev;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
