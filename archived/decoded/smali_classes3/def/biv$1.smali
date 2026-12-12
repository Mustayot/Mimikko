.class Ldef/biv$1;
.super Ljava/lang/Object;
.source "SeekBarPreferenceItem.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/biv;->a(Ldef/biu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cXr:Ldef/biu;

.field final synthetic cXs:Ldef/biv;


# direct methods
.method constructor <init>(Ldef/biv;Ldef/biu;)V
    .locals 0

    .line 46
    iput-object p1, p0, Ldef/biv$1;->cXs:Ldef/biv;

    iput-object p2, p0, Ldef/biv$1;->cXr:Ldef/biu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 49
    iget-object p1, p0, Ldef/biv$1;->cXs:Ldef/biv;

    iget-object p3, p0, Ldef/biv$1;->cXs:Ldef/biv;

    invoke-static {p3}, Ldef/biv;->d(Ldef/biv;)I

    move-result p3

    add-int/2addr p2, p3

    invoke-static {p1, p2}, Ldef/biv;->a(Ldef/biv;I)I

    .line 50
    iget-object p1, p0, Ldef/biv$1;->cXs:Ldef/biv;

    invoke-static {p1}, Ldef/biv;->e(Ldef/biv;)Ldef/biv$a;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 51
    iget-object p1, p0, Ldef/biv$1;->cXs:Ldef/biv;

    invoke-static {p1}, Ldef/biv;->e(Ldef/biv;)Ldef/biv$a;

    move-result-object p1

    iget-object p2, p0, Ldef/biv$1;->cXs:Ldef/biv;

    invoke-interface {p1, p2}, Ldef/biv$a;->a(Ldef/biv;)V

    .line 53
    :cond_0
    iget-object p1, p0, Ldef/biv$1;->cXs:Ldef/biv;

    iget-object p2, p0, Ldef/biv$1;->cXr:Ldef/biu;

    iget-object p2, p2, Ldef/biu;->cXm:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Ldef/biv;->r(Landroid/widget/TextView;)V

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
