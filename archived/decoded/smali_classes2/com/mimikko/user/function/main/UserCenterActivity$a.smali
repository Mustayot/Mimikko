.class Lcom/mimikko/user/function/main/UserCenterActivity$a;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "UserCenterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/main/UserCenterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic dre:Lcom/mimikko/user/function/main/UserCenterActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/main/UserCenterActivity;Landroid/support/v4/app/FragmentManager;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$a;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    .line 361
    invoke-direct {p0, p2}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity$a;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->a(Lcom/mimikko/user/function/main/UserCenterActivity;I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1
.end method
