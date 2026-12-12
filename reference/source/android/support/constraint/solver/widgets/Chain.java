package android.support.constraint.solver.widgets;

import android.support.constraint.solver.ArrayRow;
import android.support.constraint.solver.LinearSystem;
import android.support.constraint.solver.SolverVariable;
import android.support.constraint.solver.widgets.ConstraintWidget;
import java.util.ArrayList;

/* loaded from: classes.dex */
class Chain {
    private static final boolean DEBUG = false;

    Chain() {
    }

    static void applyChainConstraints(ConstraintWidgetContainer constraintWidgetContainer, LinearSystem linearSystem, int i) {
        int i2;
        int i3;
        ChainHead[] chainHeadArr;
        if (i == 0) {
            int i4 = constraintWidgetContainer.mHorizontalChainsSize;
            chainHeadArr = constraintWidgetContainer.mHorizontalChainsArray;
            i3 = i4;
            i2 = 0;
        } else {
            i2 = 2;
            i3 = constraintWidgetContainer.mVerticalChainsSize;
            chainHeadArr = constraintWidgetContainer.mVerticalChainsArray;
        }
        for (int i5 = 0; i5 < i3; i5++) {
            ChainHead chainHead = chainHeadArr[i5];
            chainHead.define();
            if (constraintWidgetContainer.optimizeFor(4)) {
                if (!Optimizer.applyChainOptimized(constraintWidgetContainer, linearSystem, i, i2, chainHead)) {
                    applyChainConstraints(constraintWidgetContainer, linearSystem, i, i2, chainHead);
                }
            } else {
                applyChainConstraints(constraintWidgetContainer, linearSystem, i, i2, chainHead);
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0035, code lost:
    
        if (r2.mHorizontalChainStyle == 2) goto L18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0037, code lost:
    
        r5 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:303:0x0039, code lost:
    
        r5 = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:313:0x0053, code lost:
    
        if (r2.mVerticalChainStyle == 2) goto L18;
     */
    /* JADX WARN: Removed duplicated region for block: B:122:0x050a A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x051c  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0527  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x0530  */
    /* JADX WARN: Removed duplicated region for block: B:139:0x0542  */
    /* JADX WARN: Removed duplicated region for block: B:141:0x054c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:148:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:149:0x052c  */
    /* JADX WARN: Removed duplicated region for block: B:150:0x0521  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x03b4  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x03b7  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x03dc  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x04b9  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x04f2  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0164  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x019e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void applyChainConstraints(ConstraintWidgetContainer constraintWidgetContainer, LinearSystem linearSystem, int i, int i2, ChainHead chainHead) {
        boolean z;
        boolean z2;
        boolean z3;
        ArrayList<ConstraintWidget> arrayList;
        ConstraintWidget constraintWidget;
        ConstraintAnchor constraintAnchor;
        ConstraintAnchor constraintAnchor2;
        ConstraintAnchor constraintAnchor3;
        LinearSystem linearSystem2;
        LinearSystem linearSystem3;
        ConstraintWidget constraintWidget2;
        ConstraintWidget constraintWidget3;
        ConstraintWidget constraintWidget4;
        ConstraintAnchor constraintAnchor4;
        SolverVariable solverVariable;
        SolverVariable solverVariable2;
        ConstraintWidget constraintWidget5;
        ConstraintWidget constraintWidget6;
        ConstraintAnchor constraintAnchor5;
        SolverVariable solverVariable3;
        SolverVariable solverVariable4;
        ConstraintAnchor constraintAnchor6;
        int i3;
        ConstraintWidget constraintWidget7;
        ConstraintWidget constraintWidget8;
        ConstraintWidget constraintWidget9;
        int i4;
        SolverVariable solverVariable5;
        float f;
        int size;
        int i5;
        ArrayList<ConstraintWidget> arrayList2;
        ConstraintWidget constraintWidget10;
        boolean z4;
        int i6;
        boolean z5;
        ConstraintWidget constraintWidget11;
        int i7;
        ConstraintWidget constraintWidget12 = chainHead.mFirst;
        ConstraintWidget constraintWidget13 = chainHead.mLast;
        ConstraintWidget constraintWidget14 = chainHead.mFirstVisibleWidget;
        ConstraintWidget constraintWidget15 = chainHead.mLastVisibleWidget;
        ConstraintWidget constraintWidget16 = chainHead.mHead;
        float f2 = chainHead.mTotalWeight;
        ConstraintWidget constraintWidget17 = chainHead.mFirstMatchConstraintWidget;
        ConstraintWidget constraintWidget18 = chainHead.mLastMatchConstraintWidget;
        boolean z6 = constraintWidgetContainer.mListDimensionBehaviors[i] == ConstraintWidget.DimensionBehaviour.WRAP_CONTENT;
        if (i == 0) {
            z = constraintWidget16.mHorizontalChainStyle == 0;
            z2 = constraintWidget16.mHorizontalChainStyle == 1;
        } else {
            z = constraintWidget16.mVerticalChainStyle == 0;
            z2 = constraintWidget16.mVerticalChainStyle == 1;
        }
        boolean z7 = z3;
        boolean z8 = z2;
        boolean z9 = z;
        ConstraintWidget constraintWidget19 = constraintWidget12;
        boolean z10 = false;
        while (true) {
            ConstraintWidget constraintWidget20 = null;
            if (z10) {
                break;
            }
            ConstraintAnchor constraintAnchor7 = constraintWidget19.mListAnchors[i2];
            int i8 = (z6 || z7) ? 1 : 4;
            int margin = constraintAnchor7.getMargin();
            float f3 = f2;
            if (constraintAnchor7.mTarget != null && constraintWidget19 != constraintWidget12) {
                margin += constraintAnchor7.mTarget.getMargin();
            }
            int i9 = margin;
            if (z7 && constraintWidget19 != constraintWidget12 && constraintWidget19 != constraintWidget14) {
                constraintWidget10 = constraintWidget16;
                z4 = z10;
                i6 = 6;
            } else if (z9 && z6) {
                constraintWidget10 = constraintWidget16;
                z4 = z10;
                i6 = 4;
            } else {
                constraintWidget10 = constraintWidget16;
                z4 = z10;
                i6 = i8;
            }
            if (constraintAnchor7.mTarget != null) {
                if (constraintWidget19 == constraintWidget14) {
                    constraintWidget11 = constraintWidget12;
                    z5 = z7;
                    linearSystem.addGreaterThan(constraintAnchor7.mSolverVariable, constraintAnchor7.mTarget.mSolverVariable, i9, 5);
                } else {
                    z5 = z7;
                    constraintWidget11 = constraintWidget12;
                    linearSystem.addGreaterThan(constraintAnchor7.mSolverVariable, constraintAnchor7.mTarget.mSolverVariable, i9, 6);
                }
                linearSystem.addEquality(constraintAnchor7.mSolverVariable, constraintAnchor7.mTarget.mSolverVariable, i9, i6);
            } else {
                z5 = z7;
                constraintWidget11 = constraintWidget12;
            }
            if (z6) {
                if (constraintWidget19.getVisibility() == 8 || constraintWidget19.mListDimensionBehaviors[i] != ConstraintWidget.DimensionBehaviour.MATCH_CONSTRAINT) {
                    i7 = 0;
                } else {
                    i7 = 0;
                    linearSystem.addGreaterThan(constraintWidget19.mListAnchors[i2 + 1].mSolverVariable, constraintWidget19.mListAnchors[i2].mSolverVariable, 0, 5);
                }
                linearSystem.addGreaterThan(constraintWidget19.mListAnchors[i2].mSolverVariable, constraintWidgetContainer.mListAnchors[i2].mSolverVariable, i7, 6);
            }
            ConstraintAnchor constraintAnchor8 = constraintWidget19.mListAnchors[i2 + 1].mTarget;
            if (constraintAnchor8 != null) {
                ConstraintWidget constraintWidget21 = constraintAnchor8.mOwner;
                if (constraintWidget21.mListAnchors[i2].mTarget != null && constraintWidget21.mListAnchors[i2].mTarget.mOwner == constraintWidget19) {
                    constraintWidget20 = constraintWidget21;
                }
            }
            if (constraintWidget20 != null) {
                constraintWidget19 = constraintWidget20;
                z10 = z4;
            } else {
                z10 = true;
            }
            f2 = f3;
            constraintWidget16 = constraintWidget10;
            constraintWidget12 = constraintWidget11;
            z7 = z5;
        }
        ConstraintWidget constraintWidget22 = constraintWidget16;
        float f4 = f2;
        boolean z11 = z7;
        ConstraintWidget constraintWidget23 = constraintWidget12;
        if (constraintWidget15 != null) {
            int i10 = i2 + 1;
            if (constraintWidget13.mListAnchors[i10].mTarget != null) {
                ConstraintAnchor constraintAnchor9 = constraintWidget15.mListAnchors[i10];
                linearSystem.addLowerThan(constraintAnchor9.mSolverVariable, constraintWidget13.mListAnchors[i10].mTarget.mSolverVariable, -constraintAnchor9.getMargin(), 5);
                if (z6) {
                    int i11 = i2 + 1;
                    linearSystem.addGreaterThan(constraintWidgetContainer.mListAnchors[i11].mSolverVariable, constraintWidget13.mListAnchors[i11].mSolverVariable, constraintWidget13.mListAnchors[i11].getMargin(), 6);
                }
                arrayList = chainHead.mWeightedMatchConstraintsWidgets;
                if (arrayList != null && (size = arrayList.size()) > 1) {
                    if (chainHead.mHasUndefinedWeights && !chainHead.mHasComplexMatchWeights) {
                        f4 = chainHead.mWidgetsMatchCount;
                    }
                    float f5 = 0.0f;
                    ConstraintWidget constraintWidget24 = null;
                    i5 = 0;
                    float f6 = 0.0f;
                    while (i5 < size) {
                        ConstraintWidget constraintWidget25 = arrayList.get(i5);
                        float f7 = constraintWidget25.mWeight[i];
                        if (f7 < f5) {
                            if (chainHead.mHasComplexMatchWeights) {
                                linearSystem.addEquality(constraintWidget25.mListAnchors[i2 + 1].mSolverVariable, constraintWidget25.mListAnchors[i2].mSolverVariable, 0, 4);
                                arrayList2 = arrayList;
                                i5++;
                                arrayList = arrayList2;
                                f5 = 0.0f;
                            } else {
                                f7 = 1.0f;
                            }
                        }
                        if (f7 == f5) {
                            linearSystem.addEquality(constraintWidget25.mListAnchors[i2 + 1].mSolverVariable, constraintWidget25.mListAnchors[i2].mSolverVariable, 0, 6);
                            arrayList2 = arrayList;
                            i5++;
                            arrayList = arrayList2;
                            f5 = 0.0f;
                        } else {
                            if (constraintWidget24 != null) {
                                SolverVariable solverVariable6 = constraintWidget24.mListAnchors[i2].mSolverVariable;
                                int i12 = i2 + 1;
                                SolverVariable solverVariable7 = constraintWidget24.mListAnchors[i12].mSolverVariable;
                                SolverVariable solverVariable8 = constraintWidget25.mListAnchors[i2].mSolverVariable;
                                SolverVariable solverVariable9 = constraintWidget25.mListAnchors[i12].mSolverVariable;
                                arrayList2 = arrayList;
                                ArrayRow createRow = linearSystem.createRow();
                                createRow.createRowEqualMatchDimensions(f6, f4, f7, solverVariable6, solverVariable7, solverVariable8, solverVariable9);
                                linearSystem.addConstraint(createRow);
                            } else {
                                arrayList2 = arrayList;
                            }
                            constraintWidget24 = constraintWidget25;
                            f6 = f7;
                            i5++;
                            arrayList = arrayList2;
                            f5 = 0.0f;
                        }
                    }
                }
                if (constraintWidget14 == null && (constraintWidget14 == constraintWidget15 || z11)) {
                    ConstraintAnchor constraintAnchor10 = constraintWidget23.mListAnchors[i2];
                    int i13 = i2 + 1;
                    ConstraintAnchor constraintAnchor11 = constraintWidget13.mListAnchors[i13];
                    SolverVariable solverVariable10 = constraintWidget23.mListAnchors[i2].mTarget != null ? constraintWidget23.mListAnchors[i2].mTarget.mSolverVariable : null;
                    SolverVariable solverVariable11 = constraintWidget13.mListAnchors[i13].mTarget != null ? constraintWidget13.mListAnchors[i13].mTarget.mSolverVariable : null;
                    if (constraintWidget14 == constraintWidget15) {
                        constraintAnchor10 = constraintWidget14.mListAnchors[i2];
                        constraintAnchor11 = constraintWidget14.mListAnchors[i13];
                    }
                    if (solverVariable10 != null && solverVariable11 != null) {
                        if (i == 0) {
                            f = constraintWidget22.mHorizontalBiasPercent;
                        } else {
                            f = constraintWidget22.mVerticalBiasPercent;
                        }
                        linearSystem.addCentering(constraintAnchor10.mSolverVariable, solverVariable10, constraintAnchor10.getMargin(), f, solverVariable11, constraintAnchor11.mSolverVariable, constraintAnchor11.getMargin(), 5);
                    }
                } else if (z9 || constraintWidget14 == null) {
                    int i14 = 8;
                    if (z8 && constraintWidget14 != null) {
                        boolean z12 = chainHead.mWidgetsMatchCount <= 0 && chainHead.mWidgetsCount == chainHead.mWidgetsMatchCount;
                        ConstraintWidget constraintWidget26 = constraintWidget14;
                        constraintWidget = constraintWidget26;
                        while (constraintWidget != null) {
                            ConstraintWidget constraintWidget27 = constraintWidget.mNextChainWidget[i];
                            while (constraintWidget27 != null && constraintWidget27.getVisibility() == i14) {
                                constraintWidget27 = constraintWidget27.mNextChainWidget[i];
                            }
                            if (constraintWidget == constraintWidget14 || constraintWidget == constraintWidget15 || constraintWidget27 == null) {
                                constraintWidget2 = constraintWidget26;
                                constraintWidget3 = constraintWidget;
                                constraintWidget = constraintWidget27;
                            } else {
                                ConstraintWidget constraintWidget28 = constraintWidget27 == constraintWidget15 ? null : constraintWidget27;
                                ConstraintAnchor constraintAnchor12 = constraintWidget.mListAnchors[i2];
                                SolverVariable solverVariable12 = constraintAnchor12.mSolverVariable;
                                if (constraintAnchor12.mTarget != null) {
                                    SolverVariable solverVariable13 = constraintAnchor12.mTarget.mSolverVariable;
                                }
                                int i15 = i2 + 1;
                                SolverVariable solverVariable14 = constraintWidget26.mListAnchors[i15].mSolverVariable;
                                int margin2 = constraintAnchor12.getMargin();
                                int margin3 = constraintWidget.mListAnchors[i15].getMargin();
                                if (constraintWidget28 != null) {
                                    constraintAnchor4 = constraintWidget28.mListAnchors[i2];
                                    SolverVariable solverVariable15 = constraintAnchor4.mSolverVariable;
                                    constraintWidget4 = constraintWidget28;
                                    solverVariable2 = constraintAnchor4.mTarget != null ? constraintAnchor4.mTarget.mSolverVariable : null;
                                    solverVariable = solverVariable15;
                                } else {
                                    constraintWidget4 = constraintWidget28;
                                    constraintAnchor4 = constraintWidget.mListAnchors[i15].mTarget;
                                    solverVariable = constraintAnchor4 != null ? constraintAnchor4.mSolverVariable : null;
                                    solverVariable2 = constraintWidget.mListAnchors[i15].mSolverVariable;
                                }
                                if (constraintAnchor4 != null) {
                                    margin3 += constraintAnchor4.getMargin();
                                }
                                int i16 = margin3;
                                if (constraintWidget26 != null) {
                                    margin2 += constraintWidget26.mListAnchors[i15].getMargin();
                                }
                                int i17 = margin2;
                                int i18 = z12 ? 6 : 4;
                                if (solverVariable12 == null || solverVariable14 == null || solverVariable == null || solverVariable2 == null) {
                                    constraintWidget2 = constraintWidget26;
                                    constraintWidget3 = constraintWidget;
                                    constraintWidget5 = constraintWidget4;
                                } else {
                                    constraintWidget5 = constraintWidget4;
                                    constraintWidget3 = constraintWidget;
                                    constraintWidget2 = constraintWidget26;
                                    linearSystem.addCentering(solverVariable12, solverVariable14, i17, 0.5f, solverVariable, solverVariable2, i16, i18);
                                }
                                constraintWidget = constraintWidget5;
                            }
                            constraintWidget26 = constraintWidget3.getVisibility() != 8 ? constraintWidget3 : constraintWidget2;
                            i14 = 8;
                        }
                        ConstraintAnchor constraintAnchor13 = constraintWidget14.mListAnchors[i2];
                        constraintAnchor = constraintWidget23.mListAnchors[i2].mTarget;
                        int i19 = i2 + 1;
                        constraintAnchor2 = constraintWidget15.mListAnchors[i19];
                        constraintAnchor3 = constraintWidget13.mListAnchors[i19].mTarget;
                        if (constraintAnchor == null) {
                            if (constraintWidget14 != constraintWidget15) {
                                linearSystem3 = linearSystem;
                                linearSystem3.addEquality(constraintAnchor13.mSolverVariable, constraintAnchor.mSolverVariable, constraintAnchor13.getMargin(), 5);
                            } else {
                                linearSystem3 = linearSystem;
                                if (constraintAnchor3 != null) {
                                    linearSystem2 = linearSystem3;
                                    linearSystem.addCentering(constraintAnchor13.mSolverVariable, constraintAnchor.mSolverVariable, constraintAnchor13.getMargin(), 0.5f, constraintAnchor2.mSolverVariable, constraintAnchor3.mSolverVariable, constraintAnchor2.getMargin(), 5);
                                }
                            }
                            linearSystem2 = linearSystem3;
                        } else {
                            linearSystem2 = linearSystem;
                        }
                        if (constraintAnchor3 != null && constraintWidget14 != constraintWidget15) {
                            linearSystem2.addEquality(constraintAnchor2.mSolverVariable, constraintAnchor3.mSolverVariable, -constraintAnchor2.getMargin(), 5);
                        }
                    }
                } else {
                    boolean z13 = chainHead.mWidgetsMatchCount > 0 && chainHead.mWidgetsCount == chainHead.mWidgetsMatchCount;
                    ConstraintWidget constraintWidget29 = constraintWidget14;
                    for (ConstraintWidget constraintWidget30 = constraintWidget29; constraintWidget30 != null; constraintWidget30 = constraintWidget9) {
                        ConstraintWidget constraintWidget31 = constraintWidget30.mNextChainWidget[i];
                        while (constraintWidget31 != null && constraintWidget31.getVisibility() == 8) {
                            constraintWidget31 = constraintWidget31.mNextChainWidget[i];
                        }
                        if (constraintWidget31 != null || constraintWidget30 == constraintWidget15) {
                            ConstraintAnchor constraintAnchor14 = constraintWidget30.mListAnchors[i2];
                            SolverVariable solverVariable16 = constraintAnchor14.mSolverVariable;
                            SolverVariable solverVariable17 = constraintAnchor14.mTarget != null ? constraintAnchor14.mTarget.mSolverVariable : null;
                            if (constraintWidget29 != constraintWidget30) {
                                solverVariable17 = constraintWidget29.mListAnchors[i2 + 1].mSolverVariable;
                            } else if (constraintWidget30 == constraintWidget14 && constraintWidget29 == constraintWidget30) {
                                solverVariable17 = constraintWidget23.mListAnchors[i2].mTarget != null ? constraintWidget23.mListAnchors[i2].mTarget.mSolverVariable : null;
                            }
                            int margin4 = constraintAnchor14.getMargin();
                            int i20 = i2 + 1;
                            int margin5 = constraintWidget30.mListAnchors[i20].getMargin();
                            if (constraintWidget31 != null) {
                                ConstraintAnchor constraintAnchor15 = constraintWidget31.mListAnchors[i2];
                                constraintWidget6 = constraintWidget31;
                                solverVariable3 = constraintAnchor15.mSolverVariable;
                                constraintAnchor6 = constraintAnchor15;
                                solverVariable4 = constraintWidget30.mListAnchors[i20].mSolverVariable;
                            } else {
                                constraintWidget6 = constraintWidget31;
                                ConstraintAnchor constraintAnchor16 = constraintWidget13.mListAnchors[i20].mTarget;
                                if (constraintAnchor16 != null) {
                                    solverVariable3 = constraintAnchor16.mSolverVariable;
                                    constraintAnchor5 = constraintAnchor16;
                                } else {
                                    constraintAnchor5 = constraintAnchor16;
                                    solverVariable3 = null;
                                }
                                solverVariable4 = constraintWidget30.mListAnchors[i20].mSolverVariable;
                                constraintAnchor6 = constraintAnchor5;
                            }
                            SolverVariable solverVariable18 = solverVariable3;
                            SolverVariable solverVariable19 = solverVariable4;
                            if (constraintAnchor6 != null) {
                                margin5 += constraintAnchor6.getMargin();
                            }
                            if (constraintWidget29 != null) {
                                i3 = margin5;
                                margin4 += constraintWidget29.mListAnchors[i20].getMargin();
                            } else {
                                i3 = margin5;
                            }
                            if (solverVariable16 == null || solverVariable17 == null || solverVariable18 == null || solverVariable19 == null) {
                                constraintWidget7 = constraintWidget29;
                                constraintWidget8 = constraintWidget30;
                                constraintWidget9 = constraintWidget6;
                            } else {
                                if (constraintWidget30 == constraintWidget14) {
                                    margin4 = constraintWidget14.mListAnchors[i2].getMargin();
                                }
                                int i21 = margin4;
                                if (constraintWidget30 == constraintWidget15) {
                                    i3 = constraintWidget15.mListAnchors[i20].getMargin();
                                }
                                constraintWidget9 = constraintWidget6;
                                constraintWidget7 = constraintWidget29;
                                constraintWidget8 = constraintWidget30;
                                i4 = 8;
                                linearSystem.addCentering(solverVariable16, solverVariable17, i21, 0.5f, solverVariable18, solverVariable19, i3, z13 ? 6 : 4);
                                constraintWidget29 = constraintWidget8.getVisibility() == i4 ? constraintWidget8 : constraintWidget7;
                            }
                        } else {
                            constraintWidget9 = constraintWidget31;
                            constraintWidget7 = constraintWidget29;
                            constraintWidget8 = constraintWidget30;
                        }
                        i4 = 8;
                        if (constraintWidget8.getVisibility() == i4) {
                        }
                    }
                }
                if ((!z9 || z8) && constraintWidget14 != null) {
                    ConstraintAnchor constraintAnchor17 = constraintWidget14.mListAnchors[i2];
                    int i22 = i2 + 1;
                    ConstraintAnchor constraintAnchor18 = constraintWidget15.mListAnchors[i22];
                    solverVariable5 = constraintAnchor17.mTarget != null ? constraintAnchor17.mTarget.mSolverVariable : null;
                    SolverVariable solverVariable20 = constraintAnchor18.mTarget != null ? constraintAnchor18.mTarget.mSolverVariable : null;
                    if (constraintWidget13 != constraintWidget15) {
                        ConstraintAnchor constraintAnchor19 = constraintWidget13.mListAnchors[i22];
                        solverVariable20 = constraintAnchor19.mTarget != null ? constraintAnchor19.mTarget.mSolverVariable : null;
                    }
                    SolverVariable solverVariable21 = solverVariable20;
                    if (constraintWidget14 == constraintWidget15) {
                        constraintAnchor17 = constraintWidget14.mListAnchors[i2];
                        constraintAnchor18 = constraintWidget14.mListAnchors[i22];
                    }
                    if (solverVariable5 == null || solverVariable21 == null) {
                        return;
                    }
                    int margin6 = constraintAnchor17.getMargin();
                    if (constraintWidget15 != null) {
                        constraintWidget13 = constraintWidget15;
                    }
                    linearSystem.addCentering(constraintAnchor17.mSolverVariable, solverVariable5, margin6, 0.5f, solverVariable21, constraintAnchor18.mSolverVariable, constraintWidget13.mListAnchors[i22].getMargin(), 5);
                    return;
                }
                return;
            }
        }
        if (z6) {
        }
        arrayList = chainHead.mWeightedMatchConstraintsWidgets;
        if (arrayList != null) {
            if (chainHead.mHasUndefinedWeights) {
                f4 = chainHead.mWidgetsMatchCount;
            }
            float f52 = 0.0f;
            ConstraintWidget constraintWidget242 = null;
            i5 = 0;
            float f62 = 0.0f;
            while (i5 < size) {
            }
        }
        if (constraintWidget14 == null) {
        }
        if (z9) {
        }
        int i142 = 8;
        if (z8) {
            if (chainHead.mWidgetsMatchCount <= 0) {
            }
            ConstraintWidget constraintWidget262 = constraintWidget14;
            constraintWidget = constraintWidget262;
            while (constraintWidget != null) {
            }
            ConstraintAnchor constraintAnchor132 = constraintWidget14.mListAnchors[i2];
            constraintAnchor = constraintWidget23.mListAnchors[i2].mTarget;
            int i192 = i2 + 1;
            constraintAnchor2 = constraintWidget15.mListAnchors[i192];
            constraintAnchor3 = constraintWidget13.mListAnchors[i192].mTarget;
            if (constraintAnchor == null) {
            }
            if (constraintAnchor3 != null) {
                linearSystem2.addEquality(constraintAnchor2.mSolverVariable, constraintAnchor3.mSolverVariable, -constraintAnchor2.getMargin(), 5);
            }
            if (z9) {
            }
            ConstraintAnchor constraintAnchor172 = constraintWidget14.mListAnchors[i2];
            int i222 = i2 + 1;
            ConstraintAnchor constraintAnchor182 = constraintWidget15.mListAnchors[i222];
            if (constraintAnchor172.mTarget != null) {
            }
            if (constraintAnchor182.mTarget != null) {
            }
            if (constraintWidget13 != constraintWidget15) {
            }
            SolverVariable solverVariable212 = solverVariable20;
            if (constraintWidget14 == constraintWidget15) {
            }
            if (solverVariable5 == null) {
                return;
            } else {
                return;
            }
        }
        if (z9) {
        }
        ConstraintAnchor constraintAnchor1722 = constraintWidget14.mListAnchors[i2];
        int i2222 = i2 + 1;
        ConstraintAnchor constraintAnchor1822 = constraintWidget15.mListAnchors[i2222];
        if (constraintAnchor1722.mTarget != null) {
        }
        if (constraintAnchor1822.mTarget != null) {
        }
        if (constraintWidget13 != constraintWidget15) {
        }
        SolverVariable solverVariable2122 = solverVariable20;
        if (constraintWidget14 == constraintWidget15) {
        }
        if (solverVariable5 == null) {
        }
    }
}
