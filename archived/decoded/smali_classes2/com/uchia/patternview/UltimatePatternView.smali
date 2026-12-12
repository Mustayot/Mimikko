.class public final Lcom/uchia/patternview/UltimatePatternView;
.super Landroid/view/View;
.source "UltimatePatternView.kt"

# interfaces
.implements Lcom/uchia/patternview/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;,
        Lcom/uchia/patternview/UltimatePatternView$e;,
        Lcom/uchia/patternview/UltimatePatternView$b;,
        Lcom/uchia/patternview/UltimatePatternView$a;,
        Lcom/uchia/patternview/UltimatePatternView$c;,
        Lcom/uchia/patternview/UltimatePatternView$d;
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u00ca\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\"\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002:\u000c\u00cb\u0001\u00cc\u0001\u00cd\u0001\u00ce\u0001\u00cf\u0001\u00d0\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005B\u0019\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008B!\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000bJ\u0011\u0010\u008f\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u0091\u0001\u001a\u00020JJ\u0008\u0010\u0092\u0001\u001a\u00030\u0090\u0001J\u001d\u0010\u0093\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u0008\u0010\u0096\u0001\u001a\u00030\u0090\u0001J\n\u0010\u0097\u0001\u001a\u00030\u0090\u0001H\u0002J\u001d\u0010\u0098\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u001d\u0010\u0099\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u0012\u0010\u009a\u0001\u001a\u00020\u00152\u0007\u0010\u009b\u0001\u001a\u00020\nH\u0016J\u0012\u0010\u009c\u0001\u001a\u00020\u00152\u0007\u0010\u009d\u0001\u001a\u00020\nH\u0016J\u0012\u0010\u009e\u0001\u001a\u00020\n2\u0007\u0010\u0094\u0001\u001a\u00020\u0015H\u0002J\t\u0010\u009f\u0001\u001a\u00020\nH\u0016J\t\u0010\u00a0\u0001\u001a\u00020\nH\u0016J\u0008\u0010\u00a1\u0001\u001a\u00030\u00a2\u0001J\u0012\u0010\u00a3\u0001\u001a\u00020\n2\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u0014\u0010\u00a4\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\u0014\u0010\u00a7\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\u0014\u0010\u00a8\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\u0014\u0010\u00a9\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\u0014\u0010\u00aa\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\n\u0010\u00ab\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010\u00ac\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010\u00ad\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010\u00ae\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0002J\u001c\u0010\u00af\u0001\u001a\u00030\u0090\u00012\u0006\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0002J\u001b\u0010\u00b0\u0001\u001a\u00020w2\u0007\u0010\u009d\u0001\u001a\u00020\n2\u0007\u0010\u00b1\u0001\u001a\u00020\nH\u0002J\u0013\u0010\u00b2\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u00b3\u0001\u001a\u00020JH\u0002J\t\u0010\u00b4\u0001\u001a\u00020\rH\u0016J\n\u0010\u00b5\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010\u00b6\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010\u00b7\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00b8\u0001\u001a\u00030\u00a2\u0001H\u0002J\u0016\u0010\u00b9\u0001\u001a\u00030\u0090\u00012\n\u0010\u00ba\u0001\u001a\u0005\u0018\u00010\u00a2\u0001H\u0002J\n\u0010\u00bb\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010\u00bc\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00bd\u0001\u001a\u00030\u00be\u0001H\u0014J\u001c\u0010\u00bf\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u00c0\u0001\u001a\u00020\n2\u0007\u0010\u00c1\u0001\u001a\u00020\nH\u0014J\u0013\u0010\u00c2\u0001\u001a\u00020\r2\u0008\u0010\u00a5\u0001\u001a\u00030\u00a6\u0001H\u0016J\n\u0010\u00c3\u0001\u001a\u00030\u00a2\u0001H\u0002J$\u0010\u00c4\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u009d\u0001\u001a\u00020\n2\u0007\u0010\u00b1\u0001\u001a\u00020\n2\u0008\u0010\u00c5\u0001\u001a\u00030\u00c6\u0001J\u0008\u0010\u00c7\u0001\u001a\u00030\u0090\u0001J\u0012\u0010\u00c8\u0001\u001a\u00030\u0090\u00012\u0008\u0010\u00c9\u0001\u001a\u00030\u00ca\u0001R\u000e\u0010\u000c\u001a\u00020\rX\u0082D\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u00020\u000fX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0018\"\u0004\u0008\u001d\u0010\u001aR\u000e\u0010\u001e\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u001f\u001a\u0004\u0018\u00010 X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u000e\u0010%\u001a\u00020\u0015X\u0082D\u00a2\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010\u0018\"\u0004\u0008(\u0010\u001aR\u000e\u0010)\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010*\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010.R\u001a\u0010/\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00080\u0010\u0018\"\u0004\u00081\u0010\u001aR\u001a\u00102\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00083\u0010\u0018\"\u0004\u00084\u0010\u001aR\u000e\u00105\u001a\u00020\u0015X\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u00106\u001a\u00020\u00048VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u00087\u00108R\u001a\u00109\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008:\u0010;\"\u0004\u0008<\u0010=R\u001a\u0010>\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008?\u0010;\"\u0004\u0008@\u0010=R\u000e\u0010A\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010E\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008F\u0010\u0018\"\u0004\u0008G\u0010\u001aR\u0014\u0010H\u001a\u0008\u0012\u0004\u0012\u00020J0IX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020LX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010O\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008P\u0010;\"\u0004\u0008Q\u0010=R\u001c\u0010R\u001a\u0004\u0018\u00010SX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008T\u0010U\"\u0004\u0008V\u0010WR\u001c\u0010X\u001a\u0004\u0018\u00010YX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008Z\u0010[\"\u0004\u0008\\\u0010]R\u001c\u0010^\u001a\u0004\u0018\u00010_X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008`\u0010a\"\u0004\u0008b\u0010cR\u001c\u0010d\u001a\u0004\u0018\u00010eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008f\u0010g\"\u0004\u0008h\u0010iR\u001c\u0010j\u001a\u0004\u0018\u00010kX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008l\u0010m\"\u0004\u0008n\u0010oR\u001a\u0010p\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008q\u0010\u0018\"\u0004\u0008r\u0010\u001aR\u001a\u0010s\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008t\u0010;\"\u0004\u0008u\u0010=R\u000e\u0010v\u001a\u00020wX\u0082.\u00a2\u0006\u0002\n\u0000R$\u0010z\u001a\u00020y2\u0006\u0010x\u001a\u00020y@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008{\u0010|\"\u0004\u0008}\u0010~R\u000e\u0010\u007f\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u0080\u0001\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0081\u0001\u0010\u0018\"\u0005\u0008\u0082\u0001\u0010\u001aR\u001d\u0010\u0083\u0001\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0084\u0001\u0010;\"\u0005\u0008\u0085\u0001\u0010=R\u001d\u0010\u0086\u0001\u001a\u00020\u0015X\u0096\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0087\u0001\u0010;\"\u0005\u0008\u0088\u0001\u0010=R\u000f\u0010\u0089\u0001\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u008a\u0001\u001a\u00020\nX\u0096\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u008b\u0001\u0010\u0018\"\u0005\u0008\u008c\u0001\u0010\u001aR\u0010\u0010\u008d\u0001\u001a\u00030\u008e\u0001X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00d1\u0001"
    }
    aMD = {
        "Lcom/uchia/patternview/UltimatePatternView;",
        "Landroid/view/View;",
        "Lcom/uchia/patternview/IPatternView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "defStyle",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "PROFILE_DRAWING",
        "",
        "animatingPeriodStart",
        "",
        "getAnimatingPeriodStart",
        "()J",
        "setAnimatingPeriodStart",
        "(J)V",
        "bottomPaddingRatio",
        "",
        "bottomRealPadding",
        "getBottomRealPadding",
        "()I",
        "setBottomRealPadding",
        "(I)V",
        "circleColor",
        "getCircleColor",
        "setCircleColor",
        "circleSize",
        "deleteIcon",
        "Landroid/graphics/drawable/Drawable;",
        "getDeleteIcon",
        "()Landroid/graphics/drawable/Drawable;",
        "setDeleteIcon",
        "(Landroid/graphics/drawable/Drawable;)V",
        "diameterFactor",
        "dotColor",
        "getDotColor",
        "setDotColor",
        "drawingProfilingStarted",
        "enableHapticFeedback",
        "getEnableHapticFeedback",
        "()Z",
        "setEnableHapticFeedback",
        "(Z)V",
        "gridColumns",
        "getGridColumns",
        "setGridColumns",
        "gridRows",
        "getGridRows",
        "setGridRows",
        "hitFactor",
        "hostContext",
        "getHostContext",
        "()Landroid/content/Context;",
        "inProgressX",
        "getInProgressX",
        "()F",
        "setInProgressX",
        "(F)V",
        "inProgressY",
        "getInProgressY",
        "setInProgressY",
        "inputEnabled",
        "invalidate",
        "Landroid/graphics/Rect;",
        "leftPaddingRatio",
        "leftRealPadding",
        "getLeftRealPadding",
        "setLeftRealPadding",
        "mPattern",
        "Ljava/util/ArrayList;",
        "Lcom/uchia/patternview/Cell;",
        "mPatternClearer",
        "Ljava/lang/Runnable;",
        "numberCircleRadius",
        "numberCircleStroke",
        "numberTextSize",
        "getNumberTextSize",
        "setNumberTextSize",
        "onPatternCellAddedListener",
        "Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;",
        "getOnPatternCellAddedListener",
        "()Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;",
        "setOnPatternCellAddedListener",
        "(Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;)V",
        "onPatternClearedListener",
        "Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;",
        "getOnPatternClearedListener",
        "()Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;",
        "setOnPatternClearedListener",
        "(Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;)V",
        "onPatternDetectedListener",
        "Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;",
        "getOnPatternDetectedListener",
        "()Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;",
        "setOnPatternDetectedListener",
        "(Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;)V",
        "onPatternSelectedListener",
        "Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;",
        "getOnPatternSelectedListener",
        "()Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;",
        "setOnPatternSelectedListener",
        "(Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;)V",
        "onPatternStartListener",
        "Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;",
        "getOnPatternStartListener",
        "()Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;",
        "setOnPatternStartListener",
        "(Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;)V",
        "pathColor",
        "getPathColor",
        "setPathColor",
        "pathWidth",
        "getPathWidth",
        "setPathWidth",
        "patternRule",
        "Lcom/uchia/patternview/rules/AbsPatternRule;",
        "value",
        "Lcom/uchia/patternview/rules/enums/PatternType;",
        "patternType",
        "getPatternType",
        "()Lcom/uchia/patternview/rules/enums/PatternType;",
        "setPatternType",
        "(Lcom/uchia/patternview/rules/enums/PatternType;)V",
        "rightPaddingRatio",
        "rightRealPadding",
        "getRightRealPadding",
        "setRightRealPadding",
        "squareHeight",
        "getSquareHeight",
        "setSquareHeight",
        "squareWidth",
        "getSquareWidth",
        "setSquareWidth",
        "topPaddingRatio",
        "topRealPadding",
        "getTopRealPadding",
        "setTopRealPadding",
        "touchEventMode",
        "Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;",
        "addCellToPattern",
        "",
        "newCell",
        "cancelClearDelay",
        "checkForNewHit",
        "x",
        "y",
        "clearPattern",
        "clearPatternDrawLookup",
        "detectAndAddHit",
        "detectAndAddHitByClickMode",
        "getCenterXForColumn",
        "column",
        "getCenterYForRow",
        "row",
        "getColumnHit",
        "getHostViewHeight",
        "getHostViewWidth",
        "getPatternString",
        "",
        "getRowHit",
        "handleActionDown",
        "event",
        "Landroid/view/MotionEvent;",
        "handleActionDownByTouchMode",
        "handleActionMove",
        "handleActionMoveByClickMode",
        "handleActionMoveByTouchMode",
        "handleActionUp",
        "handleActionUpByClickMode",
        "handleActionUpByTouchMode",
        "handleTouchDownByClickMode",
        "init",
        "initPattern",
        "col",
        "invalidateCellArea",
        "hitCell",
        "isHostInEditMode",
        "notifyCellAdded",
        "notifyPatternCleared",
        "notifyPatternDetected",
        "result",
        "notifyPatternSelected",
        "content",
        "notifyPatternStarted",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "onMeasure",
        "widthMeasureSpec",
        "heightMeasureSpec",
        "onTouchEvent",
        "patternToString",
        "registerClickEventByCell",
        "clickProxy",
        "Lcom/uchia/patternview/Cell$ClickListener;",
        "resetPattern",
        "setDisplayMode",
        "displayMode",
        "Lcom/uchia/patternview/rules/enums/DisplayMode;",
        "OnPatternCellAddedListener",
        "OnPatternClearedListener",
        "OnPatternDetectedListener",
        "OnPatternSelectedListener",
        "OnPatternStartListener",
        "TouchEventHandleMode",
        "patternview_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private circleColor:I

.field private circleSize:I

.field private dAA:F

.field private dAB:F

.field private dAC:F

.field private dAD:F

.field private dAE:F

.field private final dAF:Landroid/graphics/Rect;

.field private dAG:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/uchia/patternview/Cell;",
            ">;"
        }
    .end annotation
