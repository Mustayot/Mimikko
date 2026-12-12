.class public Ldef/avk;
.super Ljava/lang/Object;
.source "ToastWindowInvoke.java"


# instance fields
.field private bUj:Landroid/widget/Toast;

.field private bUl:Ljava/lang/reflect/Field;

.field private bUm:Ljava/lang/reflect/Method;

.field private bUn:Ljava/lang/reflect/Method;

.field private obj:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/view/View;I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance p3, Landroid/widget/Toast;

    invoke-direct {p3, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    .line 29
    iget-object p1, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 30
    iget-object p1, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 32
    iget-object p1, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    const/4 p2, 0x0

    const/16 p3, 0x37

    invoke-virtual {p1, p3, p2, p2}, Landroid/widget/Toast;->setGravity(III)V

    .line 33
    invoke-direct {p0}, Ldef/avk;->prepare()V

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/view/View;I)Ldef/avk;
    .locals 1

    .line 37
    new-instance v0, Ldef/avk;

    invoke-direct {v0, p0, p1, p2}, Ldef/avk;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    return-object v0
.end method

.method private aaB()V
    .locals 3

    .line 77
    :try_start_0
    iget-object v0, p0, Ldef/avk;->bUn:Ljava/lang/reflect/Method;

    iget-object v1, p0, Ldef/avk;->obj:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private prepare()V
    .locals 4

    .line 43
    :try_start_0
    iget-object v0, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mTN"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Ldef/avk;->bUl:Ljava/lang/reflect/Field;

    .line 44
    iget-object v0, p0, Ldef/avk;->bUl:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 45
    iget-object v0, p0, Ldef/avk;->bUl:Ljava/lang/reflect/Field;

    iget-object v2, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldef/avk;->obj:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 47
    :try_start_1
    iget-object v0, p0, Ldef/avk;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "mNextView"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 48
    move-object v2, v0

    check-cast v2, Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 49
    check-cast v0, Ljava/lang/reflect/Field;

    iget-object v2, p0, Ldef/avk;->obj:Ljava/lang/Object;

    iget-object v3, p0, Ldef/avk;->bUj:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    iget-object v0, p0, Ldef/avk;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "mParams"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 51
    move-object v2, v0

    check-cast v2, Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 52
    check-cast v0, Ljava/lang/reflect/Field;

    iget-object v2, p0, Ldef/avk;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 53
    move-object v2, v0

    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 54
    move-object v1, v0

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x538

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 55
    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    const v1, 0x7f050025

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 56
    iget-object v0, p0, Ldef/avk;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "show"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Ldef/avk;->bUm:Ljava/lang/reflect/Method;

    .line 57
    iget-object v0, p0, Ldef/avk;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "hide"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Ldef/avk;->bUn:Ljava/lang/reflect/Method;
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 59
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/NoSuchFieldException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private show()V
    .locals 3

    .line 68
    :try_start_0
    iget-object v0, p0, Ldef/avk;->bUm:Ljava/lang/reflect/Method;

    iget-object v1, p0, Ldef/avk;->obj:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 71
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public aaC()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ldef/avk;->show()V

    return-void
.end method

.method public aaD()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ldef/avk;->aaB()V

    return-void
.end method
