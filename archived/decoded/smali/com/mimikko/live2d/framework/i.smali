.class Lcom/mimikko/live2d/framework/i;
.super Ljava/lang/Object;
.source "L2DPose.java"


# instance fields
.field bNr:I

.field bNs:I

.field bNt:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/live2d/framework/i;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 215
    iput v0, p0, Lcom/mimikko/live2d/framework/i;->bNr:I

    .line 216
    iput v0, p0, Lcom/mimikko/live2d/framework/i;->bNs:I

    const/4 v0, 0x0

    .line 218
    iput-object v0, p0, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    .line 222
    iput-object p1, p0, Lcom/mimikko/live2d/framework/i;->id:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public c(Ljp/live2d/ALive2DModel;)V
    .locals 2

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VISIBLE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/live2d/framework/i;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljp/live2d/ALive2DModel;->mH(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/live2d/framework/i;->bNr:I

    .line 229
    iget-object v0, p0, Lcom/mimikko/live2d/framework/i;->id:Ljava/lang/String;

    invoke-static {v0}, Ldef/bus;->mP(Ljava/lang/String;)Ldef/bus;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljp/live2d/ALive2DModel;->a(Ldef/bus;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/live2d/framework/i;->bNs:I

    .line 230
    iget v0, p0, Lcom/mimikko/live2d/framework/i;->bNr:I

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Ljp/live2d/ALive2DModel;->o(IF)V

    return-void
.end method
