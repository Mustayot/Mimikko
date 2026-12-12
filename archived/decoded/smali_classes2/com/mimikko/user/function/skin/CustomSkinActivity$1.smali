.class Lcom/mimikko/user/function/skin/CustomSkinActivity$1;
.super Ljava/lang/Object;
.source "CustomSkinActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/skin/CustomSkinActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;->dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 58
    iget-object p3, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;->dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;

    invoke-static {p3}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->a(Lcom/mimikko/user/function/skin/CustomSkinActivity;)Landroid/widget/SeekBar;

    move-result-object p3

    if-ne p1, p3, :cond_0

    .line 59
    iget-object p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;->dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->pj(I)V

    goto :goto_0

    .line 60
    :cond_0
    iget-object p3, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;->dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;

    invoke-static {p3}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->b(Lcom/mimikko/user/function/skin/CustomSkinActivity;)Landroid/widget/SeekBar;

    move-result-object p3

    if-ne p1, p3, :cond_1

    .line 61
    iget-object p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;->dtl:Lcom/mimikko/user/function/skin/CustomSkinActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->pk(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
