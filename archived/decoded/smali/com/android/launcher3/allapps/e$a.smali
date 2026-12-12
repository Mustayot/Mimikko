.class public Lcom/android/launcher3/allapps/e$a;
.super Ljava/lang/Object;
.source "AlphabeticalAppsList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public Qq:I

.field public Qr:Ljava/lang/String;

.field public Qs:I

.field public Qt:I

.field public Qu:Lcom/android/launcher3/e;

.field public Qv:I

.field public position:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lcom/android/launcher3/allapps/e$a;->Qr:Ljava/lang/String;

    .line 96
    iput-object v0, p0, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    const/4 v0, -0x1

    .line 98
    iput v0, p0, Lcom/android/launcher3/allapps/e$a;->Qv:I

    return-void
.end method

.method public static a(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;
    .locals 0

    .line 102
    invoke-static {p0, p1, p2, p3}, Lcom/android/launcher3/allapps/e$a;->b(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p0

    const/4 p1, 0x4

    .line 103
    iput p1, p0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    return-object p0
.end method

.method public static aN(I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 130
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x8

    .line 131
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 132
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    return-object v0
.end method

.method public static aO(I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 137
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x40

    .line 138
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 139
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    return-object v0
.end method

.method public static aP(I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 144
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x20

    .line 145
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 146
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    return-object v0
.end method

.method public static aQ(I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 151
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x80

    .line 152
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 153
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    return-object v0
.end method

.method public static aR(I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 158
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x10

    .line 159
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 160
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    return-object v0
.end method

.method public static b(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 109
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/4 v1, 0x2

    .line 110
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 111
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 112
    iput-object p1, v0, Lcom/android/launcher3/allapps/e$a;->Qr:Ljava/lang/String;

    .line 113
    iput-object p2, v0, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    .line 114
    iput p3, v0, Lcom/android/launcher3/allapps/e$a;->Qv:I

    return-object v0
.end method

.method public static c(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;
    .locals 2

    .line 120
    new-instance v0, Lcom/android/launcher3/allapps/e$a;

    invoke-direct {v0}, Lcom/android/launcher3/allapps/e$a;-><init>()V

    const/16 v1, 0x100

    .line 121
    iput v1, v0, Lcom/android/launcher3/allapps/e$a;->Qq:I

    .line 122
    iput p0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 123
    iput-object p1, v0, Lcom/android/launcher3/allapps/e$a;->Qr:Ljava/lang/String;

    .line 124
    iput-object p2, v0, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    .line 125
    iput p3, v0, Lcom/android/launcher3/allapps/e$a;->Qv:I

    return-object v0
.end method
