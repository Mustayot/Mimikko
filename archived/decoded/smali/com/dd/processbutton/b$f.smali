.class public final Lcom/dd/processbutton/b$f;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dd/processbutton/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# static fields
.field public static final FlatButton:[I

.field public static final FlatButton_pb_colorNormal:I = 0x0

.field public static final FlatButton_pb_colorPressed:I = 0x1

.field public static final FlatButton_pb_cornerRadius:I = 0x2

.field public static final ProcessButton:[I

.field public static final ProcessButton_pb_colorComplete:I = 0x0

.field public static final ProcessButton_pb_colorError:I = 0x1

.field public static final ProcessButton_pb_colorProgress:I = 0x2

.field public static final ProcessButton_pb_textComplete:I = 0x3

.field public static final ProcessButton_pb_textError:I = 0x4

.field public static final ProcessButton_pb_textProgress:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    .line 70
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dd/processbutton/b$f;->FlatButton:[I

    const/4 v0, 0x6

    .line 74
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dd/processbutton/b$f;->ProcessButton:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f040273
        0x7f040274
        0x7f040276
    .end array-data

    :array_1
    .array-data 4
        0x7f040271
        0x7f040272
        0x7f040275
        0x7f040277
        0x7f040278
        0x7f040279
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
