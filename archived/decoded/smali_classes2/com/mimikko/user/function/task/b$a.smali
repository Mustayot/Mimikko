.class public Lcom/mimikko/user/function/task/b$a;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "TaskCenterFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/task/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic dtF:Lcom/mimikko/user/function/task/b;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/task/b;Landroid/support/v4/app/FragmentManager;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/mimikko/user/function/task/b$a;->dtF:Lcom/mimikko/user/function/task/b;

    .line 231
    invoke-direct {p0, p2}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/mimikko/user/function/task/b$a;->dtF:Lcom/mimikko/user/function/task/b;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/task/b;->a(Lcom/mimikko/user/function/task/b;I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1
.end method