.end field

.field private dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

.field private dAI:Ldef/bob;

.field private final dAJ:Ljava/lang/Runnable;

.field private dAK:Lcom/uchia/patternview/rules/enums/PatternType;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field private dAL:Z

.field private dAM:Lcom/uchia/patternview/UltimatePatternView$e;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dAN:Lcom/uchia/patternview/UltimatePatternView$b;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dAO:Lcom/uchia/patternview/UltimatePatternView$a;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dAP:Lcom/uchia/patternview/UltimatePatternView$c;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dAQ:Lcom/uchia/patternview/UltimatePatternView$d;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dAR:F

.field private dAS:F

.field private dAT:F

.field private dAU:F

.field private dAV:J

.field private dAW:F

.field private dAX:I

.field private dAY:I

.field private dAZ:I

.field private final dAu:F

.field private final dAv:F

.field private dAw:Z

.field private final dAx:Z

.field private dAy:Z

.field private dAz:F

.field private dBa:I

.field private dBb:Landroid/graphics/drawable/Drawable;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dBc:F

.field private dBd:Ljava/util/HashMap;

.field private dotColor:I

.field private gridColumns:I

.field private gridRows:I

.field private pathColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 107
    invoke-direct {p0, p1, v0}, Lcom/uchia/patternview/UltimatePatternView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 110
    invoke-direct {p0, p1, p2, v0}, Lcom/uchia/patternview/UltimatePatternView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p3, 0x3f19999a    # 0.6f

    .line 35
    iput p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAu:F

    const p3, 0x3dcccccd    # 0.1f

    .line 36
    iput p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAv:F

    const/4 p3, 0x1

    .line 40
    iput-boolean p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAw:Z

    .line 51
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAF:Landroid/graphics/Rect;

    .line 54
    sget-object v0, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->GestureMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    .line 57
    new-instance v0, Lcom/uchia/patternview/UltimatePatternView$g;

    invoke-direct {v0, p0}, Lcom/uchia/patternview/UltimatePatternView$g;-><init>(Lcom/uchia/patternview/UltimatePatternView;)V

    check-cast v0, Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAJ:Ljava/lang/Runnable;

    .line 63
    sget-object v0, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAK:Lcom/uchia/patternview/rules/enums/PatternType;

    .line 71
    iput-boolean p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAL:Z

    const/high16 p3, -0x40800000    # -1.0f

    .line 89
    iput p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAT:F

    .line 90
    iput p3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAU:F

    .line 114
    invoke-direct {p0, p1, p2}, Lcom/uchia/patternview/UltimatePatternView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private final D(Landroid/view/MotionEvent;)V
    .locals 2

    .line 392
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    sget-object v1, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->ClickMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    if-ne v0, v1, :cond_0

    .line 393
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->F(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 395
    :cond_0
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->E(Landroid/view/MotionEvent;)V

    :goto_0
    return-void
.end method

.method private final E(Landroid/view/MotionEvent;)V
    .locals 8

    .line 401
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    .line 402
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 403
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 404
    invoke-direct {p0, v0, p1}, Lcom/uchia/patternview/UltimatePatternView;->O(FF)Lcom/uchia/patternview/Cell;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 406
    iget-object v3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v3, :cond_0

    const-string v4, "patternRule"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v3, v2}, Ldef/bob;->fW(Z)V

    .line 407
    iget-object v3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v3, :cond_1

    const-string v4, "patternRule"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    sget-object v4, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    invoke-virtual {v3, v4}, Ldef/bob;->a(Lcom/uchia/patternview/rules/enums/DisplayMode;)V

    .line 408
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFb()V

    goto :goto_0

    .line 417
    :cond_2
    iget-object v3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v3, :cond_3

    const-string v4, "patternRule"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ldef/bob;->fW(Z)V

    .line 418
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFc()V

    :goto_0
    if-eqz v1, :cond_4

    .line 421
    invoke-virtual {v1}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v3

    .line 422
    invoke-virtual {v1}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result v1

    .line 424
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 425
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result v6

    div-float/2addr v6, v5

    sub-float v5, v3, v4

    float-to-int v5, v5

    sub-float v7, v1, v6

    float-to-int v7, v7

    add-float/2addr v3, v4

    float-to-int v3, v3

    add-float/2addr v1, v6

    float-to-int v1, v1

    .line 427
    invoke-virtual {p0, v5, v7, v3, v1}, Lcom/uchia/patternview/UltimatePatternView;->invalidate(IIII)V

    .line 431
    :cond_4
    invoke-virtual {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressX(F)V

    .line 432
    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressY(F)V

    .line 433
    iget-boolean p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAx:Z

    if-eqz p1, :cond_5

    .line 434
    iget-boolean p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    if-nez p1, :cond_5

    const-string p1, "LockPatternDrawing"

    .line 435
    invoke-static {p1}, Landroid/os/Debug;->startMethodTracing(Ljava/lang/String;)V

    .line 436
    iput-boolean v2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    :cond_5
    return-void
.end method

.method private final F(Landroid/view/MotionEvent;)V
    .locals 3

    .line 442
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 443
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 444
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    .line 445
    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v1, :cond_0

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v1}, Ldef/bob;->aFs()V

    .line 446
    invoke-direct {p0, v0, p1}, Lcom/uchia/patternview/UltimatePatternView;->N(FF)Lcom/uchia/patternview/Cell;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 450
    invoke-virtual {p1, v0}, Lcom/uchia/patternview/Cell;->setSelected(Z)V

    .line 451
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->a(Lcom/uchia/patternview/Cell;)V

    .line 452
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFb()V

    :cond_1
    return-void
