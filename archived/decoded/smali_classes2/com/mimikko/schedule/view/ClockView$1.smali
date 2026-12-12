.class Lcom/mimikko/schedule/view/ClockView$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ClockView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/view/ClockView;->axm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dfa:Lcom/mimikko/schedule/view/ClockView;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/view/ClockView;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 5

    .line 293
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationRepeat(Landroid/animation/Animator;)V

    .line 294
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 295
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v0, 0x0

    const/16 v1, 0xd

    .line 296
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 297
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 298
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v1}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 299
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    const-string v1, "%02d:%02d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v3}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v3

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    .line 300
    invoke-static {v0}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v0

    const/16 v3, 0xc

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v2, v3

    .line 299
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 9

    .line 274
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 275
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 276
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 277
    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v2, 0x0

    const/16 v3, 0xd

    .line 278
    invoke-virtual {p1, v3, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xe

    .line 279
    invoke-virtual {p1, v4, v2}, Ljava/util/Calendar;->set(II)V

    .line 282
    iget-object v5, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v5}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 283
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    const-string v5, "%02d:%02d"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v7}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v7

    const/16 v8, 0xb

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    .line 284
    invoke-static {v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v2

    const/16 v7, 0xc

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v7, 0x1

    aput-object v2, v6, v7

    .line 283
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;Ljava/lang/String;)Ljava/lang/String;

    .line 285
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    .line 286
    invoke-static {v5}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x476a6000    # 60000.0f

    div-float/2addr v5, v6

    add-float/2addr v2, v5

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v2, v2, v5

    .line 285
    invoke-static {p1, v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;F)F

    .line 287
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    invoke-static {v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const v3, 0xea60

    mul-int v2, v2, v3

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView$1;->dfa:Lcom/mimikko/schedule/view/ClockView;

    .line 288
    invoke-static {v2}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    .line 287
    invoke-static {p1, v0, v1}, Lcom/mimikko/schedule/view/ClockView;->a(Lcom/mimikko/schedule/view/ClockView;J)J

    return-void
.end method
