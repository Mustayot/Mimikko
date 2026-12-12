.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MovieSourceUrlBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$InfoBean;,
        Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;
    }
.end annotation


# instance fields
.field private Body:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;",
            ">;"
        }
    .end annotation
.end field

.field private Info:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$InfoBean;",
            ">;"
        }
    .end annotation
.end field

.field private MainOfficeWorkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;",
            ">;"
        }
    .end annotation
.end field

.field private MovieSourceUrl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MovieSourceUrlBean;",
            ">;"
        }
    .end annotation
.end field

.field private Music:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;",
            ">;"
        }
    .end annotation
.end field

.field private RelatedCommodity:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;",
            ">;"
        }
    .end annotation
.end field

.field private SourceUrl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private creationTime:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private dayRecommendId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DayRecommendId"
    .end annotation
.end field

.field private dayRecommendType:Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;
    .annotation runtime Ldef/zt;
        value = "DayRecommendType"
    .end annotation
.end field

.field private dayRecommendTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DayRecommendTypeId"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private editor:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Editor"
    .end annotation
.end field

.field private endComment:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "EndComment"
    .end annotation
.end field

.field private forwardUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ForwardUrl"
    .end annotation
.end field

.field private pictureUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PictureUrl"
    .end annotation
.end field

.field private publishTime:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "PublishTime"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Title"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Body:Ljava/util/List;

    return-object v0
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getDayRecommendId()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendId:Ljava/lang/String;

    return-object v0
.end method

.method public getDayRecommendType()Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendType:Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;

    return-object v0
.end method

.method public getDayRecommendTypeId()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getEditor()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->editor:Ljava/lang/String;

    return-object v0
.end method

.method public getEndComment()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->endComment:Ljava/lang/String;

    return-object v0
.end method

.method public getForwardUrl()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->forwardUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$InfoBean;",
            ">;"
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Info:Ljava/util/List;

    return-object v0
.end method

.method public getMainOfficeWorkers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;",
            ">;"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->MainOfficeWorkers:Ljava/util/List;

    return-object v0
.end method

.method public getMovieSourceUrl()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MovieSourceUrlBean;",
            ">;"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->MovieSourceUrl:Ljava/util/List;

    return-object v0
.end method

.method public getMusic()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Music:Ljava/util/List;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->pictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishTime()Ljava/util/Date;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->publishTime:Ljava/util/Date;

    return-object v0
.end method

.method public getRelatedCommodity()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;",
            ">;"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->RelatedCommodity:Ljava/util/List;

    return-object v0
.end method

.method public getSourceUrl()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->SourceUrl:Ljava/util/List;

    return-object v0
.end method

.method public getTags()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Tags:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setBody(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;",
            ">;)V"
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Body:Ljava/util/List;

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->creationTime:Ljava/util/Date;

    return-void
.end method

.method public setDayRecommendId(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendId:Ljava/lang/String;

    return-void
.end method

.method public setDayRecommendType(Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendType:Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;

    return-void
.end method

.method public setDayRecommendTypeId(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->dayRecommendTypeId:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->description:Ljava/lang/String;

    return-void
.end method

.method public setEditor(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->editor:Ljava/lang/String;

    return-void
.end method

.method public setEndComment(Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->endComment:Ljava/lang/String;

    return-void
.end method

.method public setForwardUrl(Ljava/lang/String;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->forwardUrl:Ljava/lang/String;

    return-void
.end method

.method public setInfo(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$InfoBean;",
            ">;)V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Info:Ljava/util/List;

    return-void
.end method

.method public setMainOfficeWorkers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;",
            ">;)V"
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->MainOfficeWorkers:Ljava/util/List;

    return-void
.end method

.method public setMovieSourceUrl(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MovieSourceUrlBean;",
            ">;)V"
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->MovieSourceUrl:Ljava/util/List;

    return-void
.end method

.method public setMusic(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MusicBean;",
            ">;)V"
        }
    .end annotation

    .line 168
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Music:Ljava/util/List;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->pictureUrl:Ljava/lang/String;

    return-void
.end method

.method public setPublishTime(Ljava/util/Date;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->publishTime:Ljava/util/Date;

    return-void
.end method

.method public setRelatedCommodity(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;",
            ">;)V"
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->RelatedCommodity:Ljava/util/List;

    return-void
.end method

.method public setSourceUrl(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->SourceUrl:Ljava/util/List;

    return-void
.end method

.method public setTags(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->Tags:Ljava/util/List;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->title:Ljava/lang/String;

    return-void
.end method
