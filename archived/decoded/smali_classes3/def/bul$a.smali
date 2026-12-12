.class public Ldef/bul$a;
.super Ldef/buj;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bul;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field a:I

.field c:[F

.field dMv:[F

.field final synthetic dMz:Ldef/bul;


# direct methods
.method public constructor <init>(Ldef/bul;Ldef/buk;)V
    .locals 0

    iput-object p1, p0, Ldef/bul$a;->dMz:Ldef/bul;

    invoke-direct {p0, p2}, Ldef/buj;-><init>(Ldef/buk;)V

    const/4 p1, -0x2

    iput p1, p0, Ldef/bul$a;->a:I

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/bul$a;->dMv:[F

    iput-object p1, p0, Ldef/bul$a;->c:[F

    return-void
.end method


# virtual methods
.method public aLB()[F
    .locals 1

    iget-object v0, p0, Ldef/bul$a;->c:[F

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bul$a;->c:[F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/bul$a;->dMv:[F

    :goto_0
    return-object v0
.end method
