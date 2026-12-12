.class public Lskin/support/widget/SkinCompatRatingBar;
.super Landroid/support/v7/widget/AppCompatRatingBar;
.source "SkinCompatRatingBar.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private eii:Lskin/support/widget/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatRatingBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 21
    sget v0, Ldef/clm$b;->ratingBarStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatRatingBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatRatingBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    new-instance p1, Lskin/support/widget/e;

    invoke-direct {p1, p0}, Lskin/support/widget/e;-><init>(Landroid/widget/ProgressBar;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatRatingBar;->eii:Lskin/support/widget/e;

    .line 27
    iget-object p1, p0, Lskin/support/widget/SkinCompatRatingBar;->eii:Lskin/support/widget/e;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/e;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 32
    iget-object v0, p0, Lskin/support/widget/SkinCompatRatingBar;->eii:Lskin/support/widget/e;

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lskin/support/widget/SkinCompatRatingBar;->eii:Lskin/support/widget/e;

    invoke-virtual {v0}, Lskin/support/widget/e;->aeq()V

    :cond_0
    return-void
.end method
