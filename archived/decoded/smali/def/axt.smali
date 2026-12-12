.class public abstract Ldef/axt;
.super Ljava/lang/Object;
.source "BaseFloatBallProxy.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/float_ball/e;


# instance fields
.field protected btl:I

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/axt;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public kO(I)V
    .locals 0

    .line 24
    iput p1, p0, Ldef/axt;->btl:I

    return-void
.end method