.end method

.method private final G(Landroid/view/MotionEvent;)V
    .locals 2

    .line 490
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    sget-object v1, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->ClickMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    if-ne v0, v1, :cond_0

    .line 491
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->H(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 493
    :cond_0
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->I(Landroid/view/MotionEvent;)V

    :goto_0
    return-void
.end method

.method private final H(Landroid/view/MotionEvent;)V
    .locals 8

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v0

    if-ltz v0, :cond_8

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 501
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getHistoricalX(I)F

    move-result v3

    goto :goto_1

    .line 503
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    :goto_1
    if-ge v2, v0, :cond_1

    .line 507
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result v4

    goto :goto_2

    .line 509
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 512
    :goto_2
    iget-object v5, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v5, :cond_2

    const-string v6, "mPattern"

    invoke-static {v6}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_5

    .line 513
    iget-object v5, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v5, :cond_3

    const-string v6, "mPattern"

    invoke-static {v6}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/uchia/patternview/Cell;

    .line 514
    iget-object v6, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v6, :cond_4

    const-string v7, "patternRule"

    invoke-static {v7}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    const-string v7, "hitCell"

    invoke-static {v5, v7}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v5, v3, v4}, Ldef/bob;->a(Lcom/uchia/patternview/Cell;FF)Z

    move-result v3

    invoke-virtual {v5, v3}, Lcom/uchia/patternview/Cell;->setSelected(Z)V

    .line 515
    invoke-direct {p0, v5}, Lcom/uchia/patternview/UltimatePatternView;->a(Lcom/uchia/patternview/Cell;)V

    goto :goto_3

    .line 517
    :cond_5
    invoke-direct {p0, v3, v4}, Lcom/uchia/patternview/UltimatePatternView;->O(FF)Lcom/uchia/patternview/Cell;

    move-result-object v3

    .line 518
    iget-object v4, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v4, :cond_6

    const-string v5, "mPattern"

    invoke-static {v5}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eqz v3, :cond_7

    if-nez v4, :cond_7

    const/4 v4, 0x1

    .line 520
    invoke-virtual {v3, v4}, Lcom/uchia/patternview/Cell;->setSelected(Z)V

    .line 521
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->performClick()Z

    .line 523
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFb()V

    .line 524
    invoke-direct {p0, v3}, Lcom/uchia/patternview/UltimatePatternView;->a(Lcom/uchia/patternview/Cell;)V

    :cond_7
    :goto_3
    if-eq v2, v0, :cond_8

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method

