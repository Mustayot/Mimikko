.class final Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$1;
.super Ljava/lang/Object;
.source "FileTaskInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public I(Landroid/os/Parcel;)Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
    .locals 1

    .line 165
    new-instance v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-direct {v0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$1;->I(Landroid/os/Parcel;)Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$1;->oL(I)[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object p1

    return-object p1
.end method

.method public oL(I)[Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
    .locals 0

    .line 170
    new-array p1, p1, [Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-object p1
.end method
