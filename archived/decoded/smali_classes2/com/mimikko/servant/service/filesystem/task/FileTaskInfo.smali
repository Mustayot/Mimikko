.class public Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
.super Ljava/lang/Object;
.source "FileTaskInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;,
        Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private djD:Landroid/os/Parcelable;

.field private djE:Ljava/lang/String;

.field private djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

.field private djG:J

.field private djH:J

.field private djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

.field private id:I

.field private md5:Ljava/lang/String;

.field private tag:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 162
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$1;

    invoke-direct {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$1;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 5

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->id:I

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    .line 151
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djD:Landroid/os/Parcelable;

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 154
    :cond_0
    invoke-static {}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v3

    aget-object v0, v3, v0

    :goto_0
    iput-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djG:J

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djH:J

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    .line 158
    :cond_1
    invoke-static {}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->values()[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v1

    aget-object v1, v1, v0

    :goto_1
    iput-object v1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->md5:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    .line 45
    sget-object p1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PREPARE_BEGIN:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-void
.end method

.method public ayB()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    return-object v0
.end method

.method public ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    return-object v0
.end method

.method public ayD()J
    .locals 2

    .line 89
    iget-wide v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djG:J

    return-wide v0
.end method

.method public ayE()J
    .locals 2

    .line 97
    iget-wide v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djH:J

    return-wide v0
.end method

.method public ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    return-object v0
.end method

.method public ayG()Landroid/os/Parcelable;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djD:Landroid/os/Parcelable;

    return-object v0
.end method

.method public b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    return-void
.end method

.method public cP(J)V
    .locals 0

    .line 93
    iput-wide p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djG:J

    return-void
.end method

.method public cQ(J)V
    .locals 0

    .line 101
    iput-wide p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djH:J

    return-void
.end method

.method public d(Landroid/os/Parcelable;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djD:Landroid/os/Parcelable;

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getId()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->id:I

    return v0
.end method

.method public getMd5()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    return-object v0
.end method

.method public jN(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->id:I

    return-void
.end method

.method public setMd5(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->md5:Ljava/lang/String;

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FileTaskInfo{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", url=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", tag=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", obj="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djD:Landroid/os/Parcelable;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", savePath=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", type="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", countLength="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djG:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", readLength="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djH:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", md5=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->md5:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 135
    iget v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->id:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djD:Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 139
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djE:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 140
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const/4 v0, -0x1

    if-nez p2, :cond_0

    const/4 p2, -0x1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djF:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->ordinal()I

    move-result p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    iget-wide v1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djG:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 142
    iget-wide v1, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djH:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 143
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->djI:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    iget-object p2, p0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->md5:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
