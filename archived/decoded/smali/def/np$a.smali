.class public Ldef/np$a;
.super Ljava/lang/Object;
.source "PreFillType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/np;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private aAX:Landroid/graphics/Bitmap$Config;

.field private final height:I

.field private weight:I

.field private final width:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p1}, Ldef/np$a;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 101
    iput v0, p0, Ldef/np$a;->weight:I

    if-lez p1, :cond_1

    if-lez p2, :cond_0

    .line 127
    iput p1, p0, Ldef/np$a;->width:I

    .line 128
    iput p2, p0, Ldef/np$a;->height:I

    return-void

    .line 125
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Height must be > 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 122
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Width must be > 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cC(I)Ldef/np$a;
    .locals 1

    if-lez p1, :cond_0

    .line 162
    iput p1, p0, Ldef/np$a;->weight:I

    return-object p0

    .line 160
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Weight must be > 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e(Landroid/graphics/Bitmap$Config;)Ldef/np$a;
    .locals 0
    .param p1    # Landroid/graphics/Bitmap$Config;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 138
    iput-object p1, p0, Ldef/np$a;->aAX:Landroid/graphics/Bitmap$Config;

    return-object p0
.end method

.method getConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 146
    iget-object v0, p0, Ldef/np$a;->aAX:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method yL()Ldef/np;
    .locals 5

    .line 170
    new-instance v0, Ldef/np;

    iget v1, p0, Ldef/np$a;->width:I

    iget v2, p0, Ldef/np$a;->height:I

    iget-object v3, p0, Ldef/np$a;->aAX:Landroid/graphics/Bitmap$Config;

    iget v4, p0, Ldef/np$a;->weight:I

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/np;-><init>(IILandroid/graphics/Bitmap$Config;I)V

    return-object v0
.end method
