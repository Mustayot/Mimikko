.class public final synthetic Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

.field private final synthetic f$1:I

.field private final synthetic f$2:I

.field private final synthetic f$3:I

.field private final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$0:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$1:I

    iput p3, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$2:I

    iput p4, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$3:I

    iput p5, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$4:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$0:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$1:I

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$2:I

    iget v3, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$3:I

    iget v4, p0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;->f$4:I

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->lambda$MVhO1VUadpwGFs7qFJX8iVVMp-4(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;IIIILandroid/animation/ValueAnimator;)V

    return-void
.end method
