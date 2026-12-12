.class public Ldef/cmc;
.super Ljava/lang/Object;
.source "SkinMaterialViewInflater.java"

# interfaces
.implements Lskin/support/app/e;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "android.support.design.widget."

    .line 26
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, -0x1

    .line 29
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "android.support.design.widget.TabLayout"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :sswitch_1
    const-string v2, "android.support.design.widget.NavigationView"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :sswitch_2
    const-string v2, "android.support.design.widget.AppBarLayout"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :sswitch_3
    const-string v2, "android.support.design.widget.CoordinatorLayout"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x7

    goto :goto_0

    :sswitch_4
    const-string v2, "android.support.design.widget.BottomNavigationView"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x6

    goto :goto_0

    :sswitch_5
    const-string v2, "android.support.design.widget.TextInputEditText"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    :sswitch_6
    const-string v2, "android.support.design.widget.FloatingActionButton"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x5

    goto :goto_0

    :sswitch_7
    const-string v2, "android.support.design.widget.CollapsingToolbarLayout"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/16 v0, 0x8

    goto :goto_0

    :sswitch_8
    const-string v2, "android.support.design.widget.TextInputLayout"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x2

    :cond_1
    :goto_0
    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 55
    :pswitch_0
    new-instance v1, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 52
    :pswitch_1
    new-instance v1, Lskin/support/design/widget/SkinMaterialCoordinatorLayout;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialCoordinatorLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 49
    :pswitch_2
    new-instance v1, Lskin/support/design/widget/SkinMaterialBottomNavigationView;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialBottomNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 46
    :pswitch_3
    new-instance v1, Lskin/support/design/widget/SkinMaterialFloatingActionButton;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 43
    :pswitch_4
    new-instance v1, Lskin/support/design/widget/SkinMaterialNavigationView;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 40
    :pswitch_5
    new-instance v1, Lskin/support/design/widget/SkinMaterialTextInputEditText;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialTextInputEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 37
    :pswitch_6
    new-instance v1, Lskin/support/design/widget/SkinMaterialTextInputLayout;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialTextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 34
    :pswitch_7
    new-instance v1, Lskin/support/design/widget/SkinMaterialTabLayout;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_1

    .line 31
    :pswitch_8
    new-instance v1, Lskin/support/design/widget/SkinMaterialAppBarLayout;

    invoke-direct {v1, p1, p3}, Lskin/support/design/widget/SkinMaterialAppBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_1
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6d1f3f91 -> :sswitch_8
        -0x43df963d -> :sswitch_7
        -0x103d2b1a -> :sswitch_6
        0xa269a5c -> :sswitch_5
        0x10fe0e9c -> :sswitch_4
        0x1103b8c2 -> :sswitch_3
        0x2f753cb4 -> :sswitch_2
        0x35113991 -> :sswitch_1
        0x38b76567 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
