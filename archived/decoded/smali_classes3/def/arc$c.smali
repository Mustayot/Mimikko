.class final Ldef/arc$c;
.super Landroid/content/BroadcastReceiver;
.source "APS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/arc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field private synthetic bEq:Ldef/arc;


# direct methods
.method private constructor <init>(Ldef/arc;)V
    .locals 0

    iput-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/arc;B)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/arc$c;-><init>(Ldef/arc;)V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    if-eqz p1, :cond_c

    if-nez p2, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    :cond_1
    iget-object p2, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p2}, Ldef/arc;->b(Ldef/arc;)Ldef/arm;

    move-result-object p2

    const-string v0, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p2, :cond_2

    return-void

    :cond_2
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    invoke-static {}, Ldef/arc;->g()J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    const/4 p1, 0x0

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long p1, v0, v2

    if-lez p1, :cond_b

    const/4 p1, 0x0

    :try_start_1
    invoke-virtual {p2}, Ldef/arm;->a()Ljava/util/List;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-object p1, p2

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    const-string v0, "APS"

    const-string v1, "onReceive part1"

    invoke-static {p2, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    if-eqz p1, :cond_3

    iget-object p2, p0, Ldef/arc$c;->bEq:Ldef/arc;

    iget-object p2, p2, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter p2
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    iget-object v0, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->c(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->c(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/arc;->a(J)J

    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p2

    throw p1

    :cond_3
    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    iget-object p1, p1, Ldef/arc;->c:Ljava/lang/Object;

    monitor-enter p1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2

    :try_start_5
    iget-object p2, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p2}, Ldef/arc;->c(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto/16 :goto_3

    :catchall_1
    move-exception p2

    :try_start_6
    monitor-exit p1

    throw p2

    :cond_4
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p1}, Ldef/arc;->b(Ldef/arc;)Ldef/arm;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x4

    :try_start_7
    invoke-virtual {p2}, Ldef/arm;->c()I

    move-result p2
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_1

    :catch_1
    move-exception p2

    :try_start_8
    const-string v0, "APS"

    const-string v1, "onReceive part"

    invoke-static {p2, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x4

    :goto_1
    iget-object v0, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->c(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_6

    iget-object v0, p0, Ldef/arc$c;->bEq:Ldef/arc;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Ldef/arc;->a(Ldef/arc;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    :cond_6
    if-eq p2, p1, :cond_7

    packed-switch p2, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    :goto_2
    invoke-static {p1}, Ldef/arc;->d(Ldef/arc;)V

    goto :goto_3

    :pswitch_1
    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    goto :goto_2

    :cond_7
    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p1}, Ldef/arc;->d(Ldef/arc;)V

    goto :goto_4

    :cond_8
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_9

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    iput-boolean v0, p1, Ldef/arc;->d:Z

    goto :goto_4

    :cond_9
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    const/4 p2, 0x0

    iput-boolean p2, p1, Ldef/arc;->d:Z

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p1}, Ldef/arc;->e(Ldef/arc;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p1}, Ldef/arc;->f(Ldef/arc;)V

    goto :goto_4

    :cond_a
    const-string p2, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    invoke-static {p1}, Ldef/arc;->g(Ldef/arc;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Ldef/arc$c;->bEq:Ldef/arc;

    const/4 p2, 0x2

    invoke-static {p1, v0, p2}, Ldef/arc;->a(Ldef/arc;ZI)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_2

    :cond_b
    :goto_3
    return-void

    :catch_2
    move-exception p1

    const-string p2, "APS"

    const-string v0, "onReceive"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
