.class public Lcom/mimikko/mimikkoui/photo_process/durban/Controller;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/photo_process/durban/Controller;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cHo:Z

.field private cHp:Z

.field private cHq:Z

.field private cHr:Z

.field private enable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->enable:Z

    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHo:Z

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHp:Z

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHq:Z

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHr:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->a(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->enable:Z

    .line 78
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->b(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHo:Z

    .line 79
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->c(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHp:Z

    .line 80
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->d(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHq:Z

    .line 81
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->e(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHr:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)V

    return-void
.end method

.method public static ark()Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 2

    .line 65
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;)V

    return-object v0
.end method


# virtual methods
.method public arl()Z
    .locals 1

    .line 89
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHo:Z

    return v0
.end method

.method public arm()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHp:Z

    return v0
.end method

.method public arn()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHq:Z

    return v0
.end method

.method public aro()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHr:Z

    return v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnable()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->enable:Z

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 37
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->enable:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 38
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHo:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 39
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHp:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 40
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHq:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 41
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->cHr:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
