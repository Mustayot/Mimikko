.class final Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;
.super Ljava/lang/Object;
.source "Widget.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public A(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .locals 1

    .line 171
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 168
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;->A(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    move-result-object p1

    return-object p1
.end method

.method public mI(I)[Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .locals 0

    .line 176
    new-array p1, p1, [Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 168
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$1;->mI(I)[Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    move-result-object p1

    return-object p1
.end method
