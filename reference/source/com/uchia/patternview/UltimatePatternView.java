package com.uchia.patternview;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Debug;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import com.uchia.patternview.Cell;
import com.uchia.patternview.c;
import com.uchia.patternview.rules.enums.DisplayMode;
import com.uchia.patternview.rules.enums.PatternType;
import def.bob;
import def.boc;
import def.bod;
import def.bof;
import def.bzs;
import def.cka;
import def.ckb;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import kotlin.s;
import kotlin.t;

/* compiled from: UltimatePatternView.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000Ê\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\"\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0014\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0011\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0017\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\u0018\u00002\u00020\u00012\u00020\u0002:\fË\u0001Ì\u0001Í\u0001Î\u0001Ï\u0001Ð\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005B\u0019\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bB!\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\u0011\u0010\u008f\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u0091\u0001\u001a\u00020JJ\b\u0010\u0092\u0001\u001a\u00030\u0090\u0001J\u001d\u0010\u0093\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\b\u0010\u0096\u0001\u001a\u00030\u0090\u0001J\n\u0010\u0097\u0001\u001a\u00030\u0090\u0001H\u0002J\u001d\u0010\u0098\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u001d\u0010\u0099\u0001\u001a\u0004\u0018\u00010J2\u0007\u0010\u0094\u0001\u001a\u00020\u00152\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u0012\u0010\u009a\u0001\u001a\u00020\u00152\u0007\u0010\u009b\u0001\u001a\u00020\nH\u0016J\u0012\u0010\u009c\u0001\u001a\u00020\u00152\u0007\u0010\u009d\u0001\u001a\u00020\nH\u0016J\u0012\u0010\u009e\u0001\u001a\u00020\n2\u0007\u0010\u0094\u0001\u001a\u00020\u0015H\u0002J\t\u0010\u009f\u0001\u001a\u00020\nH\u0016J\t\u0010 \u0001\u001a\u00020\nH\u0016J\b\u0010¡\u0001\u001a\u00030¢\u0001J\u0012\u0010£\u0001\u001a\u00020\n2\u0007\u0010\u0095\u0001\u001a\u00020\u0015H\u0002J\u0014\u0010¤\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\u0014\u0010§\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\u0014\u0010¨\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\u0014\u0010©\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\u0014\u0010ª\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\n\u0010«\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010¬\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010\u00ad\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010®\u0001\u001a\u00030\u0090\u00012\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0002J\u001c\u0010¯\u0001\u001a\u00030\u0090\u00012\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0002J\u001b\u0010°\u0001\u001a\u00020w2\u0007\u0010\u009d\u0001\u001a\u00020\n2\u0007\u0010±\u0001\u001a\u00020\nH\u0002J\u0013\u0010²\u0001\u001a\u00030\u0090\u00012\u0007\u0010³\u0001\u001a\u00020JH\u0002J\t\u0010´\u0001\u001a\u00020\rH\u0016J\n\u0010µ\u0001\u001a\u00030\u0090\u0001H\u0002J\n\u0010¶\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010·\u0001\u001a\u00030\u0090\u00012\b\u0010¸\u0001\u001a\u00030¢\u0001H\u0002J\u0016\u0010¹\u0001\u001a\u00030\u0090\u00012\n\u0010º\u0001\u001a\u0005\u0018\u00010¢\u0001H\u0002J\n\u0010»\u0001\u001a\u00030\u0090\u0001H\u0002J\u0014\u0010¼\u0001\u001a\u00030\u0090\u00012\b\u0010½\u0001\u001a\u00030¾\u0001H\u0014J\u001c\u0010¿\u0001\u001a\u00030\u0090\u00012\u0007\u0010À\u0001\u001a\u00020\n2\u0007\u0010Á\u0001\u001a\u00020\nH\u0014J\u0013\u0010Â\u0001\u001a\u00020\r2\b\u0010¥\u0001\u001a\u00030¦\u0001H\u0016J\n\u0010Ã\u0001\u001a\u00030¢\u0001H\u0002J$\u0010Ä\u0001\u001a\u00030\u0090\u00012\u0007\u0010\u009d\u0001\u001a\u00020\n2\u0007\u0010±\u0001\u001a\u00020\n2\b\u0010Å\u0001\u001a\u00030Æ\u0001J\b\u0010Ç\u0001\u001a\u00030\u0090\u0001J\u0012\u0010È\u0001\u001a\u00030\u0090\u00012\b\u0010É\u0001\u001a\u00030Ê\u0001R\u000e\u0010\f\u001a\u00020\rX\u0082D¢\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u00020\u000fX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\u0011\"\u0004\b\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u00020\nX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0018\"\u0004\b\u001d\u0010\u001aR\u000e\u0010\u001e\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\u001f\u001a\u0004\u0018\u00010 X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R\u000e\u0010%\u001a\u00020\u0015X\u0082D¢\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010\u0018\"\u0004\b(\u0010\u001aR\u000e\u0010)\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010*\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b+\u0010,\"\u0004\b-\u0010.R\u001a\u0010/\u001a\u00020\nX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b0\u0010\u0018\"\u0004\b1\u0010\u001aR\u001a\u00102\u001a\u00020\nX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b3\u0010\u0018\"\u0004\b4\u0010\u001aR\u000e\u00105\u001a\u00020\u0015X\u0082D¢\u0006\u0002\n\u0000R\u0014\u00106\u001a\u00020\u00048VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b7\u00108R\u001a\u00109\u001a\u00020\u0015X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b:\u0010;\"\u0004\b<\u0010=R\u001a\u0010>\u001a\u00020\u0015X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b?\u0010;\"\u0004\b@\u0010=R\u000e\u0010A\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010E\u001a\u00020\nX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bF\u0010\u0018\"\u0004\bG\u0010\u001aR\u0014\u0010H\u001a\b\u0012\u0004\u0012\u00020J0IX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020LX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010O\u001a\u00020\u0015X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bP\u0010;\"\u0004\bQ\u0010=R\u001c\u0010R\u001a\u0004\u0018\u00010SX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bT\u0010U\"\u0004\bV\u0010WR\u001c\u0010X\u001a\u0004\u0018\u00010YX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bZ\u0010[\"\u0004\b\\\u0010]R\u001c\u0010^\u001a\u0004\u0018\u00010_X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b`\u0010a\"\u0004\bb\u0010cR\u001c\u0010d\u001a\u0004\u0018\u00010eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bf\u0010g\"\u0004\bh\u0010iR\u001c\u0010j\u001a\u0004\u0018\u00010kX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bl\u0010m\"\u0004\bn\u0010oR\u001a\u0010p\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bq\u0010\u0018\"\u0004\br\u0010\u001aR\u001a\u0010s\u001a\u00020\u0015X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bt\u0010;\"\u0004\bu\u0010=R\u000e\u0010v\u001a\u00020wX\u0082.¢\u0006\u0002\n\u0000R$\u0010z\u001a\u00020y2\u0006\u0010x\u001a\u00020y@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b{\u0010|\"\u0004\b}\u0010~R\u000e\u0010\u007f\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\u0080\u0001\u001a\u00020\nX\u0096\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0081\u0001\u0010\u0018\"\u0005\b\u0082\u0001\u0010\u001aR\u001d\u0010\u0083\u0001\u001a\u00020\u0015X\u0096\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0084\u0001\u0010;\"\u0005\b\u0085\u0001\u0010=R\u001d\u0010\u0086\u0001\u001a\u00020\u0015X\u0096\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u0087\u0001\u0010;\"\u0005\b\u0088\u0001\u0010=R\u000f\u0010\u0089\u0001\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u001d\u0010\u008a\u0001\u001a\u00020\nX\u0096\u000e¢\u0006\u0010\n\u0000\u001a\u0005\b\u008b\u0001\u0010\u0018\"\u0005\b\u008c\u0001\u0010\u001aR\u0010\u0010\u008d\u0001\u001a\u00030\u008e\u0001X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006Ñ\u0001"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView;", "Landroid/view/View;", "Lcom/uchia/patternview/IPatternView;", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "defStyle", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "PROFILE_DRAWING", "", "animatingPeriodStart", "", "getAnimatingPeriodStart", "()J", "setAnimatingPeriodStart", "(J)V", "bottomPaddingRatio", "", "bottomRealPadding", "getBottomRealPadding", "()I", "setBottomRealPadding", "(I)V", "circleColor", "getCircleColor", "setCircleColor", "circleSize", "deleteIcon", "Landroid/graphics/drawable/Drawable;", "getDeleteIcon", "()Landroid/graphics/drawable/Drawable;", "setDeleteIcon", "(Landroid/graphics/drawable/Drawable;)V", "diameterFactor", "dotColor", "getDotColor", "setDotColor", "drawingProfilingStarted", "enableHapticFeedback", "getEnableHapticFeedback", "()Z", "setEnableHapticFeedback", "(Z)V", "gridColumns", "getGridColumns", "setGridColumns", "gridRows", "getGridRows", "setGridRows", "hitFactor", "hostContext", "getHostContext", "()Landroid/content/Context;", "inProgressX", "getInProgressX", "()F", "setInProgressX", "(F)V", "inProgressY", "getInProgressY", "setInProgressY", "inputEnabled", "invalidate", "Landroid/graphics/Rect;", "leftPaddingRatio", "leftRealPadding", "getLeftRealPadding", "setLeftRealPadding", "mPattern", "Ljava/util/ArrayList;", "Lcom/uchia/patternview/Cell;", "mPatternClearer", "Ljava/lang/Runnable;", "numberCircleRadius", "numberCircleStroke", "numberTextSize", "getNumberTextSize", "setNumberTextSize", "onPatternCellAddedListener", "Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;", "getOnPatternCellAddedListener", "()Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;", "setOnPatternCellAddedListener", "(Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;)V", "onPatternClearedListener", "Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;", "getOnPatternClearedListener", "()Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;", "setOnPatternClearedListener", "(Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;)V", "onPatternDetectedListener", "Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;", "getOnPatternDetectedListener", "()Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;", "setOnPatternDetectedListener", "(Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;)V", "onPatternSelectedListener", "Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;", "getOnPatternSelectedListener", "()Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;", "setOnPatternSelectedListener", "(Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;)V", "onPatternStartListener", "Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;", "getOnPatternStartListener", "()Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;", "setOnPatternStartListener", "(Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;)V", "pathColor", "getPathColor", "setPathColor", "pathWidth", "getPathWidth", "setPathWidth", "patternRule", "Lcom/uchia/patternview/rules/AbsPatternRule;", "value", "Lcom/uchia/patternview/rules/enums/PatternType;", "patternType", "getPatternType", "()Lcom/uchia/patternview/rules/enums/PatternType;", "setPatternType", "(Lcom/uchia/patternview/rules/enums/PatternType;)V", "rightPaddingRatio", "rightRealPadding", "getRightRealPadding", "setRightRealPadding", "squareHeight", "getSquareHeight", "setSquareHeight", "squareWidth", "getSquareWidth", "setSquareWidth", "topPaddingRatio", "topRealPadding", "getTopRealPadding", "setTopRealPadding", "touchEventMode", "Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;", "addCellToPattern", "", "newCell", "cancelClearDelay", "checkForNewHit", "x", "y", "clearPattern", "clearPatternDrawLookup", "detectAndAddHit", "detectAndAddHitByClickMode", "getCenterXForColumn", "column", "getCenterYForRow", "row", "getColumnHit", "getHostViewHeight", "getHostViewWidth", "getPatternString", "", "getRowHit", "handleActionDown", "event", "Landroid/view/MotionEvent;", "handleActionDownByTouchMode", "handleActionMove", "handleActionMoveByClickMode", "handleActionMoveByTouchMode", "handleActionUp", "handleActionUpByClickMode", "handleActionUpByTouchMode", "handleTouchDownByClickMode", "init", "initPattern", "col", "invalidateCellArea", "hitCell", "isHostInEditMode", "notifyCellAdded", "notifyPatternCleared", "notifyPatternDetected", "result", "notifyPatternSelected", "content", "notifyPatternStarted", "onDraw", "canvas", "Landroid/graphics/Canvas;", "onMeasure", "widthMeasureSpec", "heightMeasureSpec", "onTouchEvent", "patternToString", "registerClickEventByCell", "clickProxy", "Lcom/uchia/patternview/Cell$ClickListener;", "resetPattern", "setDisplayMode", "displayMode", "Lcom/uchia/patternview/rules/enums/DisplayMode;", "OnPatternCellAddedListener", "OnPatternClearedListener", "OnPatternDetectedListener", "OnPatternSelectedListener", "OnPatternStartListener", "TouchEventHandleMode", "patternview_release"}, k = 1)
/* loaded from: classes2.dex */
public final class UltimatePatternView extends View implements com.uchia.patternview.b {
    private int circleColor;
    private int circleSize;
    private float dAA;
    private float dAB;
    private float dAC;
    private float dAD;
    private float dAE;
    private final Rect dAF;
    private ArrayList<Cell> dAG;
    private TouchEventHandleMode dAH;
    private bob dAI;
    private final Runnable dAJ;

