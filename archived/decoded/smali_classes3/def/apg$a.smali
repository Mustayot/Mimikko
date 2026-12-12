.class final Ldef/apg$a;
.super Landroid/os/Handler;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/apg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private synthetic bCn:Ldef/apg;


# direct methods
.method public constructor <init>(Ldef/apg;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->a(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->j(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_2
    iget-object p1, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Ldef/apg;->a()V

    goto :goto_0

    :pswitch_3
    iget-object p1, p0, Ldef/apg$a;->bCn:Ldef/apg;

    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    iget-object v0, v0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {p1, v0}, Ldef/apg;->b(Lcom/amap/api/location/AMapLocation;)V

    goto :goto_0

    :pswitch_4
    iget-object p1, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Ldef/apg;->b()V

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->h(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_6
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->f(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_7
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->g(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_8
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->e(Landroid/os/Bundle;)V

    goto :goto_0

    :pswitch_9
    iget-object v0, p0, Ldef/apg$a;->bCn:Ldef/apg;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/apg;->b(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
