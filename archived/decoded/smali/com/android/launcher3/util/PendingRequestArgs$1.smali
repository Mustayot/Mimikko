.class final Lcom/android/launcher3/util/PendingRequestArgs$1;
.super Ljava/lang/Object;
.source "PendingRequestArgs.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/PendingRequestArgs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/launcher3/util/PendingRequestArgs;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bI(I)[Lcom/android/launcher3/util/PendingRequestArgs;
    .locals 0

    .line 117
    new-array p1, p1, [Lcom/android/launcher3/util/PendingRequestArgs;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/PendingRequestArgs$1;->k(Landroid/os/Parcel;)Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object p1

    return-object p1
.end method

.method public k(Landroid/os/Parcel;)Lcom/android/launcher3/util/PendingRequestArgs;
    .locals 1

    .line 113
    new-instance v0, Lcom/android/launcher3/util/PendingRequestArgs;

    invoke-direct {v0, p1}, Lcom/android/launcher3/util/PendingRequestArgs;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/PendingRequestArgs$1;->bI(I)[Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object p1

    return-object p1
.end method
