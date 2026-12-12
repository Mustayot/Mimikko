.class public Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;
.super Ljava/lang/Object;
.source "AlbumFile.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Ljava/lang/Comparable<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE_IMAGE:I = 0x1

.field public static final TYPE_VIDEO:I = 0x2

.field public static final cDI:I


# instance fields
.field private cDJ:Ljava/lang/String;

.field private cDK:I

.field private cDL:Ljava/lang/String;

.field private cDM:J

.field private cDN:J

.field private cDO:F

.field private cDP:F

.field private cDQ:J

.field private cDR:Ljava/lang/String;

.field private cDS:I

.field private cDT:Z

.field private cDU:Z

.field private mBucketName:Ljava/lang/String;

.field private mDuration:J

.field private mHeight:I

.field private mName:Ljava/lang/String;

.field private mPath:Ljava/lang/String;

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 336
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 111
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 111
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    .line 289
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mName:Ljava/lang/String;

    .line 291
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDJ:Ljava/lang/String;

    .line 292
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDK:I

    .line 293
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mBucketName:Ljava/lang/String;

    .line 294
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDL:Ljava/lang/String;

    .line 295
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDM:J

    .line 296
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDN:J

    .line 297
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDO:F

    .line 298
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDP:F

    .line 299
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDQ:J

    .line 300
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mDuration:J

    .line 301
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDR:Ljava/lang/String;

    .line 302
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mWidth:I

    .line 303
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mHeight:I

    .line 304
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDS:I

    .line 305
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDT:Z

    .line 306
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)I
    .locals 4

    .line 118
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->apX()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->apX()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x7fffffff

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const p1, 0x7fffffff

    return p1

    :cond_0
    const-wide/32 v2, -0x7fffffff

    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    const p1, -0x7fffffff

    return p1

    :cond_1
    long-to-int p1, v0

    return p1
.end method

.method public apW()I
    .locals 1

    .line 168
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDK:I

    return v0
.end method

.method public apX()J
    .locals 2

    .line 192
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDM:J

    return-wide v0
.end method

.method public apY()J
    .locals 2

    .line 200
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDN:J

    return-wide v0
.end method

.method public apZ()F
    .locals 1

    .line 208
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDO:F

    return v0
.end method

.method public aqa()F
    .locals 1

    .line 216
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDP:F

    return v0
.end method

.method public aqb()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDR:Ljava/lang/String;

    return-object v0
.end method

.method public aqc()I
    .locals 1

    .line 265
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDS:I

    return v0
.end method

.method public bf(F)V
    .locals 0

    .line 212
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDO:F

    return-void
.end method

.method public bg(F)V
    .locals 0

    .line 220
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDP:F

    return-void
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->a(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)I

    move-result p1

    return p1
.end method

.method public cq(J)V
    .locals 0

    .line 196
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDM:J

    return-void
.end method

.method public cr(J)V
    .locals 0

    .line 204
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDN:J

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 129
    move-object v0, p1

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 130
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 134
    :cond_0
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getBucketName()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mBucketName:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 232
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mDuration:J

    return-wide v0
.end method

.method public getHeight()I
    .locals 1

    .line 256
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mHeight:I

    return v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDL:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()J
    .locals 2

    .line 224
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDQ:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDJ:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 248
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mWidth:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDK:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public ho(Ljava/lang/String;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDR:Ljava/lang/String;

    return-void
.end method

.method public isChecked()Z
    .locals 1

    .line 273
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDT:Z

    return v0
.end method

.method public isEnable()Z
    .locals 1

    .line 281
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    return v0
.end method

.method public mt(I)V
    .locals 0

    .line 172
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDK:I

    return-void
.end method

.method public mu(I)V
    .locals 0

    .line 269
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDS:I

    return-void
.end method

.method public setBucketName(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mBucketName:Ljava/lang/String;

    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    .line 277
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDT:Z

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    .line 236
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mDuration:J

    return-void
.end method

.method public setEnable(Z)V
    .locals 0

    .line 285
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 260
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mHeight:I

    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDL:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mName:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    return-void
.end method

.method public setSize(J)V
    .locals 0

    .line 228
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDQ:J

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDJ:Ljava/lang/String;

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 252
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mWidth:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 311
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 312
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 313
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDJ:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 314
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDK:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 315
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mBucketName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 316
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 317
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDM:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 318
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDN:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 319
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDO:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 320
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDP:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 321
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDQ:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 322
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mDuration:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 323
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDR:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 324
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 325
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 326
    iget p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDS:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 327
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDT:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 328
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cDU:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
