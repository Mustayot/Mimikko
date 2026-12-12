.class public Ldef/blk;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/blk$g;,
        Ldef/blk$e;,
        Ldef/blk$d;,
        Ldef/blk$a;,
        Ldef/blk$f;,
        Ldef/blk$c;,
        Ldef/blk$b;
    }
.end annotation


# instance fields
.field private Body:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$a;",
            ">;"
        }
    .end annotation
.end field

.field private DayRecommendTypeId:Ljava/lang/String;

.field private Description:Ljava/lang/String;

.field private Info:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$c;",
            ">;"
        }
    .end annotation
.end field

.field private MainOfficeWorkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$d;",
            ">;"
        }
    .end annotation
.end field

.field private MovieSourceUrl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$e;",
            ">;"
        }
    .end annotation
.end field

.field private Music:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$f;",
            ">;"
        }
    .end annotation
.end field

.field private PictureUrl:Ljava/lang/String;

.field private RelatedCommodity:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/blk$g;",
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

.field private bHO:Ljava/lang/String;

.field private drA:Ljava/util/Date;

.field private drB:Ljava/util/Date;

.field private drC:Ljava/lang/String;

.field private drD:Ljava/lang/String;

.field private drE:Ldef/blk$b;

.field private dry:Ljava/lang/String;

.field private drz:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/blk$b;)V
    .locals 0

    .line 139
    iput-object p1, p0, Ldef/blk;->drE:Ldef/blk$b;

    return-void
.end method

.method public aBx()Ldef/blk$b;
    .locals 1

    .line 135
    iget-object v0, p0, Ldef/blk;->drE:Ldef/blk$b;

    return-object v0
.end method

.method public getBody()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$a;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Ldef/blk;->Body:Ljava/util/List;

    return-object v0
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/blk;->drA:Ljava/util/Date;

    return-object v0
.end method

.method public getDayRecommendId()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Ldef/blk;->dry:Ljava/lang/String;

    return-object v0
.end method

.method public getDayRecommendTypeId()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Ldef/blk;->DayRecommendTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Ldef/blk;->Description:Ljava/lang/String;

    return-object v0
.end method

.method public getEditor()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/blk;->bHO:Ljava/lang/String;

    return-object v0
.end method

.method public getEndComment()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Ldef/blk;->drC:Ljava/lang/String;

    return-object v0
.end method

.method public getForwardUrl()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Ldef/blk;->drD:Ljava/lang/String;

    return-object v0
.end method

.method public getInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$c;",
            ">;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Ldef/blk;->Info:Ljava/util/List;

    return-object v0
.end method

.method public getMainOfficeWorkers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$d;",
            ">;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Ldef/blk;->MainOfficeWorkers:Ljava/util/List;

    return-object v0
.end method

.method public getMovieSourceUrl()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$e;",
            ">;"
        }
    .end annotation

    .line 191
    iget-object v0, p0, Ldef/blk;->MovieSourceUrl:Ljava/util/List;

    return-object v0
.end method

.method public getMusic()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$f;",
            ">;"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Ldef/blk;->Music:Ljava/util/List;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Ldef/blk;->PictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishTime()Ljava/util/Date;
    .locals 1

    .line 103
    iget-object v0, p0, Ldef/blk;->drB:Ljava/util/Date;

    return-object v0
.end method

.method public getRelatedCommodity()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/blk$g;",
            ">;"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Ldef/blk;->RelatedCommodity:Ljava/util/List;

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

    .line 183
    iget-object v0, p0, Ldef/blk;->SourceUrl:Ljava/util/List;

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

    .line 167
    iget-object v0, p0, Ldef/blk;->Tags:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/blk;->drz:Ljava/lang/String;

    return-object v0
.end method

.method public setBody(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$a;",
            ">;)V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Ldef/blk;->Body:Ljava/util/List;

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 99
    iput-object p1, p0, Ldef/blk;->drA:Ljava/util/Date;

    return-void
.end method

.method public setDayRecommendId(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Ldef/blk;->dry:Ljava/lang/String;

    return-void
.end method

.method public setDayRecommendTypeId(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ldef/blk;->DayRecommendTypeId:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Ldef/blk;->Description:Ljava/lang/String;

    return-void
.end method

.method public setEditor(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Ldef/blk;->bHO:Ljava/lang/String;

    return-void
.end method

.method public setEndComment(Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Ldef/blk;->drC:Ljava/lang/String;

    return-void
.end method

.method public setForwardUrl(Ljava/lang/String;)V
    .locals 0

    .line 131
    iput-object p1, p0, Ldef/blk;->drD:Ljava/lang/String;

    return-void
.end method

.method public setInfo(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$c;",
            ">;)V"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Ldef/blk;->Info:Ljava/util/List;

    return-void
.end method

.method public setMainOfficeWorkers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$d;",
            ">;)V"
        }
    .end annotation

    .line 179
    iput-object p1, p0, Ldef/blk;->MainOfficeWorkers:Ljava/util/List;

    return-void
.end method

.method public setMovieSourceUrl(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$e;",
            ">;)V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Ldef/blk;->MovieSourceUrl:Ljava/util/List;

    return-void
.end method

.method public setMusic(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$f;",
            ">;)V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Ldef/blk;->Music:Ljava/util/List;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/blk;->PictureUrl:Ljava/lang/String;

    return-void
.end method

.method public setPublishTime(Ljava/util/Date;)V
    .locals 0

    .line 107
    iput-object p1, p0, Ldef/blk;->drB:Ljava/util/Date;

    return-void
.end method

.method public setRelatedCommodity(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blk$g;",
            ">;)V"
        }
    .end annotation

    .line 203
    iput-object p1, p0, Ldef/blk;->RelatedCommodity:Ljava/util/List;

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

    .line 187
    iput-object p1, p0, Ldef/blk;->SourceUrl:Ljava/util/List;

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

    .line 171
    iput-object p1, p0, Ldef/blk;->Tags:Ljava/util/List;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Ldef/blk;->drz:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DailySuggestionModel{DayRecommendId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->dry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", DayRecommendTypeId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->DayRecommendTypeId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", Title=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->drz:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", PictureUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->PictureUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", Editor=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->bHO:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", CreationTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->drA:Ljava/util/Date;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", PublishTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->drB:Ljava/util/Date;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", Description=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->Description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", EndComment=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->drC:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", ForwardUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk;->drD:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", DayRecommendType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->drE:Ldef/blk$b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->Info:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Music="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->Music:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->Body:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->Tags:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", MainOfficeWorkers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->MainOfficeWorkers:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", SourceUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->SourceUrl:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", MovieSourceUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->MovieSourceUrl:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", RelatedCommodity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk;->RelatedCommodity:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
