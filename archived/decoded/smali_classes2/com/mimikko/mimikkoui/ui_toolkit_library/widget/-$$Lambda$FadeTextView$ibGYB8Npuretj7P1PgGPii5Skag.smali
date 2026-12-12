.class public final synthetic Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

.field private final synthetic f$1:I

.field private final synthetic f$2:[Ldef/bjj;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;I[Ldef/bjj;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    iput p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$1:I

    iput-object p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$2:[Ldef/bjj;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$1:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag;->f$2:[Ldef/bjj;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->lambda$ibGYB8Npuretj7P1PgGPii5Skag(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;I[Ldef/bjj;Landroid/animation/ValueAnimator;)V

    return-void
.end method
