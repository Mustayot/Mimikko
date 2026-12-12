.class public Lcom/mimikko/servant/receivers/BatteryReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BatteryReceiver.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "BatteryReceiver"


# instance fields
.field private dii:I

.field private dij:Z

.field private dik:Z

.field dil:Lcom/mimikko/servant/utils/f;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dii:I

    .line 25
    iput-boolean v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dij:Z

    .line 26
    iput-boolean v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dik:Z

    .line 31
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dil:Lcom/mimikko/servant/utils/f;

    return-void
.end method

.method private getFilter()Landroid/content/IntentFilter;
    .locals 2

    .line 43
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 44
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"

    .line 45
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 53
    iget-object v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dil:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->ayZ()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "BatteryReceiver"

    const-string v1, "BatteryChangedReceiver BATTERY_CHANGED_ACTION---"

    .line 60
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "voltage"

    const/4 v1, -0x1

    .line 62
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "health"

    .line 64
    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "level"

    .line 66
    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "scale"

    .line 68
    invoke-virtual {p2, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "plugged"

    .line 70
    invoke-virtual {p2, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    int-to-float v1, v3

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v1, v1, v5

    int-to-float v5, v4

    div-float/2addr v1, v5

    const-string v5, "BatteryReceiver"

    .line 73
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onReceive voltage = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " health = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " level = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " scale = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " pluged = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", last plugedStatus="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dii:I

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ge p2, v0, :cond_3

    .line 78
    iget v2, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dii:I

    if-eq v2, p2, :cond_3

    const v2, 0x3f4ccccd    # 0.8f

    const/4 v3, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_1

    const-string v2, "charged"

    .line 80
    sget-object v4, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v4

    iget-object v5, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 81
    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->azf()Z

    move-result v5

    .line 80
    invoke-static {p1, v2, v4, v5}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 82
    iput-boolean v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dij:Z

    goto :goto_0

    .line 84
    :cond_1
    iput-boolean v3, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dij:Z

    :goto_0
    const v2, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    const-string v1, "lowpower"

    .line 88
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 89
    invoke-virtual {v3}, Lcom/mimikko/servant/utils/f;->azf()Z

    move-result v3

    .line 88
    invoke-static {p1, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 90
    iput-boolean v0, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dik:Z

    goto :goto_1

    .line 92
    :cond_2
    iput-boolean v3, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dik:Z

    .line 97
    :cond_3
    :goto_1
    iput p2, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dii:I

    goto :goto_2

    :cond_4
    const-string p2, "android.intent.action.ACTION_POWER_CONNECTED"

    .line 99
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "charging"

    .line 101
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/servant/receivers/BatteryReceiver;->dil:Lcom/mimikko/servant/utils/f;

    .line 102
    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azf()Z

    move-result v1

    .line 101
    invoke-static {p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V

    :cond_5
    :goto_2
    return-void
.end method

.method public register(Landroid/content/Context;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/mimikko/servant/receivers/BatteryReceiver;->getFilter()Landroid/content/IntentFilter;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public unregister(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
