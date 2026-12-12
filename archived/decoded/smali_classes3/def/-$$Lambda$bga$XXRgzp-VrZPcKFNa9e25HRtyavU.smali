.class public final synthetic Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private final synthetic f$0:Ldef/bga;

.field private final synthetic f$1:Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# direct methods
.method public synthetic constructor <init>(Ldef/bga;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;->f$0:Ldef/bga;

    iput-object p2, p0, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;->f$1:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    iget-object v0, p0, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;->f$0:Ldef/bga;

    iget-object v1, p0, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;->f$1:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Ldef/bga;->lambda$XXRgzp-VrZPcKFNa9e25HRtyavU(Ldef/bga;Landroid/content/DialogInterface$OnMultiChoiceClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
