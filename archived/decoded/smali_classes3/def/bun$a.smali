.class public Ldef/bun$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bun;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/bun$a;->a:F

    iput v0, p0, Ldef/bun$a;->b:F

    iput v0, p0, Ldef/bun$a;->c:F

    iput v0, p0, Ldef/bun$a;->d:F

    return-void
.end method
