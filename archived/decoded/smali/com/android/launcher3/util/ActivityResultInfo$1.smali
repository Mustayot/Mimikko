.class final Lcom/android/launcher3/util/ActivityResultInfo$1;
.super Ljava/lang/Object;
.source "ActivityResultInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/ActivityResultInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/launcher3/util/ActivityResultInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bA(I)[Lcom/android/launcher3/util/ActivityResultInfo;
    .locals 0

    .line 67
    new-array p1, p1, [Lcom/android/launcher3/util/ActivityResultInfo;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/ActivityResultInfo$1;->i(Landroid/os/Parcel;)Lcom/android/launcher3/util/ActivityResultInfo;

    move-result-object p1

    return-object p1
.end method

.method public i(Landroid/os/Parcel;)Lcom/android/launcher3/util/ActivityResultInfo;
    .locals 2

    .line 63
    new-instance v0, Lcom/android/launcher3/util/ActivityResultInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/launcher3/util/ActivityResultInfo;-><init>(Landroid/os/Parcel;Lcom/android/launcher3/util/ActivityResultInfo$1;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/ActivityResultInfo$1;->bA(I)[Lcom/android/launcher3/util/ActivityResultInfo;

    move-result-object p1

    return-object p1
.end method
