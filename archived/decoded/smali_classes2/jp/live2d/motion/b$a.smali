.class Ljp/live2d/motion/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/motion/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3

.field public static final e:I = 0x64

.field public static final f:I = 0x65

.field public static final g:I = 0x66

.field public static final h:I = 0x67

.field public static final i:I = 0x68

.field public static final j:I = 0x69


# instance fields
.field Xo:[F

.field k:Ljava/lang/String;

.field m:I

.field n:I

.field o:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Ljp/live2d/motion/b$a;->n:I

    iput v0, p0, Ljp/live2d/motion/b$a;->o:I

    return-void
.end method
