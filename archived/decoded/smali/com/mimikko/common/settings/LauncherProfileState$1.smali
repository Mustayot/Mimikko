.class final Lcom/mimikko/common/settings/LauncherProfileState$1;
.super Ljava/lang/Object;
.source "LauncherProfileState.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/settings/LauncherProfileState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/common/settings/LauncherProfileState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 24
    invoke-virtual {p0, p1}, Lcom/mimikko/common/settings/LauncherProfileState$1;->v(Landroid/os/Parcel;)Lcom/mimikko/common/settings/LauncherProfileState;

    move-result-object p1

    return-object p1
.end method

.method public jn(I)[Lcom/mimikko/common/settings/LauncherProfileState;
    .locals 0

    .line 32
    new-array p1, p1, [Lcom/mimikko/common/settings/LauncherProfileState;

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 24
    invoke-virtual {p0, p1}, Lcom/mimikko/common/settings/LauncherProfileState$1;->jn(I)[Lcom/mimikko/common/settings/LauncherProfileState;

    move-result-object p1

    return-object p1
.end method

.method public v(Landroid/os/Parcel;)Lcom/mimikko/common/settings/LauncherProfileState;
    .locals 1

    .line 27
    new-instance v0, Lcom/mimikko/common/settings/LauncherProfileState;

    invoke-direct {v0, p1}, Lcom/mimikko/common/settings/LauncherProfileState;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method
