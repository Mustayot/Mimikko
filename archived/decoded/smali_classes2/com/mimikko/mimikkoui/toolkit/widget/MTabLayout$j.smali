.class public Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;
.super Ljava/lang/Object;
.source "MTabLayout.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "j"
.end annotation


# instance fields
.field private final bYc:Landroid/support/v4/view/ViewPager;


# direct methods
.method public constructor <init>(Landroid/support/v4/view/ViewPager;)V
    .locals 0

    .line 2185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2186
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;->bYc:Landroid/support/v4/view/ViewPager;

    return-void
.end method


# virtual methods
.method public i(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 1

    .line 2191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public j(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 0

    return-void
.end method

.method public k(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 0

    return-void
.end method
