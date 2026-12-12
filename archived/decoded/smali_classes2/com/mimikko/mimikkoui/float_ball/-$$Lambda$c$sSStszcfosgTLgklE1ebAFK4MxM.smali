.class public final synthetic Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/float_ball/c;

.field private final synthetic f$1:I

.field private final synthetic f$2:I

.field private final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/float_ball/c;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$0:Lcom/mimikko/mimikkoui/float_ball/c;

    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$1:I

    iput p3, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$2:I

    iput p4, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$3:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$0:Lcom/mimikko/mimikkoui/float_ball/c;

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$1:I

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$2:I

    iget v3, p0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;->f$3:I

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/mimikkoui/float_ball/c;->lambda$sSStszcfosgTLgklE1ebAFK4MxM(Lcom/mimikko/mimikkoui/float_ball/c;IIILandroid/animation/ValueAnimator;)V

    return-void
.end method
