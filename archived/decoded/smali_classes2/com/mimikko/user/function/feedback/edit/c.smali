.class public Lcom/mimikko/user/function/feedback/edit/c;
.super Ljava/lang/Object;
.source "FeedbackFileItem.java"

# interfaces
.implements Lcom/chad/library/adapter/base/entity/MultiItemEntity;


# static fields
.field public static final afr:I = 0x1

.field public static final doz:I = 0x2


# instance fields
.field private doA:Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

.field private doB:Z

.field private doC:Z

.field private doD:Z

.field private doE:Z

.field private doF:Ljava/lang/String;

.field private doG:Ljava/lang/String;

.field private doH:Z

.field private ze:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 34
    invoke-direct {p0, p1, v1, v0, v0}, Lcom/mimikko/user/function/feedback/edit/c;-><init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;ZZ)V

    return-void
.end method

.method public constructor <init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/mimikko/user/function/feedback/edit/c;-><init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;ZZ)V

    return-void
.end method

.method public constructor <init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;ZZ)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->ze:I

    .line 43
    iput-object p2, p0, Lcom/mimikko/user/function/feedback/edit/c;->doA:Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 44
    iput-boolean p3, p0, Lcom/mimikko/user/function/feedback/edit/c;->doB:Z

    .line 45
    iput-boolean p4, p0, Lcom/mimikko/user/function/feedback/edit/c;->doC:Z

    const/4 p1, 0x0

    .line 46
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doD:Z

    .line 47
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doE:Z

    .line 48
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doH:Z

    const-string p1, ""

    .line 49
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doF:Ljava/lang/String;

    const-string p1, ""

    .line 50
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doA:Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    return-object v0
.end method

.method public aAg()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doC:Z

    return v0
.end method

.method public aAh()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doD:Z

    return v0
.end method

.method public aAi()Z
    .locals 1

    .line 96
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doE:Z

    return v0
.end method

.method public aAj()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doF:Ljava/lang/String;

    return-object v0
.end method

.method public aAk()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doG:Ljava/lang/String;

    return-object v0
.end method

.method public aAl()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doH:Z

    return v0
.end method

.method public fo(Z)V
    .locals 0

    .line 76
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doB:Z

    return-void
.end method

.method public fp(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doC:Z

    return-void
.end method

.method public fq(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doD:Z

    return-void
.end method

.method public fr(Z)V
    .locals 0

    .line 100
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doE:Z

    return-void
.end method

.method public fs(Z)V
    .locals 0

    .line 124
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doH:Z

    return-void
.end method

.method public g(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doA:Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    return-void
.end method

.method public getItemType()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->ze:I

    return v0
.end method

.method public isDelete()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/edit/c;->doB:Z

    return v0
.end method

.method public kG(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doF:Ljava/lang/String;

    return-void
.end method

.method public kH(Ljava/lang/String;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->doG:Ljava/lang/String;

    return-void
.end method

.method public lG(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/c;->ze:I

    return-void
.end method
