.class public final synthetic Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Ldef/axe;

.field private final synthetic f$1:I

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldef/axe;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$0:Ldef/axe;

    iput p2, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$1:I

    iput-boolean p3, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$0:Ldef/axe;

    iget v1, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$1:I

    iget-boolean v2, p0, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;->f$2:Z

    invoke-static {v0, v1, v2, p1, p2}, Ldef/axe;->lambda$5XQKKrl3BTX2iYk1e8ieJ_WWiCA(Ldef/axe;IZLandroid/content/DialogInterface;I)V

    return-void
.end method
