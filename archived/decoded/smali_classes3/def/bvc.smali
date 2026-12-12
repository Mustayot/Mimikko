.class public Ldef/bvc;
.super Ljava/lang/Object;


# instance fields
.field public a:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p2, :cond_0

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    :cond_0
    iput p1, p0, Ldef/bvc;->a:I

    return-void
.end method
