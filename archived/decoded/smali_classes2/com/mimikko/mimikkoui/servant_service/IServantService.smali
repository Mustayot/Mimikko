.class public interface abstract Lcom/mimikko/mimikkoui/servant_service/IServantService;
.super Ljava/lang/Object;
.source "IServantService.java"


# virtual methods
.method public abstract doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract getServantDefAppearanceId(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getServantFilePath(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getServantRecords(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isAppSilent()Z
.end method

.method public abstract isMute()Z
.end method

.method public abstract playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/servant_service/MediaInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract requestLoginServantData()V
.end method

.method public abstract saveServantRecords(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantRecord;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract setMute(Z)V
.end method

.method public abstract stopPlaySound(Landroid/content/Context;)V
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method
