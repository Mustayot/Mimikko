.class Lcom/aleaf/eleastictyview/e$2;
.super Ljava/lang/Object;
.source "ElasticityViewHelper.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/aleaf/eleastictyview/e;->ev()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic me:Lcom/aleaf/eleastictyview/e;


# direct methods
.method constructor <init>(Lcom/aleaf/eleastictyview/e;)V
    .locals 0

    .line 534
    iput-object p1, p0, Lcom/aleaf/eleastictyview/e$2;->me:Lcom/aleaf/eleastictyview/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 4

    float-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 537
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method
