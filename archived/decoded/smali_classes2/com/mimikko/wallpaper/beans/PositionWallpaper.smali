.class public Lcom/mimikko/wallpaper/beans/PositionWallpaper;
.super Ljava/lang/Object;
.source "PositionWallpaper.java"


# instance fields
.field private mPosition:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->mPosition:Ljava/lang/String;

    .line 13
    iput-object p2, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPosition()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->mPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setPosition(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->mPosition:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/PositionWallpaper;->url:Ljava/lang/String;

    return-void
.end method
