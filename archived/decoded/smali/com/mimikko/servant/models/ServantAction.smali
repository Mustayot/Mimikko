.class public abstract Lcom/mimikko/servant/models/ServantAction;
.super Ljava/lang/Object;
.source "ServantAction.java"


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "ServantAction"
.end annotation


# instance fields
.field categoryId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "categoryId"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "categoryId"
    .end annotation
.end field

.field doc:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "doc"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "doc"
    .end annotation
.end field

.field durMsec:I
    .annotation runtime Ldef/zt;
        value = "durMsec"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "durMsec"
    .end annotation
.end field

.field fadeInMsec:I
    .annotation runtime Ldef/zt;
        value = "fadeInMsec"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "fadeInMsec"
    .end annotation
.end field

.field fadeOutMsec:I
    .annotation runtime Ldef/zt;
        value = "fadeOutMsec"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "fadeOutMsec"
    .end annotation
.end field

.field id:Ljava/lang/Long;
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "id"
    .end annotation

    .annotation runtime Lio/requery/j;
    .end annotation

    .annotation runtime Lio/requery/m;
    .end annotation
.end field

.field language:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "language"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "lan"
    .end annotation
.end field

.field level:I
    .annotation runtime Ldef/zt;
        value = "level"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "level"
    .end annotation
.end field

.field motionPath:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "motionPath"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "motionPath"
    .end annotation
.end field

.field nickname:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "nickname"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "nickname"
        value = "\u9ed8\u8ba4\u79f0\u547c"
    .end annotation
.end field

.field servantId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "servantId"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "servantId"
    .end annotation
.end field

.field soundPath:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "soundPath"
    .end annotation

    .annotation runtime Lio/requery/b;
        name = "soundPath"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "\u9ed8\u8ba4\u79f0\u547c"

    .line 66
    iput-object v0, p0, Lcom/mimikko/servant/models/ServantAction;->nickname:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getCategoryId()Ljava/lang/String;
.end method

.method public abstract getDoc()Ljava/lang/String;
.end method

.method public abstract getDurMsec()I
.end method

.method public abstract getFadeInMsec()I
.end method

.method public abstract getFadeOutMsec()I
.end method

.method public abstract getId()Ljava/lang/Long;
.end method

.method public abstract getLanguage()Ljava/lang/String;
.end method

.method public abstract getLevel()I
.end method

.method public abstract getMotionPath()Ljava/lang/String;
.end method

.method public abstract getNickname()Ljava/lang/String;
.end method

.method public abstract getServantId()Ljava/lang/String;
.end method

.method public abstract getSoundPath()Ljava/lang/String;
.end method
