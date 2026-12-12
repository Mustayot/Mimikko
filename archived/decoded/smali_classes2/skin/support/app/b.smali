.class public Lskin/support/app/b;
.super Ljava/lang/Object;
.source "SkinCardViewInflater.java"

# interfaces
.implements Lskin/support/app/e;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 18
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x63f67c50

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "android.support.v7.widget.CardView"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, -0x1

    :goto_1
    if-eqz p2, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    .line 20
    :cond_2
    new-instance p2, Lskin/support/widget/SkinCompatCardView;

    invoke-direct {p2, p1, p3}, Lskin/support/widget/SkinCompatCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    move-object p1, p2

    :goto_2
    return-object p1
.end method
