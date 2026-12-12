.class public Ldef/avg;
.super Ljava/lang/Object;
.source "DefDskGuideItem.java"


# instance fields
.field private bUd:I

.field private bUe:I

.field private bUf:I

.field private bUg:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Ldef/avg;->bUd:I

    .line 16
    iput p2, p0, Ldef/avg;->bUe:I

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Ldef/avg;->bUf:I

    .line 18
    iput p1, p0, Ldef/avg;->bUg:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Ldef/avg;->bUd:I

    .line 23
    iput p2, p0, Ldef/avg;->bUe:I

    .line 24
    iput p3, p0, Ldef/avg;->bUf:I

    .line 25
    iput p4, p0, Ldef/avg;->bUg:I

    return-void
.end method


# virtual methods
.method public aav()I
    .locals 1

    .line 29
    iget v0, p0, Ldef/avg;->bUd:I

    return v0
.end method

.method public aaw()I
    .locals 1

    .line 37
    iget v0, p0, Ldef/avg;->bUe:I

    return v0
.end method

.method public aax()I
    .locals 1

    .line 45
    iget v0, p0, Ldef/avg;->bUf:I

    return v0
.end method

.method public aay()I
    .locals 1

    .line 53
    iget v0, p0, Ldef/avg;->bUg:I

    return v0
.end method

.method public jP(I)V
    .locals 0

    .line 33
    iput p1, p0, Ldef/avg;->bUd:I

    return-void
.end method

.method public jQ(I)V
    .locals 0

    .line 41
    iput p1, p0, Ldef/avg;->bUe:I

    return-void
.end method

.method public jR(I)V
    .locals 0

    .line 49
    iput p1, p0, Ldef/avg;->bUf:I

    return-void
.end method

.method public jS(I)V
    .locals 0

    .line 57
    iput p1, p0, Ldef/avg;->bUg:I

    return-void
.end method
