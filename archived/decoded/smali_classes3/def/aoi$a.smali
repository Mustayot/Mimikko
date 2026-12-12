.class public Ldef/aoi$a;
.super Ljava/lang/Object;
.source "DownloadStatusCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aoi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private byX:Z

.field private byY:Ljava/lang/Exception;

.field private byZ:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public RT()Z
    .locals 1

    .line 509
    iget-boolean v0, p0, Ldef/aoi$a;->byX:Z

    return v0
.end method

.method public RV()I
    .locals 1

    .line 525
    iget v0, p0, Ldef/aoi$a;->byZ:I

    return v0
.end method

.method cn(Z)V
    .locals 0

    .line 505
    iput-boolean p1, p0, Ldef/aoi$a;->byX:Z

    return-void
.end method

.method public getException()Ljava/lang/Exception;
    .locals 1

    .line 521
    iget-object v0, p0, Ldef/aoi$a;->byY:Ljava/lang/Exception;

    return-object v0
.end method

.method iy(I)V
    .locals 0

    .line 517
    iput p1, p0, Ldef/aoi$a;->byZ:I

    return-void
.end method

.method k(Ljava/lang/Exception;)V
    .locals 0

    .line 513
    iput-object p1, p0, Ldef/aoi$a;->byY:Ljava/lang/Exception;

    return-void
.end method
