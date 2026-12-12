.class final Lcom/android/launcher3/PagedView$SavedState$1;
.super Ljava/lang/Object;
.source "PagedView.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/PagedView$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/launcher3/PagedView$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2046
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public au(I)[Lcom/android/launcher3/PagedView$SavedState;
    .locals 0

    .line 2052
    new-array p1, p1, [Lcom/android/launcher3/PagedView$SavedState;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 2046
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView$SavedState$1;->f(Landroid/os/Parcel;)Lcom/android/launcher3/PagedView$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public f(Landroid/os/Parcel;)Lcom/android/launcher3/PagedView$SavedState;
    .locals 1

    .line 2048
    new-instance v0, Lcom/android/launcher3/PagedView$SavedState;

    invoke-direct {v0, p1}, Lcom/android/launcher3/PagedView$SavedState;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 2046
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView$SavedState$1;->au(I)[Lcom/android/launcher3/PagedView$SavedState;

    move-result-object p1

    return-object p1
.end method
