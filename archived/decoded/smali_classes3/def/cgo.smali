.class public abstract Ldef/cgo;
.super Ljava/lang/Object;
.source "AroundClosure.java"


# instance fields
.field protected ebe:[Ljava/lang/Object;

.field protected ebf:I

.field protected ebg:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x100000

    .line 28
    iput v0, p0, Ldef/cgo;->ebf:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x100000

    .line 28
    iput v0, p0, Ldef/cgo;->ebf:I

    .line 35
    iput-object p1, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aWL()[Ljava/lang/Object;
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    return-object v0
.end method

.method public aWM()[Ljava/lang/Object;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/cgo;->ebg:[Ljava/lang/Object;

    return-object v0
.end method

.method public aWN()Ldef/cft;
    .locals 2

    .line 60
    iget-object v0, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    iget-object v1, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    check-cast v0, Ldef/cft;

    .line 61
    invoke-interface {v0, p0}, Ldef/cft;->a(Ldef/cgo;)V

    return-object v0
.end method

.method public abstract ai([Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

.method public getFlags()I
    .locals 1

    .line 38
    iget v0, p0, Ldef/cgo;->ebf:I

    return v0
.end method

.method public sK(I)Ldef/cft;
    .locals 2

    .line 71
    iget-object v0, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    iget-object v1, p0, Ldef/cgo;->ebe:[Ljava/lang/Object;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    check-cast v0, Ldef/cft;

    .line 72
    invoke-interface {v0, p0}, Ldef/cft;->a(Ldef/cgo;)V

    .line 73
    iput p1, p0, Ldef/cgo;->ebf:I

    return-object v0
.end method
