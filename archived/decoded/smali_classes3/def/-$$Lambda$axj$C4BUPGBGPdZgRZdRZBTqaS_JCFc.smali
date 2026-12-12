.class public final synthetic Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Ldef/axj;

.field private final synthetic f$1:I

.field private final synthetic f$2:[Ljava/lang/String;

.field private final synthetic f$3:[I


# direct methods
.method public synthetic constructor <init>(Ldef/axj;I[Ljava/lang/String;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$0:Ldef/axj;

    iput p2, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$1:I

    iput-object p3, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$2:[Ljava/lang/String;

    iput-object p4, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$3:[I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$0:Ldef/axj;

    iget v1, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$1:I

    iget-object v2, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$2:[Ljava/lang/String;

    iget-object v3, p0, Ldef/-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc;->f$3:[I

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldef/axj;->lambda$C4BUPGBGPdZgRZdRZBTqaS_JCFc(Ldef/axj;I[Ljava/lang/String;[ILandroid/content/DialogInterface;I)V

    return-void
.end method