.method private final I(Landroid/view/MotionEvent;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 534
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_12

    if-ge v4, v2, :cond_0

    .line 537
    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getHistoricalX(I)F

    move-result v5

    goto :goto_1

    .line 539
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    :goto_1
    if-ge v4, v2, :cond_1

    .line 543
    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result v6

    goto :goto_2

    .line 545
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 547
    :goto_2
    iget-object v7, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v7, :cond_2

    const-string v8, "mPattern"

    invoke-static {v8}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 548
    invoke-direct {v0, v5, v6}, Lcom/uchia/patternview/UltimatePatternView;->O(FF)Lcom/uchia/patternview/Cell;

    move-result-object v8

    .line 549
    iget-object v9, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v9, :cond_3

    const-string v10, "mPattern"

    invoke-static {v10}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-eqz v8, :cond_5

    const/4 v10, 0x1

    if-ne v9, v10, :cond_5

    .line 551
    iget-object v11, v0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v11, :cond_4

    const-string v12, "patternRule"

    invoke-static {v12}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v11, v10}, Ldef/bob;->fW(Z)V

    .line 552
    invoke-direct/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->aFb()V

    .line 555
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getInProgressX()F

    move-result v10

    sub-float v10, v5, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    .line 556
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getInProgressY()F

    move-result v11

    sub-float v11, v6, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    add-float/2addr v10, v11

    .line 557
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v11

    const v12, 0x3c23d70a    # 0.01f

    mul-float v11, v11, v12

    cmpl-float v10, v10, v11

    if-lez v10, :cond_11

    .line 558
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getInProgressX()F

    move-result v10

    .line 559
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getInProgressY()F

    move-result v11

    .line 561
    invoke-virtual {v0, v5}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressX(F)V

    .line 562
    invoke-virtual {v0, v6}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressY(F)V

    .line 564
    iget-object v12, v0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v12, :cond_6

    const-string v13, "patternRule"

    invoke-static {v13}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v12}, Ldef/bob;->aFp()Z

    move-result v12

    if-eqz v12, :cond_10

    if-lez v9, :cond_10

    .line 565
    iget-object v12, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v12, :cond_7

    const-string v13, "mPattern"

    invoke-static {v13}, Ldef/bzs;->nd(Ljava/lang/String;)V

    .line 566
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v13

    iget v14, v0, Lcom/uchia/patternview/UltimatePatternView;->dAv:F

    mul-float v13, v13, v14

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float v13, v13, v14

    add-int/lit8 v14, v9, -0x1

    .line 568
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/uchia/patternview/Cell;

    .line 570
    invoke-virtual {v15}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v1

    .line 571
    invoke-virtual {v15}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v15

    invoke-virtual {v0, v15}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result v15

    move/from16 v16, v2

    .line 578
    iget-object v2, v0, Lcom/uchia/patternview/UltimatePatternView;->dAF:Landroid/graphics/Rect;

    cmpg-float v17, v1, v5

    if-gez v17, :cond_8

    move/from16 v17, v5

    move v5, v1

    goto :goto_3

    :cond_8
    move/from16 v17, v1

    :goto_3
    cmpg-float v18, v15, v6

    if-gez v18, :cond_9

    move/from16 v18, v6

    move v6, v15

    goto :goto_4

    :cond_9
    move/from16 v18, v15

    :goto_4
    sub-float/2addr v5, v13

    float-to-int v5, v5

    sub-float/2addr v6, v13

    float-to-int v6, v6

    move/from16 v19, v3

    add-float v3, v17, v13

    float-to-int v3, v3

    move/from16 v20, v4

    add-float v4, v18, v13

    float-to-int v4, v4

    .line 598
    invoke-virtual {v2, v5, v6, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    cmpg-float v3, v1, v10

    if-gez v3, :cond_a

    goto :goto_5

    :cond_a
    move/from16 v21, v10

    move v10, v1

    move/from16 v1, v21

    :goto_5
    cmpg-float v3, v15, v11

    if-gez v3, :cond_b

    goto :goto_6

    :cond_b
    move/from16 v21, v15

    move v15, v11

    move/from16 v11, v21

    :goto_6
    sub-float/2addr v1, v13

    float-to-int v1, v1

    sub-float/2addr v15, v13

    float-to-int v3, v15

    add-float/2addr v10, v13

    float-to-int v4, v10

    add-float/2addr v11, v13

    float-to-int v5, v11

    .line 620
    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/graphics/Rect;->union(IIII)V

    if-eqz v8, :cond_f

    .line 627
    invoke-virtual {v8}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v1

    .line 628
    invoke-virtual {v8}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result v3

    const/4 v4, 0x2

    if-lt v9, v4, :cond_e

    sub-int/2addr v9, v7

    sub-int/2addr v14, v9

    .line 632
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/uchia/patternview/Cell;

    .line 634
    invoke-virtual {v4}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v5

    .line 635
    invoke-virtual {v4}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result v4

    cmpg-float v6, v1, v5

    if-gez v6, :cond_c

    goto :goto_7

    :cond_c
    move/from16 v21, v5

    move v5, v1

    move/from16 v1, v21

    :goto_7
    cmpg-float v6, v3, v4

    if-gez v6, :cond_d

    goto :goto_8

    :cond_d
    move/from16 v21, v4

    move v4, v3

    move/from16 v3, v21

    goto :goto_8

    :cond_e
    move v5, v1

    move v4, v3

    .line 659
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    .line 660
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result v8

    div-float/2addr v8, v7

    sub-float/2addr v1, v6

    float-to-int v1, v1

    sub-float/2addr v3, v8

    float-to-int v3, v3

    add-float/2addr v5, v6

    float-to-int v5, v5

    add-float/2addr v4, v8

    float-to-int v4, v4

    .line 662
    invoke-virtual {v2, v1, v3, v5, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 668
    :cond_f
    invoke-virtual {v0, v2}, Lcom/uchia/patternview/UltimatePatternView;->invalidate(Landroid/graphics/Rect;)V

    goto :goto_9

    :cond_10
    move/from16 v16, v2

    move/from16 v19, v3

    move/from16 v20, v4

    .line 670
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->invalidate()V

    goto :goto_9

    :cond_11
    move/from16 v16, v2

    move/from16 v19, v3

    move/from16 v20, v4

    :goto_9
    add-int/lit8 v4, v20, 0x1

    move/from16 v2, v16

    move/from16 v3, v19

    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 674
    :cond_12
    invoke-virtual/range {p0 .. p0}, Lcom/uchia/patternview/UltimatePatternView;->invalidate()V

    return-void
.end method

.method private final M(FF)Lcom/uchia/patternview/Cell;
    .locals 3

    .line 308
    invoke-direct {p0, p2}, Lcom/uchia/patternview/UltimatePatternView;->bv(F)I

    move-result p2

    const/4 v0, 0x0

    if-gez p2, :cond_0

    return-object v0

    .line 312
    :cond_0
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->bu(F)I

    move-result p1

    if-gez p1, :cond_1

    return-object v0

    .line 317
    :cond_1
    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v1, :cond_2

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v1, p2, p1}, Ldef/bob;->bt(II)Z

    move-result v1

    if-nez v1, :cond_8

    .line 318
    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v1, :cond_3

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v1, p2}, Ldef/bob;->qt(I)Z

    move-result v1

    if-nez v1, :cond_8

    .line 319
    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v1, :cond_4

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v1, p1}, Ldef/bob;->qs(I)Z

    move-result v1

    if-nez v1, :cond_8

    .line 320
    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v1, :cond_5

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {v1, p2, p1}, Ldef/bob;->ck(II)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    .line 323
    :cond_6
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_7

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_7
    invoke-virtual {v0, p2, p1}, Ldef/bob;->cj(II)Lcom/uchia/patternview/Cell;

    move-result-object v0

    :cond_8
    :goto_0
    return-object v0
