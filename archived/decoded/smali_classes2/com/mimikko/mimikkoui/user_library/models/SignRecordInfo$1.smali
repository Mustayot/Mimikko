.class final Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo$1;
.super Ljava/lang/Object;
.source "SignRecordInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public F(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;
    .locals 1

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 56
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo$1;->F(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 56
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo$1;->ok(I)[Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    move-result-object p1

    return-object p1
.end method

.method public ok(I)[Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;
    .locals 0

    .line 64
    new-array p1, p1, [Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    return-object p1
.end method
