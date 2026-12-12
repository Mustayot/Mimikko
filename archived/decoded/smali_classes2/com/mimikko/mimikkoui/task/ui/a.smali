.class public Lcom/mimikko/mimikkoui/task/ui/a;
.super Ljava/lang/Object;
.source "BrowseMask.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/task/c;
.implements Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/task/ui/a$b;,
        Lcom/mimikko/mimikkoui/task/ui/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "a"


# instance fields
.field private HG:Z

.field private cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

.field private cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

.field private cPH:Lcom/mimikko/mimikkoui/task/ui/a$b;

.field private mParent:Landroid/view/ViewGroup;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Lcom/mimikko/mimikkoui/task/ui/a$a;)V
    .locals 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->a(Lcom/mimikko/mimikkoui/task/ui/a$a;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    iget v0, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->c(Lcom/mimikko/mimikkoui/task/ui/a$a;)I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/task/ui/a$a;->a(Lcom/mimikko/mimikkoui/task/ui/a$a;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_1

    .line 40
    sget-object p1, Lcom/mimikko/mimikkoui/task/ui/a;->TAG:Ljava/lang/String;

    const-string v0, " totalStep > maxStep "

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 43
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->d(Lcom/mimikko/mimikkoui/task/ui/a$a;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    .line 44
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->c(Lcom/mimikko/mimikkoui/task/ui/a$a;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setStep(Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setMaxStep(Ljava/lang/String;)V

    .line 46
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->a(Lcom/mimikko/mimikkoui/task/ui/a$a;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setDrawable(Ljava/util/List;)V

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setMask(Lcom/mimikko/mimikkoui/task/c;)V

    .line 48
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setOnTaskBrowseEventListener(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;)V

    return-void

    .line 35
    :cond_2
    :goto_0
    sget-object p1, Lcom/mimikko/mimikkoui/task/ui/a;->TAG:Ljava/lang/String;

    const-string v0, " mDrawables == null || mTaskEvent == null "

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/task/ui/a$a;Lcom/mimikko/mimikkoui/task/ui/a$1;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/a;-><init>(Lcom/mimikko/mimikkoui/task/ui/a$a;)V

    return-void
.end method

.method private a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/a$b;)V
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    if-nez v0, :cond_0

    .line 77
    sget-object p1, Lcom/mimikko/mimikkoui/task/ui/a;->TAG:Ljava/lang/String;

    const-string p2, " mBuilder.mMaskView == null "

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 80
    :cond_0
    iput-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPH:Lcom/mimikko/mimikkoui/task/ui/a$b;

    .line 81
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setAlpha(F)V

    .line 84
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 85
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->e(Lcom/mimikko/mimikkoui/task/ui/a$a;)Z

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 87
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xfa

    .line 88
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$xjMxX14XU_kpTr7kg0CYjGI_dUY;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$xjMxX14XU_kpTr7kg0CYjGI_dUY;-><init>(Lcom/mimikko/mimikkoui/task/ui/a;)V

    .line 89
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withStartAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$TRTR1oD7vXvrjyA9R2LP0u6d8_s;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$TRTR1oD7vXvrjyA9R2LP0u6d8_s;-><init>(Lcom/mimikko/mimikkoui/task/ui/a;)V

    .line 90
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 93
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method private synthetic akG()V
    .locals 1

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    return-void
.end method

.method private asQ()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPH:Lcom/mimikko/mimikkoui/task/ui/a$b;

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPH:Lcom/mimikko/mimikkoui/task/ui/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/a$b;->onNextStep(Lcom/mimikko/mimikkoui/task/ui/a;I)V

    :cond_0
    return-void
.end method

.method private synthetic asS()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    return-void
.end method

.method private synthetic asT()V
    .locals 1

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    return-void
.end method

.method private synthetic asU()V
    .locals 1

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    return-void
.end method

.method public static synthetic lambda$1UbSQLP_8f6duMQj-Y21695gIoM(Lcom/mimikko/mimikkoui/task/ui/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asS()V

    return-void
.end method

.method public static synthetic lambda$7zW_4vL584yiocZGwTlNyLHed0Y(Lcom/mimikko/mimikkoui/task/ui/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asT()V

    return-void
.end method

.method public static synthetic lambda$TRTR1oD7vXvrjyA9R2LP0u6d8_s(Lcom/mimikko/mimikkoui/task/ui/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asU()V

    return-void
.end method

.method public static synthetic lambda$xjMxX14XU_kpTr7kg0CYjGI_dUY(Lcom/mimikko/mimikkoui/task/ui/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->akG()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a$b;)V
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 72
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/ui/a;->a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/a$b;)V

    return-void
.end method

.method public aa(Landroid/app/Activity;)V
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a$b;)V

    return-void
.end method

.method public asL()Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    return-object v0
.end method

.method public asP()V
    .locals 1

    .line 99
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    if-eqz v0, :cond_0

    return-void

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asR()V

    return-void
.end method

.method public asR()V
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->e(Lcom/mimikko/mimikkoui/task/ui/a$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 140
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    .line 141
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$7zW_4vL584yiocZGwTlNyLHed0Y;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$7zW_4vL584yiocZGwTlNyLHed0Y;-><init>(Lcom/mimikko/mimikkoui/task/ui/a;)V

    .line 142
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withStartAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$1UbSQLP_8f6duMQj-Y21695gIoM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$a$1UbSQLP_8f6duMQj-Y21695gIoM;-><init>(Lcom/mimikko/mimikkoui/task/ui/a;)V

    .line 143
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public close()V
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asR()V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public ny(I)V
    .locals 1

    .line 107
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->HG:Z

    if-eqz v0, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->a(Lcom/mimikko/mimikkoui/task/ui/a$a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    .line 113
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/a;->asQ()V

    goto :goto_0

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setViewPagetPosition(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public nz(I)V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->c(Lcom/mimikko/mimikkoui/task/ui/a$a;)I

    move-result v0

    add-int/2addr p1, v0

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPF:Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;->b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    iput p1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/a;->cPG:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setStep(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
