.class final Lcom/mimikko/user/function/task/UserInfoModel$1;
.super Ljava/lang/Object;
.source "UserInfoModel.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/task/UserInfoModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/user/function/task/UserInfoModel;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public J(Landroid/os/Parcel;)Lcom/mimikko/user/function/task/UserInfoModel;
    .locals 1

    .line 43
    new-instance v0, Lcom/mimikko/user/function/task/UserInfoModel;

    invoke-direct {v0, p1}, Lcom/mimikko/user/function/task/UserInfoModel;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/task/UserInfoModel$1;->J(Landroid/os/Parcel;)Lcom/mimikko/user/function/task/UserInfoModel;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/task/UserInfoModel$1;->pn(I)[Lcom/mimikko/user/function/task/UserInfoModel;

    move-result-object p1

    return-object p1
.end method

.method public pn(I)[Lcom/mimikko/user/function/task/UserInfoModel;
    .locals 0

    .line 48
    new-array p1, p1, [Lcom/mimikko/user/function/task/UserInfoModel;

    return-object p1
.end method
