.class Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;
.super Ljava/lang/Object;
.source "MyServantSettingActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->cB(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dhM:Landroid/widget/TextView;

.field final synthetic dhN:Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/widget/TextView;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhN:Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;

    iput-object p2, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhM:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 201
    iget-object p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhN:Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;

    iget-object p3, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhM:Landroid/widget/TextView;

    int-to-float p2, p2

    const v0, 0x3c23d70a    # 0.01f

    mul-float p2, p2, v0

    invoke-static {p1, p3, p2}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/widget/TextView;F)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 209
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3c23d70a    # 0.01f

    mul-float p1, p1, v0

    .line 210
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhN:Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;

    iget-object v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhM:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;Landroid/widget/TextView;F)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a$1;->dhN:Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;

    invoke-static {v0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;->a(Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;)Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/f;->bt(F)V

    return-void
.end method
