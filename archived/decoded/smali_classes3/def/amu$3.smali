.class Ldef/amu$3;
.super Ljava/lang/Object;
.source "FileDownloadLine.java"

# interfaces
.implements Ldef/amu$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/amu;->hQ(I)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bvB:Ldef/amu;

.field private bvC:J

.field final synthetic bvz:I


# direct methods
.method constructor <init>(Ldef/amu;I)V
    .locals 0

    .line 94
    iput-object p1, p0, Ldef/amu$3;->bvB:Ldef/amu;

    iput p2, p0, Ldef/amu$3;->bvz:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Sv()V
    .locals 2

    .line 99
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    iget v1, p0, Ldef/amu$3;->bvz:I

    invoke-virtual {v0, v1}, Ldef/anh;->hQ(I)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amu$3;->bvC:J

    return-void
.end method

.method public getValue()Ljava/lang/Object;
    .locals 2

    .line 104
    iget-wide v0, p0, Ldef/amu$3;->bvC:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
