.class final Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState$1;
.super Ljava/lang/Object;
.source "AbsorbNestedScrollView.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1960
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 1960
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState$1;->e(Landroid/os/Parcel;)Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public e(Landroid/os/Parcel;)Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;
    .locals 1

    .line 1963
    new-instance v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    invoke-direct {v0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1960
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState$1;->v(I)[Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public v(I)[Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;
    .locals 0

    .line 1968
    new-array p1, p1, [Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    return-object p1
.end method
