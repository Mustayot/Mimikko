.class public Ldef/lk;
.super Ljava/lang/Object;
.source "GifHeader.java"


# static fields
.field public static final awu:I = 0x0

.field public static final awv:I = -0x1


# instance fields
.field awA:Z

.field awB:I

.field awC:I

.field awD:I

.field awE:I

.field aww:[I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field awx:I

.field awy:Ldef/lj;

.field final awz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/lj;",
            ">;"
        }
    .end annotation
.end field

.field bgColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field height:I

.field status:I

.field width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Ldef/lk;->aww:[I

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Ldef/lk;->status:I

    .line 26
    iput v0, p0, Ldef/lk;->awx:I

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/lk;->awz:Ljava/util/List;

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Ldef/lk;->awE:I

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    .line 54
    iget v0, p0, Ldef/lk;->height:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 70
    iget v0, p0, Ldef/lk;->status:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 58
    iget v0, p0, Ldef/lk;->width:I

    return v0
.end method

.method public wF()I
    .locals 1

    .line 62
    iget v0, p0, Ldef/lk;->awx:I

    return v0
.end method
