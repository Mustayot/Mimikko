.class final Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$1;
.super Ljava/lang/Object;
.source "Widget.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
    .locals 1

    .line 331
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 328
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$1;->B(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object p1

    return-object p1
.end method

.method public mN(I)[Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;
    .locals 0

    .line 336
    new-array p1, p1, [Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 328
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle$1;->mN(I)[Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object p1

    return-object p1
.end method
