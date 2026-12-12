.class Ldef/rg$a;
.super Ljava/lang/Object;
.source "ViewAnimationFactory.java"

# interfaces
.implements Ldef/rj$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/rg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final animation:Landroid/view/animation/Animation;


# direct methods
.method constructor <init>(Landroid/view/animation/Animation;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Ldef/rg$a;->animation:Landroid/view/animation/Animation;

    return-void
.end method


# virtual methods
.method public bk(Landroid/content/Context;)Landroid/view/animation/Animation;
    .locals 0

    .line 63
    iget-object p1, p0, Ldef/rg$a;->animation:Landroid/view/animation/Animation;

    return-object p1
.end method