.end method

.method private final N(FF)Lcom/uchia/patternview/Cell;
    .locals 1

    .line 328
    invoke-direct {p0, p1, p2}, Lcom/uchia/patternview/UltimatePatternView;->M(FF)Lcom/uchia/patternview/Cell;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 330
    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->b(Lcom/uchia/patternview/Cell;)V

    .line 331
    iget-boolean p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAL:Z

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    const/4 v0, 0x3

    .line 332
    invoke-virtual {p0, p2, v0}, Lcom/uchia/patternview/UltimatePatternView;->performHapticFeedback(II)Z

    :cond_0
    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private final O(FF)Lcom/uchia/patternview/Cell;
    .locals 18

    move-object/from16 v0, p0

    .line 344
    invoke-direct/range {p0 .. p2}, Lcom/uchia/patternview/UltimatePatternView;->M(FF)Lcom/uchia/patternview/Cell;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 349
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 350
    iget-object v3, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v3, :cond_0

    const-string v4, "mPattern"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_7

    .line 351
    iget-object v3, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v3, :cond_1

    const-string v5, "mPattern"

    invoke-static {v5}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    iget-object v5, v0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v5, :cond_2

    const-string v6, "mPattern"

    invoke-static {v6}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/uchia/patternview/Cell;

    .line 352
    invoke-virtual {v1}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v5

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v6

    sub-int/2addr v5, v6

    .line 353
    invoke-virtual {v1}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v6

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v7

    sub-int/2addr v6, v7

    const/4 v7, -0x1

    if-lez v5, :cond_3

    const/4 v8, 0x1

    goto :goto_0

    :cond_3
    const/4 v8, -0x1

    :goto_0
    if-lez v6, :cond_4

    const/4 v7, 0x1

    :cond_4
    if-nez v5, :cond_5

    .line 358
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/4 v6, 0x1

    :goto_1
    if-ge v6, v5, :cond_7

    .line 359
    new-instance v15, Lcom/uchia/patternview/Cell;

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v9

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v8

    mul-int v10, v6, v7

    add-int/2addr v10, v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x3c

    const/16 v17, 0x0

    move-object v8, v15

    move-object v4, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-direct/range {v8 .. v16}, Lcom/uchia/patternview/Cell;-><init>(IIIIZZILdef/bzf;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    if-nez v6, :cond_6

    .line 362
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v5, 0x1

    :goto_2
    if-ge v5, v4, :cond_7

    .line 363
    new-instance v6, Lcom/uchia/patternview/Cell;

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v7

    mul-int v9, v5, v8

    add-int v10, v7, v9

    .line 364
    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x3c

    const/16 v17, 0x0

    move-object v9, v6

    .line 363
    invoke-direct/range {v9 .. v17}, Lcom/uchia/patternview/Cell;-><init>(IIIIZZILdef/bzf;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 366
    :cond_6
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ne v4, v6, :cond_7

    .line 367
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v5, 0x1

    :goto_3
    if-ge v5, v4, :cond_7

    .line 368
    new-instance v6, Lcom/uchia/patternview/Cell;

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v9

    mul-int v10, v5, v8

    add-int/2addr v10, v9

    .line 369
    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v9

    mul-int v11, v5, v7

    add-int/2addr v11, v9

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x3c

    const/16 v17, 0x0

    move-object v9, v6

    .line 368
    invoke-direct/range {v9 .. v17}, Lcom/uchia/patternview/Cell;-><init>(IIIIZZILdef/bzf;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 374
    :cond_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/uchia/patternview/Cell;

    if-eqz v3, :cond_8

    .line 375
    iget-object v4, v0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v4, :cond_9

    const-string v5, "patternRule"

    invoke-static {v5}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v4, v3}, Ldef/bob;->c(Lcom/uchia/patternview/Cell;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 376
    invoke-virtual {v0, v3}, Lcom/uchia/patternview/UltimatePatternView;->b(Lcom/uchia/patternview/Cell;)V

    goto :goto_4

    .line 379
    :cond_a
    invoke-virtual {v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->b(Lcom/uchia/patternview/Cell;)V

    .line 380
    iget-boolean v2, v0, Lcom/uchia/patternview/UltimatePatternView;->dAL:Z

    if-eqz v2, :cond_b

    const/4 v2, 0x3

    const/4 v3, 0x1

    .line 381
    invoke-virtual {v0, v3, v2}, Lcom/uchia/patternview/UltimatePatternView;->performHapticFeedback(II)Z

    :cond_b
    return-object v1

    :cond_c
    const/4 v1, 0x0

    return-object v1
.end method

.method private final a(Lcom/uchia/patternview/Cell;)V
    .locals 5

    .line 478
    invoke-virtual {p1}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v0

    .line 479
    invoke-virtual {p1}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result p1

    .line 481
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 482
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result v3

    div-float/2addr v3, v2

    sub-float v2, v0, v1

    float-to-int v2, v2

    sub-float v4, p1, v3

    float-to-int v4, v4

    add-float/2addr v0, v1

    float-to-int v0, v0

    add-float/2addr p1, v3

    float-to-int p1, p1

    .line 484
    invoke-virtual {p0, v2, v4, v0, p1}, Lcom/uchia/patternview/UltimatePatternView;->invalidate(IIII)V

    return-void
.end method

.method public static final synthetic a(Lcom/uchia/patternview/UltimatePatternView;Lcom/uchia/patternview/Cell;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/Cell;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->a(Lcom/uchia/patternview/Cell;)V

    return-void
.end method

.method private final aES()V
    .locals 2

    .line 678
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    sget-object v1, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->ClickMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    if-ne v0, v1, :cond_0

    .line 679
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEU()V

    goto :goto_0

    .line 681
    :cond_0
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aET()V

    :goto_0
    return-void
.end method

.method private final aET()V
    .locals 3

    .line 687
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 688
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_1

    const-string v2, "patternRule"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0, v1}, Ldef/bob;->fW(Z)V

    .line 689
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getPatternString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->me(Ljava/lang/String;)V

    .line 690
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->invalidate()V

    .line 692
    :cond_2
    iget-boolean v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAx:Z

    if-eqz v0, :cond_3

    .line 693
    iget-boolean v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    if-eqz v0, :cond_3

    .line 694
    invoke-static {}, Landroid/os/Debug;->stopMethodTracing()V

    .line 695
    iput-boolean v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    :cond_3
    return-void
.end method

.method private final aEU()V
    .locals 4

    .line 701
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 702
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/uchia/patternview/Cell;

    .line 704
    invoke-virtual {v0}, Lcom/uchia/patternview/Cell;->aEO()Lcom/uchia/patternview/Cell$b;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    sget-object v3, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->ClickMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    if-ne v2, v3, :cond_2

    .line 705
    invoke-virtual {v0}, Lcom/uchia/patternview/Cell;->aEO()Lcom/uchia/patternview/Cell$b;

    move-result-object v2

    if-eqz v2, :cond_4

    const-string v3, "hitCell"

    invoke-static {v0, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Lcom/uchia/patternview/Cell$b;->click(Lcom/uchia/patternview/Cell;)V

    goto :goto_0

    .line 707
    :cond_2
    iget-object v2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v2, :cond_3

    const-string v3, "patternRule"

    invoke-static {v3}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    const-string v3, "hitCell"

    invoke-static {v0, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ldef/bob;->d(Lcom/uchia/patternview/Cell;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/uchia/patternview/UltimatePatternView;->mf(Ljava/lang/String;)V

    .line 710
    :cond_4
    :goto_0
    invoke-virtual {v0, v1}, Lcom/uchia/patternview/Cell;->setSelected(Z)V

    .line 712
    new-instance v1, Lcom/uchia/patternview/UltimatePatternView$f;

    invoke-direct {v1, p0, v0}, Lcom/uchia/patternview/UltimatePatternView$f;-><init>(Lcom/uchia/patternview/UltimatePatternView;Lcom/uchia/patternview/Cell;)V

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x50

    invoke-virtual {p0, v1, v2, v3}, Lcom/uchia/patternview/UltimatePatternView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method

.method private final aEV()Ljava/lang/String;
    .locals 5

    .line 721
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    if-nez v0, :cond_1

    const-string v0, ""

    return-object v0

    .line 724
    :cond_1
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 725
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    .line 727
    iget-object v3, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v3, :cond_3

    const-string v4, "mPattern"

    invoke-static {v4}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/uchia/patternview/Cell;

    invoke-virtual {v3}, Lcom/uchia/patternview/Cell;->getId()Ljava/lang/String;

    move-result-object v3

    .line 728
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v0, -0x1

    if-eq v2, v3, :cond_4

    const-string v3, "&"

    .line 730
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 733
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "res.toString()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final aEZ()V
    .locals 2

    .line 807
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_0

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ldef/bob;->akc()V

    return-void
.end method

.method private final aFa()V
    .locals 1

    .line 812
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAO:Lcom/uchia/patternview/UltimatePatternView$a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/uchia/patternview/UltimatePatternView$a;->aFe()V

    :cond_0
    return-void
.end method

.method private final aFb()V
    .locals 1

    .line 816
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAM:Lcom/uchia/patternview/UltimatePatternView$e;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/uchia/patternview/UltimatePatternView$e;->aFg()V

    :cond_0
    return-void
.end method

.method private final aFc()V
    .locals 1

    .line 825
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAN:Lcom/uchia/patternview/UltimatePatternView$b;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/uchia/patternview/UltimatePatternView$b;->aFf()V

    :cond_0
    return-void
.end method

.method private final bu(F)I
    .locals 7

    .line 276
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v0

    .line 277
    iget v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAu:F

    mul-float v1, v1, v0

    .line 279
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getLeftRealPadding()I

    move-result v2

    int-to-float v2, v2

    sub-float v3, v0, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 280
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridColumns()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    int-to-float v5, v4

    mul-float v5, v5, v0

    add-float/2addr v5, v2

    cmpl-float v6, p1, v5

    if-ltz v6, :cond_0

    add-float/2addr v5, v1

    cmpg-float v5, p1, v5

    if-gtz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private final bv(F)I
    .locals 7

    .line 292
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result v0

    .line 293
    iget v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAu:F

    mul-float v1, v1, v0

    .line 295
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getRightRealPadding()I

    move-result v2

    int-to-float v2, v2

    sub-float v3, v0, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 296
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridRows()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    int-to-float v5, v4

    mul-float v5, v5, v0

    add-float/2addr v5, v2

    cmpl-float v6, p1, v5

    if-ltz v6, :cond_0

    add-float/2addr v5, v1

    cmpg-float v5, p1, v5

    if-gtz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private final ch(II)Ldef/bob;
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAK:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/d;->dBf:[I

    invoke-virtual {v0}, Lcom/uchia/patternview/rules/enums/PatternType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    .line 195
    new-instance p1, Lkotlin/t;

    invoke-direct {p1}, Lkotlin/t;-><init>()V

    throw p1

    .line 194
    :pswitch_0
    sget-object v0, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->ClickMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    .line 195
    new-instance v0, Ldef/bof;

    move-object v1, p0

    check-cast v1, Lcom/uchia/patternview/b;

    invoke-direct {v0, p1, p2, v1}, Ldef/bof;-><init>(IILcom/uchia/patternview/b;)V

    check-cast v0, Ldef/bob;

    goto :goto_0

    .line 190
    :pswitch_1
    sget-object v0, Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;->GestureMode:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAH:Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;

    .line 191
    new-instance v0, Ldef/boc;

    move-object v1, p0

    check-cast v1, Lcom/uchia/patternview/b;

    invoke-direct {v0, p1, p2, v1}, Ldef/boc;-><init>(IILcom/uchia/patternview/b;)V

    check-cast v0, Ldef/bob;

    .line 198
    :goto_0
    iget p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAE:F

    invoke-virtual {v0, p1}, Ldef/bob;->bx(F)V

    .line 199
    iget p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAD:F

    invoke-virtual {v0, p1}, Ldef/bob;->bw(F)V

    .line 200
    iget p1, p0, Lcom/uchia/patternview/UltimatePatternView;->circleColor:I

    invoke-virtual {v0, p1}, Ldef/bob;->setCircleColor(I)V

    .line 201
    iget p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dotColor:I

    invoke-virtual {v0, p1}, Ldef/bob;->setDotColor(I)V

    .line 202
    iget p1, p0, Lcom/uchia/patternview/UltimatePatternView;->pathColor:I

    invoke-virtual {v0, p1}, Ldef/bob;->setPathColor(I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 118
    sget-object v0, Lcom/uchia/patternview/c$l;->UltimatePatternView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 122
    :try_start_0
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_gridColumns:I

    const/4 v0, 0x3

    .line 121
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/uchia/patternview/UltimatePatternView;->setGridColumns(I)V

    .line 124
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_gridRows:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/uchia/patternview/UltimatePatternView;->setGridRows(I)V

    .line 127
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_number_textSize:I

    const/high16 v0, 0x41c00000    # 24.0f

    .line 126
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/uchia/patternview/UltimatePatternView;->setNumberTextSize(F)V

    .line 130
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_circleSize:I

    const/16 v0, 0x14

    .line 129
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->circleSize:I

    .line 133
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_circleColor:I

    const/high16 v0, -0x1000000

    .line 132
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->circleColor:I

    .line 136
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_dotColor:I

    .line 135
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dotColor:I

    .line 139
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_pathColor:I

    .line 138
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->pathColor:I

    .line 142
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_pathWidth:I

    const/4 v0, 0x5

    .line 141
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    int-to-float p2, p2

    const/4 v0, 0x0

    add-float/2addr p2, v0

    .line 143
    invoke-virtual {p0, p2}, Lcom/uchia/patternview/UltimatePatternView;->setPathWidth(F)V

    .line 146
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_left_padding_ratio:I

    .line 145
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAz:F

    .line 148
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_top_padding_ratio:I

    .line 147
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAB:F

    .line 150
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_right_padding_ratio:I

    .line 149
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAA:F

    .line 152
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_bottom_padding_ratio:I

    .line 151
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAC:F

    .line 154
    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAz:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAz:F

    .line 155
    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAB:F

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAB:F

    .line 156
    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAA:F

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAA:F

    .line 157
    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAC:F

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAC:F

    .line 160
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_number_click_circle_radius:I

    const/high16 v1, 0x42c80000    # 100.0f

    .line 159
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAD:F

    .line 164
    sget p2, Lcom/uchia/patternview/c$l;->UltimatePatternView_upv_number_click_circle_stroke:I

    .line 163
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAE:F

    .line 167
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridRows()I

    move-result p2

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridColumns()I

    move-result v0

    invoke-direct {p0, p2, v0}, Lcom/uchia/patternview/UltimatePatternView;->ch(II)Ldef/bob;

    move-result-object p2

    iput-object p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 174
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez p2, :cond_0

    const-string v0, "patternRule"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p2}, Ldef/bob;->getSize()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    return-void

    :catchall_0
    move-exception p2

    .line 171
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private final me(Ljava/lang/String;)V
    .locals 1

    .line 820
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAP:Lcom/uchia/patternview/UltimatePatternView$c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/uchia/patternview/UltimatePatternView$c;->gu(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final mf(Ljava/lang/String;)V
    .locals 1

    .line 829
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAQ:Lcom/uchia/patternview/UltimatePatternView$d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/uchia/patternview/UltimatePatternView$d;->gw(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(IILcom/uchia/patternview/Cell$b;)V
    .locals 2
    .param p3    # Lcom/uchia/patternview/Cell$b;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "clickProxy"

    invoke-static {p3, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 797
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_0

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0, p1, p2}, Ldef/bob;->cj(II)Lcom/uchia/patternview/Cell;

    move-result-object p1

    .line 798
    invoke-virtual {p1, p3}, Lcom/uchia/patternview/Cell;->a(Lcom/uchia/patternview/Cell$b;)V

    return-void
.end method

.method public aER()Z
    .locals 1

    .line 751
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->isInEditMode()Z

    move-result v0

    return v0
.end method

.method public final aEW()V
    .locals 2

    .line 760
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 761
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEZ()V

    .line 762
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_1

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    sget-object v1, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    invoke-virtual {v0, v1}, Ldef/bob;->a(Lcom/uchia/patternview/rules/enums/DisplayMode;)V

    .line 763
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->invalidate()V

    return-void
.end method

.method public final aEX()V
    .locals 0

    .line 767
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEY()V

    .line 768
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    .line 769
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFc()V

    return-void
.end method

.method public final aEY()V
    .locals 1

    .line 773
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAJ:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aFd()V
    .locals 1

    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public final b(Lcom/uchia/patternview/Cell;)V
    .locals 2
    .param p1    # Lcom/uchia/patternview/Cell;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "newCell"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 754
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_0

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldef/bob;->a(Lcom/uchia/patternview/Cell;Z)V

    .line 755
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    const-string v1, "mPattern"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 756
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFa()V

    return-void
.end method

.method public getAnimatingPeriodStart()J
    .locals 2

    .line 92
    iget-wide v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAV:J

    return-wide v0
.end method

.method public getBottomRealPadding()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBa:I

    return v0
.end method

.method public final getCircleColor()I
    .locals 1

    .line 74
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->circleColor:I

    return v0
.end method

.method public getDeleteIcon()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBb:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final getDotColor()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dotColor:I

    return v0
.end method

.method public final getEnableHapticFeedback()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAL:Z

    return v0
.end method

.method public getGridColumns()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->gridColumns:I

    return v0
.end method

.method public getGridRows()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->gridRows:I

    return v0
.end method

.method public getHostContext()Landroid/content/Context;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public getHostViewHeight()I
    .locals 1

    .line 747
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getMeasuredHeight()I

    move-result v0

    return v0
.end method

.method public getHostViewWidth()I
    .locals 1

    .line 745
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getMeasuredWidth()I

    move-result v0

    return v0
.end method

.method public getInProgressX()F
    .locals 1

    .line 89
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAT:F

    return v0
.end method

.method public getInProgressY()F
    .locals 1

    .line 90
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAU:F

    return v0
.end method

.method public getLeftRealPadding()I
    .locals 1

    .line 96
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAX:I

    return v0
.end method

.method public getNumberTextSize()F
    .locals 1

    .line 749
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBc:F

    return v0
.end method

.method public final getOnPatternCellAddedListener()Lcom/uchia/patternview/UltimatePatternView$a;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAO:Lcom/uchia/patternview/UltimatePatternView$a;

    return-object v0
.end method

.method public final getOnPatternClearedListener()Lcom/uchia/patternview/UltimatePatternView$b;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAN:Lcom/uchia/patternview/UltimatePatternView$b;

    return-object v0
.end method

.method public final getOnPatternDetectedListener()Lcom/uchia/patternview/UltimatePatternView$c;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAP:Lcom/uchia/patternview/UltimatePatternView$c;

    return-object v0
.end method

.method public final getOnPatternSelectedListener()Lcom/uchia/patternview/UltimatePatternView$d;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAQ:Lcom/uchia/patternview/UltimatePatternView$d;

    return-object v0
.end method

.method public final getOnPatternStartListener()Lcom/uchia/patternview/UltimatePatternView$e;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAM:Lcom/uchia/patternview/UltimatePatternView$e;

    return-object v0
.end method

.method public final getPathColor()I
    .locals 1

    .line 73
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->pathColor:I

    return v0
.end method

.method public getPathWidth()F
    .locals 1

    .line 94
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAW:F

    return v0
.end method

.method public final getPatternString()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 803
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEV()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getPatternType()Lcom/uchia/patternview/rules/enums/PatternType;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAK:Lcom/uchia/patternview/rules/enums/PatternType;

    return-object v0
.end method

.method public getRightRealPadding()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAZ:I

    return v0
.end method

.method public getSquareHeight()F
    .locals 1

    .line 84
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAS:F

    return v0
.end method

.method public getSquareWidth()F
    .locals 1

    .line 83
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAR:F

    return v0
.end method

.method public getTopRealPadding()I
    .locals 1

    .line 97
    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAY:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "canvas"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_0

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ldef/bob;->aFt()Ldef/bod;

    move-result-object v0

    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez v1, :cond_1

    const-string v2, "mPattern"

    invoke-static {v2}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-interface {v0, p1, v1}, Ldef/bod;->a(Landroid/graphics/Canvas;Ljava/util/ArrayList;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 210
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 211
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 212
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    const/high16 v2, -0x80000000

    if-ne p1, v2, :cond_0

    .line 214
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridColumns()I

    move-result p1

    iget v0, p0, Lcom/uchia/patternview/UltimatePatternView;->circleSize:I

    mul-int v0, v0, p1

    .line 216
    :cond_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    if-ne p1, v2, :cond_1

    .line 218
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridRows()I

    move-result p1

    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->circleSize:I

    mul-int v1, p1, p2

    .line 221
    :cond_1
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getPaddingLeft()I

    move-result p1

    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAz:F

    int-to-float v2, v0

    mul-float p2, p2, v2

    float-to-int p2, p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setLeftRealPadding(I)V

    .line 222
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getPaddingRight()I

    move-result p1

    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAA:F

    mul-float p2, p2, v2

    float-to-int p2, p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setRightRealPadding(I)V

    .line 223
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getPaddingTop()I

    move-result p1

    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAB:F

    int-to-float v2, v1

    mul-float p2, p2, v2

    float-to-int p2, p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setTopRealPadding(I)V

    .line 224
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getPaddingBottom()I

    move-result p1

    iget p2, p0, Lcom/uchia/patternview/UltimatePatternView;->dAC:F

    mul-float p2, p2, v2

    float-to-int p2, p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setBottomRealPadding(I)V

    .line 226
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getLeftRealPadding()I

    move-result p1

    sub-int p1, v0, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getRightRealPadding()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridColumns()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setSquareWidth(F)V

    .line 227
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getTopRealPadding()I

    move-result p1

    sub-int p1, v1, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getBottomRealPadding()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridRows()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setSquareHeight(F)V

    .line 229
    invoke-virtual {p0, v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "event"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    iget-boolean v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAw:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 242
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    return v1

    .line 257
    :pswitch_0
    iget-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez p1, :cond_1

    const-string v0, "patternRule"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1, v1}, Ldef/bob;->fW(Z)V

    .line 258
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    .line 259
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aFc()V

    .line 261
    iget-boolean p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAx:Z

    if-eqz p1, :cond_2

    .line 262
    iget-boolean p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    if-eqz p1, :cond_2

    .line 263
    invoke-static {}, Landroid/os/Debug;->stopMethodTracing()V

    .line 264
    iput-boolean v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAy:Z

    :cond_2
    return v2

    .line 252
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->G(Landroid/view/MotionEvent;)V

    return v2

    .line 248
    :pswitch_2
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aES()V

    return v2

    .line 244
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->D(Landroid/view/MotionEvent;)V

    return v2

    :cond_3
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public qp(I)F
    .locals 2

    .line 738
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getLeftRealPadding()I

    move-result v0

    int-to-float v0, v0

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result v1

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareWidth()F

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public qq(I)F
    .locals 2

    .line 742
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getTopRealPadding()I

    move-result v0

    int-to-float v0, v0

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result v1

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getSquareHeight()F

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method public qr(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView;->dBd:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public setAnimatingPeriodStart(J)V
    .locals 0

    .line 92
    iput-wide p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAV:J

    return-void
.end method

.method public setBottomRealPadding(I)V
    .locals 0

    .line 99
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dBa:I

    return-void
.end method

.method public final setCircleColor(I)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->circleColor:I

    return-void
.end method

.method public setDeleteIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 101
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dBb:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setDisplayMode(Lcom/uchia/patternview/rules/enums/DisplayMode;)V
    .locals 2
    .param p1    # Lcom/uchia/patternview/rules/enums/DisplayMode;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "displayMode"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 778
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    if-nez v0, :cond_0

    const-string v1, "patternRule"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0, p1}, Ldef/bob;->a(Lcom/uchia/patternview/rules/enums/DisplayMode;)V

    .line 779
    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

    if-ne p1, v0, :cond_4

    .line 780
    iget-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez p1, :cond_1

    const-string v0, "mPattern"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_3

    .line 784
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->setAnimatingPeriodStart(J)V

    .line 785
    iget-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAG:Ljava/util/ArrayList;

    if-nez p1, :cond_2

    const-string v0, "mPattern"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/uchia/patternview/Cell;

    .line 786
    invoke-virtual {p1}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->qp(I)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressX(F)V

    .line 787
    invoke-virtual {p1}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->qq(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/uchia/patternview/UltimatePatternView;->setInProgressY(F)V

    .line 788
    invoke-direct {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEZ()V

    goto :goto_0

    .line 781
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "you must have a pattern to animate if you want to set the display mode to animate"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1

    .line 790
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->invalidate()V

    return-void
.end method

.method public final setDotColor(I)V
    .locals 0

    .line 75
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dotColor:I

    return-void
.end method

.method public final setEnableHapticFeedback(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAL:Z

    return-void
.end method

.method public setGridColumns(I)V
    .locals 0

    .line 86
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->gridColumns:I

    return-void
.end method

.method public setGridRows(I)V
    .locals 0

    .line 87
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->gridRows:I

    return-void
.end method

.method public setInProgressX(F)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAT:F

    return-void
.end method

.method public setInProgressY(F)V
    .locals 0

    .line 90
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAU:F

    return-void
.end method

.method public setLeftRealPadding(I)V
    .locals 0

    .line 96
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAX:I

    return-void
.end method

.method public setNumberTextSize(F)V
    .locals 0

    .line 749
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dBc:F

    return-void
.end method

.method public final setOnPatternCellAddedListener(Lcom/uchia/patternview/UltimatePatternView$a;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/UltimatePatternView$a;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 79
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAO:Lcom/uchia/patternview/UltimatePatternView$a;

    return-void
.end method

.method public final setOnPatternClearedListener(Lcom/uchia/patternview/UltimatePatternView$b;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/UltimatePatternView$b;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 78
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAN:Lcom/uchia/patternview/UltimatePatternView$b;

    return-void
.end method

.method public final setOnPatternDetectedListener(Lcom/uchia/patternview/UltimatePatternView$c;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/UltimatePatternView$c;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 80
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAP:Lcom/uchia/patternview/UltimatePatternView$c;

    return-void
.end method

.method public final setOnPatternSelectedListener(Lcom/uchia/patternview/UltimatePatternView$d;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/UltimatePatternView$d;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 81
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAQ:Lcom/uchia/patternview/UltimatePatternView$d;

    return-void
.end method

.method public final setOnPatternStartListener(Lcom/uchia/patternview/UltimatePatternView$e;)V
    .locals 0
    .param p1    # Lcom/uchia/patternview/UltimatePatternView$e;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 77
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAM:Lcom/uchia/patternview/UltimatePatternView$e;

    return-void
.end method

.method public final setPathColor(I)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->pathColor:I

    return-void
.end method

.method public setPathWidth(F)V
    .locals 0

    .line 94
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAW:F

    return-void
.end method

.method public final setPatternType(Lcom/uchia/patternview/rules/enums/PatternType;)V
    .locals 1
    .param p1    # Lcom/uchia/patternview/rules/enums/PatternType;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAK:Lcom/uchia/patternview/rules/enums/PatternType;

    .line 66
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridRows()I

    move-result p1

    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->getGridColumns()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/uchia/patternview/UltimatePatternView;->ch(II)Ldef/bob;

    move-result-object p1

    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAI:Ldef/bob;

    .line 67
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    .line 68
    invoke-virtual {p0}, Lcom/uchia/patternview/UltimatePatternView;->requestLayout()V

    return-void
.end method

.method public setRightRealPadding(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAZ:I

    return-void
.end method

.method public setSquareHeight(F)V
    .locals 0

    .line 84
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAS:F

    return-void
.end method

.method public setSquareWidth(F)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAR:F

    return-void
.end method

.method public setTopRealPadding(I)V
    .locals 0

    .line 97
    iput p1, p0, Lcom/uchia/patternview/UltimatePatternView;->dAY:I

    return-void
.end method
