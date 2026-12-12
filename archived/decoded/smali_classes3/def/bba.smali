.class public Ldef/bba;
.super Ljava/lang/Object;
.source "SoftKeyBoardListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bba$a;
    }
.end annotation


# instance fields
.field private cBU:Landroid/view/View;

.field cBV:I

.field private cBW:Ldef/bba$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ldef/bba;->cBU:Landroid/view/View;

    .line 22
    iget-object p1, p0, Ldef/bba;->cBU:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Ldef/bba$1;

    invoke-direct {v0, p0}, Ldef/bba$1;-><init>(Ldef/bba;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static synthetic a(Ldef/bba;)Landroid/view/View;
    .locals 0

    .line 11
    iget-object p0, p0, Ldef/bba;->cBU:Landroid/view/View;

    return-object p0
.end method

.method public static a(Landroid/app/Activity;Ldef/bba$a;)V
    .locals 1

    .line 67
    new-instance v0, Ldef/bba;

    invoke-direct {v0, p0}, Ldef/bba;-><init>(Landroid/app/Activity;)V

    .line 68
    invoke-direct {v0, p1}, Ldef/bba;->a(Ldef/bba$a;)V

    return-void
.end method

.method private a(Ldef/bba$a;)V
    .locals 0

    .line 63
    iput-object p1, p0, Ldef/bba;->cBW:Ldef/bba$a;

    return-void
.end method

.method static synthetic b(Ldef/bba;)Ldef/bba$a;
    .locals 0

    .line 11
    iget-object p0, p0, Ldef/bba;->cBW:Ldef/bba$a;

    return-object p0
.end method
