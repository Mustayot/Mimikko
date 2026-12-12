.class Lcom/mimikko/schedule/utils/audiopicker/BaseFile;
.super Ljava/lang/Object;
.source "BaseFile.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/schedule/utils/audiopicker/BaseFile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bucketName:Ljava/lang/String;

.field private cCk:Z

.field private ddV:Ljava/lang/String;

.field private ddW:J

.field private id:J

.field private name:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private size:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile$1;

    invoke-direct {v0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile$1;-><init>()V

    sput-object v0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J
    .locals 0

    .line 12
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->id:J

    return-wide p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Z)Z
    .locals 0

    .line 12
    iput-boolean p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->cCk:Z

    return p1
.end method

.method static synthetic b(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J
    .locals 0

    .line 12
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->size:J

    return-wide p1
.end method

.method static synthetic b(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J
    .locals 0

    .line 12
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddW:J

    return-wide p1
.end method

.method static synthetic c(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddV:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic d(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->bucketName:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public axj()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddV:Ljava/lang/String;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 51
    :cond_0
    instance-of v0, p1, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 55
    :cond_1
    check-cast p1, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    .line 56
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getBucketName()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->bucketName:Ljava/lang/String;

    return-object v0
.end method

.method public getDate()J
    .locals 2

    .line 113
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddW:J

    return-wide v0
.end method

.method public getId()J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->id:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()J
    .locals 2

    .line 89
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->size:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->cCk:Z

    return v0
.end method

.method public ja(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddV:Ljava/lang/String;

    return-void
.end method

.method public setBucketName(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->bucketName:Ljava/lang/String;

    return-void
.end method

.method public setDate(J)V
    .locals 0

    .line 117
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddW:J

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 69
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->id:J

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->name:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->cCk:Z

    return-void
.end method

.method public setSize(J)V
    .locals 0

    .line 93
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->size:J

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 130
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->id:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 131
    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 132
    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 133
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->size:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 134
    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddV:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 135
    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->bucketName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 136
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ddW:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 137
    iget-boolean p2, p0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->cCk:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