    @cka
    private PatternType dAK;
    private boolean dAL;

    @ckb
    private e dAM;

    @ckb
    private b dAN;

    @ckb
    private a dAO;

    @ckb
    private c dAP;

    @ckb
    private d dAQ;
    private float dAR;
    private float dAS;
    private float dAT;
    private float dAU;
    private long dAV;
    private float dAW;
    private int dAX;
    private int dAY;
    private int dAZ;
    private final float dAu;
    private final float dAv;
    private boolean dAw;
    private final boolean dAx;
    private boolean dAy;
    private float dAz;
    private int dBa;

    @ckb
    private Drawable dBb;
    private float dBc;
    private HashMap dBd;
    private int dotColor;
    private int gridColumns;
    private int gridRows;
    private int pathColor;

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0004\b\u0086\u0001\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004¨\u0006\u0005"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$TouchEventHandleMode;", "", "(Ljava/lang/String;I)V", "ClickMode", "GestureMode", "patternview_release"}, k = 1)
    public enum TouchEventHandleMode {
        ClickMode,
        GestureMode
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$OnPatternCellAddedListener;", "", "onPatternCellAdded", "", "patternview_release"}, k = 1)
    public interface a {
        void aFe();
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$OnPatternClearedListener;", "", "onPatternCleared", "", "patternview_release"}, k = 1)
    public interface b {
        void aFf();
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0006"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$OnPatternDetectedListener;", "", "onPatternDetected", "", "result", "", "patternview_release"}, k = 1)
    public interface c {
        void gu(@cka String str);
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\bf\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005H&¨\u0006\u0006"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$OnPatternSelectedListener;", "", "onPatternSelected", "", "content", "", "patternview_release"}, k = 1)
    public interface d {
        void gw(@ckb String str);
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, aMD = {"Lcom/uchia/patternview/UltimatePatternView$OnPatternStartListener;", "", "onPatternStart", "", "patternview_release"}, k = 1)
    public interface e {
        void aFg();
    }

    public void aFd() {
        if (this.dBd != null) {
            this.dBd.clear();
        }
    }

    public View qr(int i) {
        if (this.dBd == null) {
            this.dBd = new HashMap();
        }
        View view = (View) this.dBd.get(Integer.valueOf(i));
        if (view != null) {
            return view;
        }
        View findViewById = findViewById(i);
        this.dBd.put(Integer.valueOf(i), findViewById);
        return findViewById;
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class g implements Runnable {
        g() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            UltimatePatternView.this.aEX();
        }
    }

    @Override // com.uchia.patternview.b
    @cka
    public Context getHostContext() {
        Context context = getContext();
        bzs.f(context, com.umeng.analytics.pro.b.M);
        return context;
    }

    @cka
    public final PatternType getPatternType() {
        return this.dAK;
    }

    public final void setPatternType(@cka PatternType patternType) {
        bzs.j(patternType, "value");
        this.dAK = patternType;
        this.dAI = ch(getGridRows(), getGridColumns());
        aEW();
        requestLayout();
    }

    public final boolean getEnableHapticFeedback() {
        return this.dAL;
    }

    public final void setEnableHapticFeedback(boolean z) {
        this.dAL = z;
    }

    public final int getPathColor() {
        return this.pathColor;
    }

    public final void setPathColor(int i) {
        this.pathColor = i;
    }

    public final int getCircleColor() {
        return this.circleColor;
    }

    public final void setCircleColor(int i) {
        this.circleColor = i;
    }

    public final int getDotColor() {
        return this.dotColor;
    }

    public final void setDotColor(int i) {
        this.dotColor = i;
    }

    @ckb
    public final e getOnPatternStartListener() {
        return this.dAM;
    }

    public final void setOnPatternStartListener(@ckb e eVar) {
        this.dAM = eVar;
    }

    @ckb
    public final b getOnPatternClearedListener() {
        return this.dAN;
    }

    public final void setOnPatternClearedListener(@ckb b bVar) {
        this.dAN = bVar;
    }

    @ckb
    public final a getOnPatternCellAddedListener() {
        return this.dAO;
    }

    public final void setOnPatternCellAddedListener(@ckb a aVar) {
        this.dAO = aVar;
    }

    @ckb
    public final c getOnPatternDetectedListener() {
        return this.dAP;
    }

    public final void setOnPatternDetectedListener(@ckb c cVar) {
        this.dAP = cVar;
    }

    @ckb
    public final d getOnPatternSelectedListener() {
        return this.dAQ;
    }

    public final void setOnPatternSelectedListener(@ckb d dVar) {
        this.dAQ = dVar;
    }

    @Override // com.uchia.patternview.b
    public float getSquareWidth() {
        return this.dAR;
    }

    @Override // com.uchia.patternview.b
    public void setSquareWidth(float f2) {
        this.dAR = f2;
    }

    @Override // com.uchia.patternview.b
    public float getSquareHeight() {
        return this.dAS;
    }

    @Override // com.uchia.patternview.b
    public void setSquareHeight(float f2) {
        this.dAS = f2;
    }

    @Override // com.uchia.patternview.b
    public int getGridColumns() {
        return this.gridColumns;
    }

    @Override // com.uchia.patternview.b
    public void setGridColumns(int i) {
        this.gridColumns = i;
    }

    @Override // com.uchia.patternview.b
    public int getGridRows() {
        return this.gridRows;
    }

    @Override // com.uchia.patternview.b
    public void setGridRows(int i) {
        this.gridRows = i;
    }

    @Override // com.uchia.patternview.b
    public float getInProgressX() {
        return this.dAT;
    }

    @Override // com.uchia.patternview.b
    public void setInProgressX(float f2) {
        this.dAT = f2;
    }

    @Override // com.uchia.patternview.b
    public float getInProgressY() {
        return this.dAU;
    }

    @Override // com.uchia.patternview.b
    public void setInProgressY(float f2) {
        this.dAU = f2;
    }

    @Override // com.uchia.patternview.b
    public long getAnimatingPeriodStart() {
        return this.dAV;
    }

    @Override // com.uchia.patternview.b
    public void setAnimatingPeriodStart(long j) {
        this.dAV = j;
    }

    @Override // com.uchia.patternview.b
    public float getPathWidth() {
        return this.dAW;
    }

    @Override // com.uchia.patternview.b
    public void setPathWidth(float f2) {
        this.dAW = f2;
    }

    @Override // com.uchia.patternview.b
    public int getLeftRealPadding() {
        return this.dAX;
    }

    @Override // com.uchia.patternview.b
    public void setLeftRealPadding(int i) {
        this.dAX = i;
    }

    @Override // com.uchia.patternview.b
    public int getTopRealPadding() {
        return this.dAY;
    }

    @Override // com.uchia.patternview.b
    public void setTopRealPadding(int i) {
        this.dAY = i;
    }

    @Override // com.uchia.patternview.b
    public int getRightRealPadding() {
        return this.dAZ;
    }

    @Override // com.uchia.patternview.b
    public void setRightRealPadding(int i) {
        this.dAZ = i;
    }

    @Override // com.uchia.patternview.b
    public int getBottomRealPadding() {
        return this.dBa;
    }

    @Override // com.uchia.patternview.b
    public void setBottomRealPadding(int i) {
        this.dBa = i;
    }

    @Override // com.uchia.patternview.b
    @ckb
    public Drawable getDeleteIcon() {
        return this.dBb;
    }

    @Override // com.uchia.patternview.b
    public void setDeleteIcon(@ckb Drawable drawable) {
        this.dBb = drawable;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UltimatePatternView(@cka Context context) {
        this(context, null);
        bzs.j(context, com.umeng.analytics.pro.b.M);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UltimatePatternView(@cka Context context, @ckb AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        bzs.j(context, com.umeng.analytics.pro.b.M);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UltimatePatternView(@cka Context context, @ckb AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        bzs.j(context, com.umeng.analytics.pro.b.M);
        this.dAu = 0.6f;
        this.dAv = 0.1f;
        this.dAw = true;
        this.dAF = new Rect();
        this.dAH = TouchEventHandleMode.GestureMode;
        this.dAJ = new g();
        this.dAK = PatternType.Gesture;
        this.dAL = true;
        this.dAT = -1.0f;
        this.dAU = -1.0f;
        init(context, attributeSet);
    }

    private final void init(Context context, AttributeSet attributeSet) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.l.UltimatePatternView);
        try {
            setGridColumns(obtainStyledAttributes.getInt(c.l.UltimatePatternView_upv_gridColumns, 3));
            setGridRows(obtainStyledAttributes.getInt(c.l.UltimatePatternView_upv_gridRows, 3));
            setNumberTextSize(obtainStyledAttributes.getDimension(c.l.UltimatePatternView_upv_number_textSize, 24.0f));
            this.circleSize = obtainStyledAttributes.getDimensionPixelSize(c.l.UltimatePatternView_upv_circleSize, 20);
            this.circleColor = obtainStyledAttributes.getColor(c.l.UltimatePatternView_upv_circleColor, -16777216);
            this.dotColor = obtainStyledAttributes.getColor(c.l.UltimatePatternView_upv_dotColor, -16777216);
            this.pathColor = obtainStyledAttributes.getColor(c.l.UltimatePatternView_upv_pathColor, -16777216);
            setPathWidth(obtainStyledAttributes.getDimensionPixelOffset(c.l.UltimatePatternView_upv_pathWidth, 5) + 0.0f);
            this.dAz = obtainStyledAttributes.getFloat(c.l.UltimatePatternView_upv_left_padding_ratio, 0.0f);
            this.dAB = obtainStyledAttributes.getFloat(c.l.UltimatePatternView_upv_top_padding_ratio, 0.0f);
            this.dAA = obtainStyledAttributes.getFloat(c.l.UltimatePatternView_upv_right_padding_ratio, 0.0f);
            this.dAC = obtainStyledAttributes.getFloat(c.l.UltimatePatternView_upv_bottom_padding_ratio, 0.0f);
            this.dAz = Math.max(Math.min(this.dAz, 1.0f), -1.0f);
            this.dAB = Math.max(Math.min(this.dAB, 1.0f), -1.0f);
            this.dAA = Math.max(Math.min(this.dAA, 1.0f), -1.0f);
            this.dAC = Math.max(Math.min(this.dAC, 1.0f), -1.0f);
            this.dAD = obtainStyledAttributes.getDimension(c.l.UltimatePatternView_upv_number_click_circle_radius, 100.0f);
            this.dAE = obtainStyledAttributes.getDimension(c.l.UltimatePatternView_upv_number_click_circle_stroke, 0.0f);
            this.dAI = ch(getGridRows(), getGridColumns());
            obtainStyledAttributes.recycle();
            bob bobVar = this.dAI;
            if (bobVar == null) {
                bzs.nd("patternRule");
            }
            this.dAG = new ArrayList<>(bobVar.getSize());
        } catch (Throwable th) {
            obtainStyledAttributes.recycle();
            throw th;
        }
    }

    private final bob ch(int i, int i2) {
        boc bocVar;
        switch (this.dAK) {
            case Gesture:
                this.dAH = TouchEventHandleMode.GestureMode;
                bocVar = new boc(i, i2, this);
                break;
            case Number:
                this.dAH = TouchEventHandleMode.ClickMode;
                bocVar = new bof(i, i2, this);
                break;
            default:
                throw new t();
        }
        bocVar.bx(this.dAE);
        bocVar.bw(this.dAD);
        bocVar.setCircleColor(this.circleColor);
        bocVar.setDotColor(this.dotColor);
        bocVar.setPathColor(this.pathColor);
        return bocVar;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        if (View.MeasureSpec.getMode(i) == Integer.MIN_VALUE) {
            size = this.circleSize * getGridColumns();
        }
        if (View.MeasureSpec.getMode(i2) == Integer.MIN_VALUE) {
            size2 = getGridRows() * this.circleSize;
        }
        float f2 = size;
        setLeftRealPadding(getPaddingLeft() + ((int) (this.dAz * f2)));
        setRightRealPadding(getPaddingRight() + ((int) (this.dAA * f2)));
        float f3 = size2;
        setTopRealPadding(getPaddingTop() + ((int) (this.dAB * f3)));
        setBottomRealPadding(getPaddingBottom() + ((int) (this.dAC * f3)));
        setSquareWidth(((size - getLeftRealPadding()) - getRightRealPadding()) / getGridColumns());
        setSquareHeight(((size2 - getTopRealPadding()) - getBottomRealPadding()) / getGridRows());
        setMeasuredDimension(size, size2);
    }

    @Override // android.view.View
    protected void onDraw(@cka Canvas canvas) {
        bzs.j(canvas, "canvas");
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bod aFt = bobVar.aFt();
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        aFt.a(canvas, arrayList);
    }

    @Override // android.view.View
    public boolean onTouchEvent(@cka MotionEvent motionEvent) {
        bzs.j(motionEvent, "event");
        if (!this.dAw || !isEnabled()) {
            return false;
        }
        switch (motionEvent.getAction()) {
            case 0:
                D(motionEvent);
                return true;
            case 1:
                aES();
                return true;
            case 2:
                G(motionEvent);
                return true;
            case 3:
                bob bobVar = this.dAI;
                if (bobVar == null) {
                    bzs.nd("patternRule");
                }
                bobVar.fW(false);
                aEW();
                aFc();
                if (this.dAx && this.dAy) {
                    Debug.stopMethodTracing();
                    this.dAy = false;
                }
                return true;
            default:
                return false;
        }
    }

    private final int bu(float f2) {
        float squareWidth = getSquareWidth();
        float f3 = this.dAu * squareWidth;
        float leftRealPadding = getLeftRealPadding() + ((squareWidth - f3) / 2.0f);
        int gridColumns = getGridColumns();
        for (int i = 0; i < gridColumns; i++) {
            float f4 = (i * squareWidth) + leftRealPadding;
            if (f2 >= f4 && f2 <= f4 + f3) {
                return i;
            }
        }
        return -1;
    }

    private final int bv(float f2) {
        float squareHeight = getSquareHeight();
        float f3 = this.dAu * squareHeight;
        float rightRealPadding = getRightRealPadding() + ((squareHeight - f3) / 2.0f);
        int gridRows = getGridRows();
        for (int i = 0; i < gridRows; i++) {
            float f4 = (i * squareHeight) + rightRealPadding;
            if (f2 >= f4 && f2 <= f4 + f3) {
                return i;
            }
        }
        return -1;
    }

    private final Cell M(float f2, float f3) {
        int bu;
        int bv = bv(f3);
        if (bv < 0 || (bu = bu(f2)) < 0) {
            return null;
        }
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        if (bobVar.bt(bv, bu)) {
            return null;
        }
        bob bobVar2 = this.dAI;
        if (bobVar2 == null) {
            bzs.nd("patternRule");
        }
        if (bobVar2.qt(bv)) {
            return null;
        }
        bob bobVar3 = this.dAI;
        if (bobVar3 == null) {
            bzs.nd("patternRule");
        }
        if (bobVar3.qs(bu)) {
            return null;
        }
        bob bobVar4 = this.dAI;
        if (bobVar4 == null) {
            bzs.nd("patternRule");
        }
        if (bobVar4.ck(bv, bu)) {
            return null;
        }
        bob bobVar5 = this.dAI;
        if (bobVar5 == null) {
            bzs.nd("patternRule");
        }
        return bobVar5.cj(bv, bu);
    }

    private final Cell N(float f2, float f3) {
        Cell M = M(f2, f3);
        if (M == null) {
            return null;
        }
        b(M);
        if (this.dAL) {
            performHapticFeedback(1, 3);
        }
        return M;
    }

    private final Cell O(float f2, float f3) {
        Cell M = M(f2, f3);
        if (M == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList<Cell> arrayList2 = this.dAG;
        if (arrayList2 == null) {
            bzs.nd("mPattern");
        }
        if (!arrayList2.isEmpty()) {
            ArrayList<Cell> arrayList3 = this.dAG;
            if (arrayList3 == null) {
                bzs.nd("mPattern");
            }
            ArrayList<Cell> arrayList4 = this.dAG;
            if (arrayList4 == null) {
                bzs.nd("mPattern");
            }
            Cell cell = arrayList3.get(arrayList4.size() - 1);
            int row = M.getRow() - cell.getRow();
            int aEP = M.aEP() - cell.aEP();
            int i = row > 0 ? 1 : -1;
            int i2 = aEP > 0 ? 1 : -1;
            if (row == 0) {
                int abs = Math.abs(aEP);
                for (int i3 = 1; i3 < abs; i3++) {
                    arrayList.add(new Cell(cell.getRow(), (i3 * i2) + cell.aEP(), 0, 0, false, false, 60, null));
                }
            } else if (aEP == 0) {
                int abs2 = Math.abs(row);
                for (int i4 = 1; i4 < abs2; i4++) {
                    arrayList.add(new Cell(cell.getRow() + (i4 * i), cell.aEP(), 0, 0, false, false, 60, null));
                }
            } else if (Math.abs(aEP) == Math.abs(row)) {
                int abs3 = Math.abs(row);
                for (int i5 = 1; i5 < abs3; i5++) {
                    arrayList.add(new Cell((i5 * i) + cell.getRow(), (i5 * i2) + cell.aEP(), 0, 0, false, false, 60, null));
                }
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Cell cell2 = (Cell) it.next();
            if (cell2 != null) {
                bob bobVar = this.dAI;
                if (bobVar == null) {
                    bzs.nd("patternRule");
                }
                if (!bobVar.c(cell2)) {
                    b(cell2);
                }
            }
        }
        b(M);
        if (this.dAL) {
            performHapticFeedback(1, 3);
        }
        return M;
    }

    private final void D(MotionEvent motionEvent) {
        if (this.dAH == TouchEventHandleMode.ClickMode) {
            F(motionEvent);
        } else {
            E(motionEvent);
        }
    }

    private final void E(MotionEvent motionEvent) {
        aEW();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        Cell O = O(x, y);
        if (O != null) {
            bob bobVar = this.dAI;
            if (bobVar == null) {
                bzs.nd("patternRule");
            }
            bobVar.fW(true);
            bob bobVar2 = this.dAI;
            if (bobVar2 == null) {
                bzs.nd("patternRule");
            }
            bobVar2.a(DisplayMode.Correct);
            aFb();
        } else {
            bob bobVar3 = this.dAI;
            if (bobVar3 == null) {
                bzs.nd("patternRule");
            }
            bobVar3.fW(false);
            aFc();
        }
        if (O != null) {
            float qp = qp(O.aEP());
            float qq = qq(O.getRow());
            float squareWidth = getSquareWidth() / 2.0f;
            float squareHeight = getSquareHeight() / 2.0f;
            invalidate((int) (qp - squareWidth), (int) (qq - squareHeight), (int) (qp + squareWidth), (int) (qq + squareHeight));
        }
        setInProgressX(x);
        setInProgressY(y);
        if (!this.dAx || this.dAy) {
            return;
        }
        Debug.startMethodTracing("LockPatternDrawing");
        this.dAy = true;
    }

    private final void F(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        aEW();
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.aFs();
        Cell N = N(x, y);
        if (N != null) {
            N.setSelected(true);
            a(N);
            aFb();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void a(Cell cell) {
        float qp = qp(cell.aEP());
        float qq = qq(cell.getRow());
        float squareWidth = getSquareWidth() / 2.0f;
        float squareHeight = getSquareHeight() / 2.0f;
        invalidate((int) (qp - squareWidth), (int) (qq - squareHeight), (int) (qp + squareWidth), (int) (qq + squareHeight));
    }

    private final void G(MotionEvent motionEvent) {
        if (this.dAH == TouchEventHandleMode.ClickMode) {
            H(motionEvent);
        } else {
            I(motionEvent);
        }
    }

    private final void H(MotionEvent motionEvent) {
        float x;
        float y;
        int historySize = motionEvent.getHistorySize();
        if (historySize < 0) {
            return;
        }
        int i = 0;
        while (true) {
            if (i < historySize) {
                x = motionEvent.getHistoricalX(i);
            } else {
                x = motionEvent.getX();
            }
            if (i < historySize) {
                y = motionEvent.getHistoricalY(i);
            } else {
                y = motionEvent.getY();
            }
            ArrayList<Cell> arrayList = this.dAG;
            if (arrayList == null) {
                bzs.nd("mPattern");
            }
            if (arrayList.size() > 0) {
                ArrayList<Cell> arrayList2 = this.dAG;
                if (arrayList2 == null) {
                    bzs.nd("mPattern");
                }
                Cell cell = arrayList2.get(0);
                bob bobVar = this.dAI;
                if (bobVar == null) {
                    bzs.nd("patternRule");
                }
                bzs.f(cell, "hitCell");
                cell.setSelected(bobVar.a(cell, x, y));
                a(cell);
            } else {
                Cell O = O(x, y);
                ArrayList<Cell> arrayList3 = this.dAG;
                if (arrayList3 == null) {
                    bzs.nd("mPattern");
                }
                int size = arrayList3.size();
                if (O != null && size == 0) {
                    O.setSelected(true);
                    performClick();
                    aFb();
                    a(O);
                }
            }
            if (i == historySize) {
                return;
            } else {
                i++;
            }
        }
    }

    private final void I(MotionEvent motionEvent) {
        float x;
        float y;
        int i;
        int i2;
        int i3;
        float f2;
        float f3;
        float f4;
        float f5;
        MotionEvent motionEvent2 = motionEvent;
        int historySize = motionEvent.getHistorySize();
        int i4 = historySize + 1;
        int i5 = 0;
        while (i5 < i4) {
            if (i5 < historySize) {
                x = motionEvent2.getHistoricalX(i5);
            } else {
                x = motionEvent.getX();
            }
            if (i5 < historySize) {
                y = motionEvent2.getHistoricalY(i5);
            } else {
                y = motionEvent.getY();
            }
            ArrayList<Cell> arrayList = this.dAG;
            if (arrayList == null) {
                bzs.nd("mPattern");
            }
            int size = arrayList.size();
            Cell O = O(x, y);
            ArrayList<Cell> arrayList2 = this.dAG;
            if (arrayList2 == null) {
                bzs.nd("mPattern");
            }
            int size2 = arrayList2.size();
            if (O != null && size2 == 1) {
                bob bobVar = this.dAI;
                if (bobVar == null) {
                    bzs.nd("patternRule");
                }
                bobVar.fW(true);
                aFb();
            }
            if (Math.abs(x - getInProgressX()) + Math.abs(y - getInProgressY()) > getSquareWidth() * 0.01f) {
                float inProgressX = getInProgressX();
                float inProgressY = getInProgressY();
                setInProgressX(x);
                setInProgressY(y);
                bob bobVar2 = this.dAI;
                if (bobVar2 == null) {
                    bzs.nd("patternRule");
                }
                if (bobVar2.aFp() && size2 > 0) {
                    ArrayList<Cell> arrayList3 = this.dAG;
                    if (arrayList3 == null) {
                        bzs.nd("mPattern");
                    }
                    float squareWidth = getSquareWidth() * this.dAv * 0.5f;
                    int i6 = size2 - 1;
                    Cell cell = arrayList3.get(i6);
                    float qp = qp(cell.aEP());
                    float qq = qq(cell.getRow());
                    i = historySize;
                    Rect rect = this.dAF;
                    if (qp < x) {
                        f2 = x;
                        x = qp;
                    } else {
                        f2 = qp;
                    }
                    if (qq < y) {
                        f3 = y;
                        y = qq;
                    } else {
                        f3 = qq;
                    }
                    i2 = i4;
                    i3 = i5;
                    rect.set((int) (x - squareWidth), (int) (y - squareWidth), (int) (f2 + squareWidth), (int) (f3 + squareWidth));
                    if (qp >= inProgressX) {
                        inProgressX = qp;
                        qp = inProgressX;
                    }
                    if (qq >= inProgressY) {
                        qq = inProgressY;
                        inProgressY = qq;
                    }
                    rect.union((int) (qp - squareWidth), (int) (qq - squareWidth), (int) (inProgressX + squareWidth), (int) (inProgressY + squareWidth));
                    if (O != null) {
                        float qp2 = qp(O.aEP());
                        float qq2 = qq(O.getRow());
                        if (size2 >= 2) {
                            Cell cell2 = arrayList3.get(i6 - (size2 - size));
                            f4 = qp(cell2.aEP());
                            f5 = qq(cell2.getRow());
                            if (qp2 >= f4) {
                                f4 = qp2;
                                qp2 = f4;
                            }
                            if (qq2 >= f5) {
                                f5 = qq2;
                                qq2 = f5;
                            }
                        } else {
                            f4 = qp2;
                            f5 = qq2;
                        }
                        float squareWidth2 = getSquareWidth() / 2.0f;
                        float squareHeight = getSquareHeight() / 2.0f;
                        rect.set((int) (qp2 - squareWidth2), (int) (qq2 - squareHeight), (int) (f4 + squareWidth2), (int) (f5 + squareHeight));
                    }
                    invalidate(rect);
                } else {
                    i = historySize;
                    i2 = i4;
                    i3 = i5;
                    invalidate();
                }
            } else {
                i = historySize;
                i2 = i4;
                i3 = i5;
            }
            i5 = i3 + 1;
            historySize = i;
            i4 = i2;
            motionEvent2 = motionEvent;
        }
        invalidate();
    }

    private final void aES() {
        if (this.dAH == TouchEventHandleMode.ClickMode) {
            aEU();
        } else {
            aET();
        }
    }

    private final void aET() {
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        if (!arrayList.isEmpty()) {
            bob bobVar = this.dAI;
            if (bobVar == null) {
                bzs.nd("patternRule");
            }
            bobVar.fW(false);
            me(getPatternString());
            invalidate();
        }
        if (this.dAx && this.dAy) {
            Debug.stopMethodTracing();
            this.dAy = false;
        }
    }

    private final void aEU() {
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        if (arrayList.isEmpty()) {
            return;
        }
        ArrayList<Cell> arrayList2 = this.dAG;
        if (arrayList2 == null) {
            bzs.nd("mPattern");
        }
        Cell cell = arrayList2.get(0);
        if (cell.aEO() != null && this.dAH == TouchEventHandleMode.ClickMode) {
            Cell.b aEO = cell.aEO();
            if (aEO != null) {
                bzs.f(cell, "hitCell");
                aEO.click(cell);
            }
        } else {
            bob bobVar = this.dAI;
            if (bobVar == null) {
                bzs.nd("patternRule");
            }
            bzs.f(cell, "hitCell");
            mf(bobVar.d(cell));
        }
        cell.setSelected(false);
        postDelayed(new f(cell), 80L);
    }

    /* compiled from: UltimatePatternView.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class f implements Runnable {
        final /* synthetic */ Cell dBh;

        f(Cell cell) {
            this.dBh = cell;
        }

        @Override // java.lang.Runnable
        public final void run() {
            UltimatePatternView ultimatePatternView = UltimatePatternView.this;
            Cell cell = this.dBh;
            bzs.f(cell, "hitCell");
            ultimatePatternView.a(cell);
        }
    }

    private final String aEV() {
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        if (arrayList == null) {
            return "";
        }
        ArrayList<Cell> arrayList2 = this.dAG;
        if (arrayList2 == null) {
            bzs.nd("mPattern");
        }
        int size = arrayList2.size();
        StringBuilder sb = new StringBuilder(size);
        for (int i = 0; i < size; i++) {
            ArrayList<Cell> arrayList3 = this.dAG;
            if (arrayList3 == null) {
                bzs.nd("mPattern");
            }
            sb.append(arrayList3.get(i).getId());
            if (i != size - 1) {
                sb.append(com.alipay.sdk.sys.a.b);
            }
        }
        String sb2 = sb.toString();
        bzs.f(sb2, "res.toString()");
        return sb2;
    }

    @Override // com.uchia.patternview.b
    public float qp(int i) {
        return getLeftRealPadding() + (i * getSquareWidth()) + (getSquareWidth() / 2.0f);
    }

    @Override // com.uchia.patternview.b
    public float qq(int i) {
        return getTopRealPadding() + (i * getSquareHeight()) + (getSquareHeight() / 2.0f);
    }

    @Override // com.uchia.patternview.b
    public int getHostViewWidth() {
        return getMeasuredWidth();
    }

    @Override // com.uchia.patternview.b
    public int getHostViewHeight() {
        return getMeasuredHeight();
    }

    @Override // com.uchia.patternview.b
    public float getNumberTextSize() {
        return this.dBc;
    }

    @Override // com.uchia.patternview.b
    public void setNumberTextSize(float f2) {
        this.dBc = f2;
    }

    @Override // com.uchia.patternview.b
    public boolean aER() {
        return isInEditMode();
    }

    public final void b(@cka Cell cell) {
        bzs.j(cell, "newCell");
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.a(cell, true);
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        arrayList.add(cell);
        aFa();
    }

    public final void aEW() {
        ArrayList<Cell> arrayList = this.dAG;
        if (arrayList == null) {
            bzs.nd("mPattern");
        }
        arrayList.clear();
        aEZ();
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.a(DisplayMode.Correct);
        invalidate();
    }

    public final void aEX() {
        aEY();
        aEW();
        aFc();
    }

    public final void aEY() {
        removeCallbacks(this.dAJ);
    }

    public final void setDisplayMode(@cka DisplayMode displayMode) {
        bzs.j(displayMode, "displayMode");
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.a(displayMode);
        if (displayMode == DisplayMode.Animate) {
            ArrayList<Cell> arrayList = this.dAG;
            if (arrayList == null) {
                bzs.nd("mPattern");
            }
            if (arrayList.size() == 0) {
                throw new IllegalStateException("you must have a pattern to animate if you want to set the display mode to animate");
            }
            setAnimatingPeriodStart(SystemClock.elapsedRealtime());
            ArrayList<Cell> arrayList2 = this.dAG;
            if (arrayList2 == null) {
                bzs.nd("mPattern");
            }
            Cell cell = arrayList2.get(0);
            setInProgressX(qp(cell.aEP()));
            setInProgressY(qq(cell.getRow()));
            aEZ();
        }
        invalidate();
    }

    public final void a(int i, int i2, @cka Cell.b bVar) {
        bzs.j(bVar, "clickProxy");
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.cj(i, i2).a(bVar);
    }

    @cka
    public final String getPatternString() {
        return aEV();
    }

    private final void aEZ() {
        bob bobVar = this.dAI;
        if (bobVar == null) {
            bzs.nd("patternRule");
        }
        bobVar.akc();
    }

    private final void aFa() {
        a aVar = this.dAO;
        if (aVar != null) {
            aVar.aFe();
        }
    }

    private final void aFb() {
        e eVar = this.dAM;
        if (eVar != null) {
            eVar.aFg();
        }
    }

    private final void me(String str) {
        c cVar = this.dAP;
        if (cVar != null) {
            cVar.gu(str);
        }
    }

    private final void aFc() {
        b bVar = this.dAN;
        if (bVar != null) {
            bVar.aFf();
        }
    }

    private final void mf(String str) {
        d dVar = this.dAQ;
        if (dVar != null) {
            dVar.gw(str);
        }
    }
}
