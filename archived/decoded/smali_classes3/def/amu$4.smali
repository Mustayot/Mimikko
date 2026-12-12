.class Ldef/amu$4;
.super Ljava/lang/Object;
.source "FileDownloadLine.java"

# interfaces
.implements Ldef/amu$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/amu;->n(ILjava/lang/String;)B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bvB:Ldef/amu;

.field private bvD:B

.field final synthetic bvz:I

.field final synthetic nr:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldef/amu;ILjava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Ldef/amu$4;->bvB:Ldef/amu;

    iput p2, p0, Ldef/amu$4;->bvz:I

    iput-object p3, p0, Ldef/amu$4;->nr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Sv()V
    .locals 3

    .line 130
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    iget v1, p0, Ldef/amu$4;->bvz:I

    iget-object v2, p0, Ldef/amu$4;->nr:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ldef/anh;->n(ILjava/lang/String;)B

    move-result v0

    iput-byte v0, p0, Ldef/amu$4;->bvD:B

    return-void
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 135
    iget-byte v0, p0, Ldef/amu$4;->bvD:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
