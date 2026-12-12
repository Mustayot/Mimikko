.class public final synthetic Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Ldef/axe;

.field private final synthetic f$1:Landroid/widget/EditText;

.field private final synthetic f$2:I

.field private final synthetic f$3:Ldef/bit;


# direct methods
.method public synthetic constructor <init>(Ldef/axe;Landroid/widget/EditText;ILdef/bit;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$0:Ldef/axe;

    iput-object p2, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$1:Landroid/widget/EditText;

    iput p3, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$2:I

    iput-object p4, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$3:Ldef/bit;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$0:Ldef/axe;

    iget-object v1, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$1:Landroid/widget/EditText;

    iget v2, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$2:I

    iget-object v3, p0, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;->f$3:Ldef/bit;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldef/axe;->lambda$FelfhCqf2Zee5q3HLfAWTT6PSss(Ldef/axe;Landroid/widget/EditText;ILdef/bit;Landroid/content/DialogInterface;I)V

    return-void
.end method
