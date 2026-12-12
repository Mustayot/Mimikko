.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;
.super Ljava/lang/Object;
.source "DevelopSettingMaster.java"


# static fields
.field private static volatile cdX:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;


# instance fields
.field private cdY:Ldef/yw;

.field private cdZ:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private cea:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private ceb:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private cec:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ced:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cee:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cef:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ceg:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ceh:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private cei:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;
    .locals 2

    .line 33
    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdX:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdX:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;-><init>()V

    sput-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdX:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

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
    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdX:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    return-object v0
.end method


# virtual methods
.method public afV()Z
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public afW()Z
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cea:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public afX()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cec:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cec:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-boolean v0, Ldef/ath;->bIT:Z

    if-eqz v0, :cond_1

    const-string v0, "http://dev.bms2.mimikko.cn/shop_v2/"

    goto :goto_0

    :cond_1
    sget-object v0, Ldef/ath;->bJj:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public afY()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ced:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public afZ()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cee:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public aga()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cef:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public agb()Ljava/lang/String;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceg:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public agc()Z
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceb:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public agd()I
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceh:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public age()I
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cei:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public dj(Z)V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    if-nez v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v1, "setting_key_is_develop"

    sget-boolean v2, Ldef/ath;->bIT:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    if-nez v0, :cond_1

    return-void

    .line 74
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_2

    return-void

    .line 77
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public dk(Z)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cea:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cea:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public dl(Z)V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceb:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fJ(Ljava/lang/String;)V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cec:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cec:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fK(Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ced:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ced:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fL(Ljava/lang/String;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cee:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cee:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fM(Ljava/lang/String;)V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cef:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cef:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fN(Ljava/lang/String;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceg:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceg:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 44
    invoke-static {p1}, Ldef/bjo;->gL(Landroid/content/Context;)Ldef/yw;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    .line 45
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "setting_key_is_develop"

    sget-boolean v1, Ldef/ath;->bIT:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdZ:Ldef/yt;

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_web_shop_url"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cec:Ldef/yt;

    .line 49
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_shop_detail_url"

    sget-object v1, Ldef/ath;->bJs:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ced:Ldef/yt;

    .line 50
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_news_detail_url"

    sget-object v1, Ldef/ath;->bJr:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cee:Ldef/yt;

    .line 51
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_amway_detail_url"

    sget-object v1, Ldef/ath;->bJq:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cef:Ldef/yt;

    .line 53
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_game_url"

    sget-object v1, Ldef/ath;->bJt:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceg:Ldef/yt;

    .line 55
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_test_use_note_html"

    sget-boolean v1, Ldef/ath;->bJw:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceb:Ldef/yt;

    .line 57
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_shortcut_animate_in_duration"

    sget v1, Ldef/atg;->bIK:I

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 57
    invoke-virtual {p1, v0, v1}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Integer;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceh:Ldef/yt;

    .line 59
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cdY:Ldef/yw;

    const-string v0, "settings_key_shortcut_animate_out_duration"

    sget v1, Ldef/atg;->bIL:I

    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 59
    invoke-virtual {p1, v0, v1}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Integer;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cei:Ldef/yt;

    return-void
.end method

.method public kG(I)V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->ceh:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public kH(I)V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->cei:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method
