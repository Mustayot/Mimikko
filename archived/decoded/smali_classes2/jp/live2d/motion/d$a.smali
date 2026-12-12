.class public Ljp/live2d/motion/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/motion/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field static g:I


# instance fields
.field b:Z

.field c:Z

.field d:J

.field dMM:Ljp/live2d/motion/a;

.field e:J

.field f:J

.field h:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/live2d/motion/d$a;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/live2d/motion/d$a;->c:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ljp/live2d/motion/d$a;->d:J

    iput-wide v0, p0, Ljp/live2d/motion/d$a;->e:J

    iput-wide v0, p0, Ljp/live2d/motion/d$a;->f:J

    sget v0, Ljp/live2d/motion/d$a;->g:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ljp/live2d/motion/d$a;->g:I

    iput v0, p0, Ljp/live2d/motion/d$a;->h:I

    return-void
.end method


# virtual methods
.method a()Z
    .locals 1

    iget-boolean v0, p0, Ljp/live2d/motion/d$a;->c:Z

    return v0
.end method

.method public aMb()I
    .locals 1

    iget v0, p0, Ljp/live2d/motion/d$a;->h:I

    return v0
.end method

.method public dg(J)V
    .locals 5

    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    add-long/2addr v0, p1

    iget-wide p1, p0, Ljp/live2d/motion/d$a;->f:J

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-ltz v4, :cond_0

    iget-wide p1, p0, Ljp/live2d/motion/d$a;->f:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_1

    :cond_0
    iput-wide v0, p0, Ljp/live2d/motion/d$a;->f:J

    :cond_1
    return-void
.end method
