.class public Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
.super Ljava/lang/Object;
.source "WallpaperLibItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field private cover:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private position:I

.field private title:Ljava/lang/String;

.field private type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 71
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$1;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$1;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->id:Ljava/lang/String;

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->cover:Ljava/lang/String;

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->title:Ljava/lang/String;

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->valueOf(Ljava/lang/String;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->valueOf(Ljava/lang/String;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->position:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;I)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->id:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->cover:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->title:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 43
    iput-object p5, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    .line 44
    iput p6, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->position:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getContentType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-object v0
.end method

.method public getCover()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->position:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-object v0
.end method

.method public setContentType(Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-void
.end method

.method public setCover(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->cover:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->id:Ljava/lang/String;

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 128
    iput p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->position:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 58
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->cover:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->type:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->contentType:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    invoke-virtual {p2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 63
    iget p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->position:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
