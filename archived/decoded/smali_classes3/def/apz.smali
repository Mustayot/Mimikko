.class public Ldef/apz;
.super Ljava/lang/Object;
.source "UpdateLogInfo.java"


# annotations
.annotation runtime Ldef/apo;
    a = "e"
.end annotation


# instance fields
.field private a:I
    .annotation runtime Ldef/app;
        a = "c1"
        b = 0x2
    .end annotation
.end field

.field private b:I
    .annotation runtime Ldef/app;
        a = "c2"
        b = 0x2
    .end annotation
.end field

.field private c:I
    .annotation runtime Ldef/app;
        a = "c3"
        b = 0x2
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 0

    iput p1, p0, Ldef/apz;->a:I

    return-void
.end method

.method public final a()Z
    .locals 2

    iget v0, p0, Ldef/apz;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Z)V
    .locals 0

    iput p1, p0, Ldef/apz;->b:I

    return-void
.end method

.method public final b()Z
    .locals 2

    iget v0, p0, Ldef/apz;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c(Z)V
    .locals 0

    iput p1, p0, Ldef/apz;->c:I

    return-void
.end method

.method public final c()Z
    .locals 2

    iget v0, p0, Ldef/apz;->c:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
