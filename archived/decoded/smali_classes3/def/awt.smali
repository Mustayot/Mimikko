.class public Ldef/awt;
.super Ljava/lang/Object;
.source "BootMusicHelper.java"

# interfaces
.implements Ldef/awu$a;


# static fields
.field private static bZh:Ldef/awt;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private bZi:I

.field private bZj:Ldef/awu;

.field private bZk:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ldef/awu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "BootMusicHelper"

    .line 16
    iput-object v0, p0, Ldef/awt;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput v0, p0, Ldef/awt;->bZi:I

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    return-void
.end method

.method public static adC()Ldef/awt;
    .locals 2

    .line 33
    sget-object v0, Ldef/awt;->bZh:Ldef/awt;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Ldef/awt;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Ldef/awt;->bZh:Ldef/awt;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Ldef/awt;

    invoke-direct {v1}, Ldef/awt;-><init>()V

    sput-object v1, Ldef/awt;->bZh:Ldef/awt;

    .line 38
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v0, Ldef/awt;->bZh:Ldef/awt;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 2

    .line 63
    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/awu;

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0, p1}, Ldef/awu;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    :cond_0
    return-void
.end method

.method public adD()V
    .locals 2

    .line 71
    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    iget v1, p0, Ldef/awt;->bZi:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/awu;

    iput-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    .line 72
    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    invoke-virtual {v0}, Ldef/awu;->adH()V

    :cond_0
    return-void
.end method

.method public adE()V
    .locals 2

    .line 77
    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 78
    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 79
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 81
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/awu;

    .line 82
    invoke-virtual {v1}, Ldef/awu;->recycle()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public adF()V
    .locals 1

    .line 88
    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    invoke-virtual {v0}, Ldef/awu;->adF()V

    :cond_0
    return-void
.end method

.method public dJ(Landroid/content/Context;)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x6

    if-gt v1, v2, :cond_0

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "mimikko_0%d"

    new-array v4, v0, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "raw"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 46
    new-instance v3, Ldef/awu;

    invoke-direct {v3}, Ldef/awu;-><init>()V

    .line 47
    invoke-virtual {v3, p1, v2}, Ldef/awu;->s(Landroid/content/Context;I)V

    .line 48
    iget-object v2, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public play(I)V
    .locals 1

    .line 53
    iput p1, p0, Ldef/awt;->bZi:I

    .line 54
    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/awt;->bZj:Ldef/awu;

    invoke-virtual {v0}, Ldef/awu;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object p1, p0, Ldef/awt;->bZj:Ldef/awu;

    invoke-virtual {p1, p0}, Ldef/awu;->a(Ldef/awu$a;)V

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Ldef/awt;->bZk:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/awu;

    iput-object p1, p0, Ldef/awt;->bZj:Ldef/awu;

    .line 58
    iget-object p1, p0, Ldef/awt;->bZj:Ldef/awu;

    invoke-virtual {p1}, Ldef/awu;->adH()V

    :goto_0
    return-void
.end method
