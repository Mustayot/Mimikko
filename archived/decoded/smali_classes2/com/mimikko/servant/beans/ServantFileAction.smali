.class public Lcom/mimikko/servant/beans/ServantFileAction;
.super Ljava/lang/Object;
.source "ServantFileAction.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/beans/ServantFileAction;",
            ">;"
        }
    .end annotation
.end field

.field public static final HANDLER_LANGUAGE:Ljava/lang/String; = "language"

.field public static final HANDLER_LEVEL:Ljava/lang/String; = "level"

.field public static final HANDLER_REPAIR:Ljava/lang/String; = "repair"

.field public static final HANDLER_SERVANT:Ljava/lang/String; = "servant"

.field public static final HANDLER_SERVANT_APPEARANCE:Ljava/lang/String; = "servant_appearance"

.field public static final TAG_FOR_TEST:Ljava/lang/String; = "tag_for_test"


# instance fields
.field private handler:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private level:I

.field private md5:Ljava/lang/String;

.field private nickName:Ljava/lang/String;

.field private servantId:Ljava/lang/String;

.field private tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction$1;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantFileAction$1;-><init>()V

    sput-object v0, Lcom/mimikko/servant/beans/ServantFileAction;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 1
    .param p1    # Lcom/mimikko/servant/beans/ServantFileAction;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iget-object v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    .line 33
    iget-object v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    .line 34
    iget v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    iput v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    .line 35
    iget-object v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    .line 36
    iget-object v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    .line 37
    iget-object v0, p1, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    .line 38
    iget-object p1, p1, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 2

    .line 149
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;-><init>(Lcom/mimikko/servant/beans/ServantFileAction$1;)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    return v0
.end method

.method public getMd5()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public setHandler(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 92
    iput p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    return-void
.end method

.method public setMd5(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantFileAction{handler=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", language=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", level="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", tag=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", md5=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", nickName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", servantId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 126
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->handler:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 127
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->language:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 128
    iget p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->level:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->tag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 130
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->md5:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->servantId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 132
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantFileAction;->nickName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
