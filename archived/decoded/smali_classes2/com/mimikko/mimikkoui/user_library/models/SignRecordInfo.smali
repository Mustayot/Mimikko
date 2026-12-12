.class public Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;
.super Ljava/lang/Object;
.source "SignRecordInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cZk:J

.field private cZl:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZk:J

    .line 18
    iput-wide p3, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZl:J

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZk:J

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZl:J

    return-void
.end method


# virtual methods
.method public avy()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZk:J

    return-wide v0
.end method

.method public avz()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZl:J

    return-wide v0
.end method

.method public cG(J)V
    .locals 0

    .line 26
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZk:J

    return-void
.end method

.method public cH(J)V
    .locals 0

    .line 34
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZl:J

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZk:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 45
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->cZl:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method
