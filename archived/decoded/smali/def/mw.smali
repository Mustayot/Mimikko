.class final Ldef/mw;
.super Ljava/lang/Object;
.source "SizeStrategy.java"

# interfaces
.implements Ldef/ms;


# annotations
.annotation build Landroid/support/annotation/RequiresApi;
    value = 0x13
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/mw$a;,
        Ldef/mw$b;
    }
.end annotation


# static fields
.field private static final aBw:I = 0x8


# instance fields
.field private final aAV:Ldef/mo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/mo<",
            "Ldef/mw$a;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final aBF:Ldef/mw$b;

.field private final aBG:Ljava/util/NavigableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/NavigableMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ldef/mw$b;

    invoke-direct {v0}, Ldef/mw$b;-><init>()V

    iput-object v0, p0, Ldef/mw;->aBF:Ldef/mw$b;

    .line 22
    new-instance v0, Ldef/mo;

    invoke-direct {v0}, Ldef/mo;-><init>()V

    iput-object v0, p0, Ldef/mw;->aAV:Ldef/mo;

    .line 23
    new-instance v0, Ldef/mu;

    invoke-direct {v0}, Ldef/mu;-><init>()V

    iput-object v0, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    return-void
.end method

.method static cy(I)Ljava/lang/String;
    .locals 2

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private d(Ljava/lang/Integer;)V
    .locals 3

    .line 71
    iget-object v0, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    invoke-interface {v0, p1}, Ljava/util/NavigableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 72
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 73
    iget-object v0, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    invoke-interface {v0, p1}, Ljava/util/NavigableMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 75
    :cond_0
    iget-object v1, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, p1, v0}, Ljava/util/NavigableMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private static q(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 0

    .line 101
    invoke-static {p0}, Ldef/rz;->z(Landroid/graphics/Bitmap;)I

    move-result p0

    .line 102
    invoke-static {p0}, Ldef/mw;->cy(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public b(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 39
    invoke-static {p1, p2, p3}, Ldef/rz;->i(IILandroid/graphics/Bitmap$Config;)I

    move-result v0

    .line 40
    iget-object v1, p0, Ldef/mw;->aBF:Ldef/mw$b;

    invoke-virtual {v1, v0}, Ldef/mw$b;->cz(I)Ldef/mw$a;

    move-result-object v1

    .line 42
    iget-object v2, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/NavigableMap;->ceilingKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    .line 43
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v0, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    mul-int/lit8 v0, v0, 0x8

    if-gt v3, v0, :cond_0

    .line 44
    iget-object v0, p0, Ldef/mw;->aBF:Ldef/mw$b;

    invoke-virtual {v0, v1}, Ldef/mw$b;->a(Ldef/mt;)V

    .line 45
    iget-object v0, p0, Ldef/mw;->aBF:Ldef/mw$b;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/mw$b;->cz(I)Ldef/mw$a;

    move-result-object v1

    .line 50
    :cond_0
    iget-object v0, p0, Ldef/mw;->aAV:Ldef/mo;

    invoke-virtual {v0, v1}, Ldef/mo;->b(Ldef/mt;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/Bitmap;->reconfigure(IILandroid/graphics/Bitmap$Config;)V

    .line 53
    invoke-direct {p0, v2}, Ldef/mw;->d(Ljava/lang/Integer;)V

    :cond_1
    return-object v0
.end method

.method public c(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    .locals 0

    .line 86
    invoke-static {p1, p2, p3}, Ldef/rz;->i(IILandroid/graphics/Bitmap$Config;)I

    move-result p1

    .line 87
    invoke-static {p1}, Ldef/mw;->cy(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public n(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 27
    invoke-static {p1}, Ldef/rz;->z(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 28
    iget-object v1, p0, Ldef/mw;->aBF:Ldef/mw$b;

    invoke-virtual {v1, v0}, Ldef/mw$b;->cz(I)Ldef/mw$a;

    move-result-object v0

    .line 30
    iget-object v1, p0, Ldef/mw;->aAV:Ldef/mo;

    invoke-virtual {v1, v0, p1}, Ldef/mo;->a(Ldef/mt;Ljava/lang/Object;)V

    .line 32
    iget-object p1, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    iget v1, v0, Ldef/mw$a;->size:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/NavigableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 33
    iget-object v1, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    iget v0, v0, Ldef/mw$a;->size:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr v2, p1

    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/NavigableMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public o(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 0

    .line 81
    invoke-static {p1}, Ldef/mw;->q(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public p(Landroid/graphics/Bitmap;)I
    .locals 0

    .line 92
    invoke-static {p1}, Ldef/rz;->z(Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SizeStrategy:\n  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/mw;->aAV:Ldef/mo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\n  SortedSizes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/mw;->aBG:Ljava/util/NavigableMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public xZ()Landroid/graphics/Bitmap;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 62
    iget-object v0, p0, Ldef/mw;->aAV:Ldef/mo;

    invoke-virtual {v0}, Ldef/mo;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 64
    invoke-static {v0}, Ldef/rz;->z(Landroid/graphics/Bitmap;)I

    move-result v1

    .line 65
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1}, Ldef/mw;->d(Ljava/lang/Integer;)V

    :cond_0
    return-object v0
.end method
