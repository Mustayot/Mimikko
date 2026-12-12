.class Ldef/ia$4;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/jc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->ae(II)Ldef/hs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqI:Ldef/ia;

.field private final aqJ:I

.field final synthetic aqK:I

.field final synthetic aqL:I


# direct methods
.method constructor <init>(Ldef/ia;II)V
    .locals 0

    .line 250
    iput-object p1, p0, Ldef/ia$4;->aqI:Ldef/ia;

    iput p2, p0, Ldef/ia$4;->aqK:I

    iput p3, p0, Ldef/ia$4;->aqL:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 252
    iget p1, p0, Ldef/ia$4;->aqK:I

    iget p2, p0, Ldef/ia$4;->aqL:I

    sub-int/2addr p1, p2

    iput p1, p0, Ldef/ia$4;->aqJ:I

    return-void
.end method


# virtual methods
.method public getAsInt()I
    .locals 3

    .line 256
    iget v0, p0, Ldef/ia$4;->aqJ:I

    if-gez v0, :cond_1

    .line 260
    :cond_0
    iget-object v0, p0, Ldef/ia$4;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    .line 261
    iget v1, p0, Ldef/ia$4;->aqL:I

    if-ge v1, v0, :cond_0

    iget v1, p0, Ldef/ia$4;->aqK:I

    if-ge v0, v1, :cond_0

    return v0

    .line 264
    :cond_1
    iget v0, p0, Ldef/ia$4;->aqL:I

    iget-object v1, p0, Ldef/ia$4;->aqI:Ldef/ia;

    invoke-static {v1}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v1

    iget v2, p0, Ldef/ia$4;->aqJ:I

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method
