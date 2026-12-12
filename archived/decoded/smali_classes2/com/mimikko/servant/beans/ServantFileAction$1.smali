.class final Lcom/mimikko/servant/beans/ServantFileAction$1;
.super Ljava/lang/Object;
.source "ServantFileAction.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/beans/ServantFileAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/servant/beans/ServantFileAction;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 1

    .line 54
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v0, p1}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/beans/ServantFileAction$1;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 0

    .line 59
    new-array p1, p1, [Lcom/mimikko/servant/beans/ServantFileAction;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/beans/ServantFileAction$1;->newArray(I)[Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p1

    return-object p1
.end method
