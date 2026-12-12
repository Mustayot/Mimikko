.class public Lcom/mimikko/schedule/view/shineview/ShineView$a;
.super Ljava/lang/Object;
.source "ShineView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/view/shineview/ShineView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public dfA:I

.field public dfB:I

.field public dfI:F

.field public dfJ:F

.field public dfo:I

.field public dfr:J

.field public dfs:J

.field public dft:F

.field public dfu:I

.field public dfv:I

.field public dfw:Z

.field public dfx:Z

.field public dfz:I


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 221
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfw:Z

    const-wide/16 v1, 0x5dc

    .line 222
    iput-wide v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfr:J

    const/4 v1, -0x1

    .line 223
    iput v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfv:I

    const-wide/16 v2, 0x12c

    .line 224
    iput-wide v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfs:J

    .line 225
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfx:Z

    const/4 v2, 0x7

    .line 226
    iput v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfo:I

    const/high16 v3, 0x41a00000    # 20.0f

    .line 227
    iput v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfI:F

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 228
    iput v4, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dft:F

    .line 229
    iput v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfJ:F

    .line 230
    iput v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfu:I

    .line 231
    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfB:I

    .line 232
    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfz:I

    .line 233
    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfA:I

    .line 235
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v1

    const-string v3, "#FFFF99"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v1, v0

    .line 236
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#FFCCCC"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    aput v1, v0, v3

    .line 237
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#996699"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x2

    aput v1, v0, v3

    .line 238
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#FF6666"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x3

    aput v1, v0, v3

    .line 239
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#FFFF66"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x4

    aput v1, v0, v3

    .line 240
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#F44336"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x5

    aput v1, v0, v3

    .line 241
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#666666"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x6

    aput v1, v0, v3

    .line 242
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#CCCC00"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    aput v1, v0, v2

    .line 243
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#666666"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x8

    aput v1, v0, v2

    .line 244
    invoke-static {}, Lcom/mimikko/schedule/view/shineview/ShineView;->axn()[I

    move-result-object v0

    const-string v1, "#999933"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x9

    aput v1, v0, v2

    return-void
.end method
