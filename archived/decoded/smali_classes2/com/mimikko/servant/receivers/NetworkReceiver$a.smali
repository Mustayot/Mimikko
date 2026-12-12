.class Lcom/mimikko/servant/receivers/NetworkReceiver$a;
.super Ljava/lang/Object;
.source "NetworkReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/receivers/NetworkReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic diy:Lcom/mimikko/servant/receivers/NetworkReceiver;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/receivers/NetworkReceiver;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 156
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->a(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->a(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 160
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->b(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v1, v2, :cond_4

    .line 161
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-nez v1, :cond_2

    .line 162
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v2}, Lcom/mimikko/servant/receivers/NetworkReceiver;->d(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mimikko/servant/receivers/NetworkReceiver;->a(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "go_home"

    .line 163
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v4, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v4, v4, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 164
    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result v4

    xor-int/2addr v3, v4

    .line 163
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    :cond_1
    const-string v1, "wifi_yes"

    .line 166
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 167
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 166
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    .line 169
    :cond_2
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-ne v1, v3, :cond_3

    const-string v1, "network_yes"

    .line 170
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 171
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 170
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    :cond_3
    const-string v1, "network_no"

    .line 173
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 174
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 173
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    .line 176
    :cond_4
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->b(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-ne v1, v3, :cond_7

    .line 177
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-nez v1, :cond_6

    .line 178
    invoke-static {}, Lcom/mimikko/servant/receivers/NetworkReceiver;->auB()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentType == NETWORKTYPE_WIFI"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v2, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v2}, Lcom/mimikko/servant/receivers/NetworkReceiver;->d(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mimikko/servant/receivers/NetworkReceiver;->a(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "go_home"

    .line 180
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v4, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v4, v4, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 181
    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result v4

    xor-int/2addr v3, v4

    .line 180
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    :cond_5
    const-string v1, "wifi_yes"

    .line 183
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 184
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 183
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto/16 :goto_1

    .line 186
    :cond_6
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-ne v1, v2, :cond_a

    const-string v1, "network_no"

    .line 187
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 188
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 187
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto :goto_1

    .line 190
    :cond_7
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->b(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-nez v1, :cond_a

    .line 191
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-ne v1, v2, :cond_8

    const-string v1, "wifi_no"

    .line 192
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 193
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 192
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    goto :goto_0

    .line 194
    :cond_8
    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    if-ne v1, v3, :cond_9

    const-string v1, "network_yes"

    .line 195
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v3, v3, Lcom/mimikko/servant/receivers/NetworkReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 196
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azg()Z

    move-result v3

    .line 195
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 198
    :cond_9
    :goto_0
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->e(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->b(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 200
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->f(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ldef/yt;

    move-result-object v0

    invoke-interface {v0}, Ldef/yt;->GK()Lio/reactivex/functions/Consumer;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/reactivex/functions/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 202
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 206
    :cond_a
    :goto_1
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->a(Lcom/mimikko/servant/receivers/NetworkReceiver;I)I

    .line 207
    iget-object v0, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/receivers/NetworkReceiver$a;->diy:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-static {v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->d(Lcom/mimikko/servant/receivers/NetworkReceiver;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/servant/receivers/NetworkReceiver;->c(Lcom/mimikko/servant/receivers/NetworkReceiver;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
