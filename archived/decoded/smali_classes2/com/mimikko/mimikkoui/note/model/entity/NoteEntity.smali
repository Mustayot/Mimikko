.class public Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
.super Ljava/lang/Object;
.source "NoteEntity.java"


# instance fields
.field private cate:I

.field private childNum:I

.field private contentId:J

.field private createTime:J

.field private deleted:Z

.field private flag:I

.field private id:Ljava/lang/Long;

.field private letterId:Ljava/lang/String;

.field private locked:Z

.field private parentId:J

.field private path:Ljava/lang/String;

.field private tag:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private type:I

.field private updateTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;JJIJLjava/lang/String;IJLjava/lang/String;IZZILjava/lang/String;)V
    .locals 3

    move-object v0, p0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 81
    iput-object v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->id:Ljava/lang/Long;

    move-object v1, p2

    .line 82
    iput-object v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->title:Ljava/lang/String;

    move-wide v1, p3

    .line 83
    iput-wide v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->createTime:J

    move-wide v1, p5

    .line 84
    iput-wide v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->updateTime:J

    move v1, p7

    .line 85
    iput v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->type:I

    move-wide v1, p8

    .line 86
    iput-wide v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->parentId:J

    move-object v1, p10

    .line 87
    iput-object v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->path:Ljava/lang/String;

    move v1, p11

    .line 88
    iput v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->childNum:I

    move-wide v1, p12

    .line 89
    iput-wide v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->contentId:J

    move-object/from16 v1, p14

    .line 90
    iput-object v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->letterId:Ljava/lang/String;

    move/from16 v1, p15

    .line 91
    iput v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->cate:I

    move/from16 v1, p16

    .line 92
    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->deleted:Z

    move/from16 v1, p17

    .line 93
    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->locked:Z

    move/from16 v1, p18

    .line 94
    iput v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->flag:I

    move-object/from16 v1, p19

    .line 95
    iput-object v1, v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCate()I
    .locals 1

    .line 183
    iget v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->cate:I

    return v0
.end method

.method public getChildNum()I
    .locals 1

    .line 159
    iget v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->childNum:I

    return v0
.end method

.method public getContentId()J
    .locals 2

    .line 167
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->contentId:J

    return-wide v0
.end method

.method public getCreateTime()J
    .locals 2

    .line 119
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->createTime:J

    return-wide v0
.end method

.method public getDeleted()Z
    .locals 1

    .line 191
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->deleted:Z

    return v0
.end method

.method public getFlag()I
    .locals 1

    .line 207
    iget v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->flag:I

    return v0
.end method

.method public getId()Ljava/lang/Long;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public getLetterId()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->letterId:Ljava/lang/String;

    return-object v0
.end method

.method public getLocked()Z
    .locals 1

    .line 199
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->locked:Z

    return v0
.end method

.method public getParentId()J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->parentId:J

    return-wide v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 135
    iget v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->type:I

    return v0
.end method

.method public getUpdateTime()J
    .locals 2

    .line 127
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->updateTime:J

    return-wide v0
.end method

.method public setCate(I)V
    .locals 0

    .line 187
    iput p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->cate:I

    return-void
.end method

.method public setChildNum(I)V
    .locals 0

    .line 163
    iput p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->childNum:I

    return-void
.end method

.method public setContentId(J)V
    .locals 0

    .line 171
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->contentId:J

    return-void
.end method

.method public setCreateTime(J)V
    .locals 0

    .line 123
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->createTime:J

    return-void
.end method

.method public setDeleted(Z)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->deleted:Z

    return-void
.end method

.method public setFlag(I)V
    .locals 0

    .line 211
    iput p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->flag:I

    return-void
.end method

.method public setId(Ljava/lang/Long;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->id:Ljava/lang/Long;

    return-void
.end method

.method public setLetterId(Ljava/lang/String;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->letterId:Ljava/lang/String;

    return-void
.end method

.method public setLocked(Z)V
    .locals 0

    .line 203
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->locked:Z

    return-void
.end method

.method public setParentId(J)V
    .locals 0

    .line 147
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->parentId:J

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->path:Ljava/lang/String;

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->tag:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 139
    iput p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->type:I

    return-void
.end method

.method public setUpdateTime(J)V
    .locals 0

    .line 131
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->updateTime:J

    return-void
.end method
