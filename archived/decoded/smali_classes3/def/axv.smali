.class public Ldef/axv;
.super Ldef/axt;
.source "ServantMuteProxy.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantMuteProxy"


# instance fields
.field cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

.field cgJ:Landroid/support/v7/widget/AppCompatImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1}, Ldef/axt;-><init>(Landroid/content/Context;)V

    .line 32
    const-class p1, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-static {p1}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    iput-object p1, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    return-void
.end method


# virtual methods
.method public agT()V
    .locals 2

    .line 72
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    iget-object v1, p0, Ldef/axv;->mContext:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_0
    return-void
.end method

.method public agU()V
    .locals 2

    .line 79
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    iget-object v1, p0, Ldef/axv;->mContext:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Ldef/axv;->cgJ:Landroid/support/v7/widget/AppCompatImageView;

    return-void
.end method

.method public dq(Z)V
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/axv;->cgJ:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_1

    .line 51
    iget-object v0, p0, Ldef/axv;->cgJ:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz p1, :cond_0

    sget p1, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_ball_mute_38dp:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_ball_mute_not_38dp:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 64
    new-instance v0, Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    .line 65
    iput-object v0, p0, Ldef/axv;->cgJ:Landroid/support/v7/widget/AppCompatImageView;

    .line 66
    invoke-virtual {p0}, Ldef/axv;->isMute()Z

    move-result p1

    invoke-virtual {p0, p1}, Ldef/axv;->dq(Z)V

    return-object v0
.end method

.method public isMute()Z
    .locals 1

    .line 46
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->isMute()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onClick()V
    .locals 3

    const-string v0, "ServantMuteProxy"

    const-string v1, "onClick "

    .line 37
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->isMute()Z

    move-result v0

    .line 40
    iget-object v1, p0, Ldef/axv;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    xor-int/lit8 v2, v0, 0x1

    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->setMute(Z)V

    xor-int/lit8 v0, v0, 0x1

    .line 41
    invoke-virtual {p0, v0}, Ldef/axv;->dq(Z)V

    :cond_0
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    const-string p1, "key_servant_mute"

    .line 87
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 88
    invoke-virtual {p0}, Ldef/axv;->isMute()Z

    move-result p1

    invoke-virtual {p0, p1}, Ldef/axv;->dq(Z)V

    :cond_0
    return-void
.end method
