.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MusicBean"
.end annotation


# instance fields
.field private dataSource:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DataSource"
    .end annotation
.end field

.field private editor:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Editor"
    .end annotation
.end field

.field private musicTitle:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "MusicTitle"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataSource()Ljava/lang/String;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->dataSource:Ljava/lang/String;

    return-object v0
.end method

.method public getEditor()Ljava/lang/String;
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->editor:Ljava/lang/String;

    return-object v0
.end method

.method public getMusicTitle()Ljava/lang/String;
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->musicTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setDataSource(Ljava/lang/String;)V
    .locals 0

    .line 318
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->dataSource:Ljava/lang/String;

    return-void
.end method

.method public setEditor(Ljava/lang/String;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->editor:Ljava/lang/String;

    return-void
.end method

.method public setMusicTitle(Ljava/lang/String;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;->musicTitle:Ljava/lang/String;

    return-void
.end method
