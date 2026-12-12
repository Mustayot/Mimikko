package skin.support.app;

import android.R;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.TypedArray;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.ArrayMap;
import android.support.v4.view.ViewCompat;
import android.support.v7.view.ContextThemeWrapper;
import android.support.v7.widget.TintContextWrapper;
import android.util.AttributeSet;
import android.util.Log;
import android.view.InflateException;
import android.view.View;
import def.clo;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.Map;
import skin.support.widget.SkinCompatAutoCompleteTextView;
import skin.support.widget.SkinCompatButton;
import skin.support.widget.SkinCompatCheckBox;
import skin.support.widget.SkinCompatCheckedTextView;
import skin.support.widget.SkinCompatEditText;
import skin.support.widget.SkinCompatFrameLayout;
import skin.support.widget.SkinCompatImageButton;
import skin.support.widget.SkinCompatImageView;
import skin.support.widget.SkinCompatLinearLayout;
import skin.support.widget.SkinCompatMultiAutoCompleteTextView;
import skin.support.widget.SkinCompatProgressBar;
import skin.support.widget.SkinCompatRadioButton;
import skin.support.widget.SkinCompatRadioGroup;
import skin.support.widget.SkinCompatRatingBar;
import skin.support.widget.SkinCompatRelativeLayout;
import skin.support.widget.SkinCompatScrollView;
import skin.support.widget.SkinCompatSeekBar;
import skin.support.widget.SkinCompatSpinner;
import skin.support.widget.SkinCompatTextView;
import skin.support.widget.SkinCompatToolbar;
import skin.support.widget.SkinCompatView;

/* compiled from: SkinCompatViewInflater.java */
/* loaded from: classes2.dex */
public class d {
    private static final String LOG_TAG = "SkinCompatViewInflater";
    private final Object[] mConstructorArgs = new Object[2];
    private static final Class<?>[] sConstructorSignature = {Context.class, AttributeSet.class};
    private static final int[] sOnClickAttrs = {R.attr.onClick};
    private static final String[] sClassPrefixList = {"android.widget.", "android.view.", "android.webkit."};
    private static final Map<String, Constructor<? extends View>> sConstructorMap = new ArrayMap();

    public final View createView(View view, String str, @NonNull Context context, @NonNull AttributeSet attributeSet, boolean z, boolean z2, boolean z3, boolean z4) {
        if (z && view != null) {
            context = view.getContext();
        }
        if (z2 || z3) {
            context = themifyContext(context, attributeSet, z2, z3);
        }
        if (z4) {
            context = TintContextWrapper.wrap(context);
        }
        View b = b(context, str, attributeSet);
        if (b == null) {
            b = c(context, str, attributeSet);
        }
        if (b == null) {
            b = d(context, str, attributeSet);
        }
        if (b == null) {
            b = e(context, str, attributeSet);
        }
        if (b == null) {
            b = createViewFromTag(context, str, attributeSet);
        }
        if (b != null) {
            checkOnClickListener(b, attributeSet);
        }
        return b;
    }

    private View b(Context context, String str, AttributeSet attributeSet) {
        Iterator<e> it = clo.bbb().bbf().iterator();
        View view = null;
        while (it.hasNext() && (view = it.next().createView(context, str, attributeSet)) == null) {
        }
        return view;
    }

    private View c(Context context, String str, AttributeSet attributeSet) {
        if (str.contains(".")) {
            return null;
        }
        switch (str) {
            case "View":
                return new SkinCompatView(context, attributeSet);
            case "LinearLayout":
                return new SkinCompatLinearLayout(context, attributeSet);
            case "RelativeLayout":
                return new SkinCompatRelativeLayout(context, attributeSet);
            case "FrameLayout":
                return new SkinCompatFrameLayout(context, attributeSet);
            case "TextView":
                return new SkinCompatTextView(context, attributeSet);
            case "ImageView":
                return new SkinCompatImageView(context, attributeSet);
            case "Button":
                return new SkinCompatButton(context, attributeSet);
            case "EditText":
                return new SkinCompatEditText(context, attributeSet);
            case "Spinner":
                return new SkinCompatSpinner(context, attributeSet);
            case "ImageButton":
                return new SkinCompatImageButton(context, attributeSet);
            case "CheckBox":
                return new SkinCompatCheckBox(context, attributeSet);
            case "RadioButton":
                return new SkinCompatRadioButton(context, attributeSet);
            case "RadioGroup":
                return new SkinCompatRadioGroup(context, attributeSet);
            case "CheckedTextView":
                return new SkinCompatCheckedTextView(context, attributeSet);
            case "AutoCompleteTextView":
                return new SkinCompatAutoCompleteTextView(context, attributeSet);
            case "MultiAutoCompleteTextView":
                return new SkinCompatMultiAutoCompleteTextView(context, attributeSet);
            case "RatingBar":
                return new SkinCompatRatingBar(context, attributeSet);
            case "SeekBar":
                return new SkinCompatSeekBar(context, attributeSet);
            case "ProgressBar":
                return new SkinCompatProgressBar(context, attributeSet);
            case "ScrollView":
                return new SkinCompatScrollView(context, attributeSet);
            default:
                return null;
        }
    }

    private View d(Context context, String str, AttributeSet attributeSet) {
        if (((str.hashCode() == -254446176 && str.equals("android.support.v7.widget.Toolbar")) ? (char) 0 : (char) 65535) != 0) {
            return null;
        }
        return new SkinCompatToolbar(context, attributeSet);
    }

    private View e(Context context, String str, AttributeSet attributeSet) {
        Iterator<e> it = clo.bbb().bbe().iterator();
        View view = null;
        while (it.hasNext() && (view = it.next().createView(context, str, attributeSet)) == null) {
        }
        return view;
    }

    public View createViewFromTag(Context context, String str, AttributeSet attributeSet) {
        if (str.equals("view")) {
            str = attributeSet.getAttributeValue(null, "class");
        }
        try {
            this.mConstructorArgs[0] = context;
            this.mConstructorArgs[1] = attributeSet;
            if (-1 != str.indexOf(46)) {
                return m(context, str, null);
            }
            for (int i = 0; i < sClassPrefixList.length; i++) {
                View m = m(context, str, sClassPrefixList[i]);
                if (m != null) {
                    return m;
                }
            }
            return null;
        } catch (Exception unused) {
            return null;
        } finally {
            this.mConstructorArgs[0] = null;
            this.mConstructorArgs[1] = null;
        }
    }

    private void checkOnClickListener(View view, AttributeSet attributeSet) {
        Context context = view.getContext();
        if (context instanceof ContextWrapper) {
            if (Build.VERSION.SDK_INT < 15 || ViewCompat.hasOnClickListeners(view)) {
                TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, sOnClickAttrs);
                String string = obtainStyledAttributes.getString(0);
                if (string != null) {
                    view.setOnClickListener(new a(view, string));
                }
                obtainStyledAttributes.recycle();
            }
        }
    }

    private View m(Context context, String str, String str2) throws ClassNotFoundException, InflateException {
        String str3;
        Constructor<? extends View> constructor = sConstructorMap.get(str);
        if (constructor == null) {
            try {
                ClassLoader classLoader = context.getClassLoader();
                if (str2 != null) {
                    str3 = str2 + str;
                } else {
                    str3 = str;
                }
                constructor = classLoader.loadClass(str3).asSubclass(View.class).getConstructor(sConstructorSignature);
                sConstructorMap.put(str, constructor);
            } catch (Exception unused) {
                return null;
            }
        }
        constructor.setAccessible(true);
        return constructor.newInstance(this.mConstructorArgs);
    }

    private static Context themifyContext(Context context, AttributeSet attributeSet, boolean z, boolean z2) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, android.support.v7.appcompat.R.styleable.View, 0, 0);
        int resourceId = z ? obtainStyledAttributes.getResourceId(android.support.v7.appcompat.R.styleable.View_android_theme, 0) : 0;
        if (z2 && resourceId == 0 && (resourceId = obtainStyledAttributes.getResourceId(android.support.v7.appcompat.R.styleable.View_theme, 0)) != 0) {
            Log.i(LOG_TAG, "app:theme is now deprecated. Please move to using android:theme instead.");
        }
        obtainStyledAttributes.recycle();
        return resourceId != 0 ? ((context instanceof ContextThemeWrapper) && ((ContextThemeWrapper) context).getThemeResId() == resourceId) ? context : new ContextThemeWrapper(context, resourceId) : context;
    }

    /* compiled from: SkinCompatViewInflater.java */
    private static class a implements View.OnClickListener {
        private final View mHostView;
        private final String mMethodName;
        private Context mResolvedContext;
        private Method mResolvedMethod;

        public a(@NonNull View view, @NonNull String str) {
            this.mHostView = view;
            this.mMethodName = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(@NonNull View view) {
            if (this.mResolvedMethod == null) {
                resolveMethod(this.mHostView.getContext(), this.mMethodName);
            }
            try {
                this.mResolvedMethod.invoke(this.mResolvedContext, view);
            } catch (IllegalAccessException e) {
                throw new IllegalStateException("Could not execute non-public method for android:onClick", e);
            } catch (InvocationTargetException e2) {
                throw new IllegalStateException("Could not execute method for android:onClick", e2);
            }
        }

        @NonNull
        private void resolveMethod(@Nullable Context context, @NonNull String str) {
            String str2;
            Method method;
            while (context != null) {
                try {
                    if (!context.isRestricted() && (method = context.getClass().getMethod(this.mMethodName, View.class)) != null) {
                        this.mResolvedMethod = method;
                        this.mResolvedContext = context;
                        return;
                    }
                } catch (NoSuchMethodException unused) {
                }
                context = context instanceof ContextWrapper ? ((ContextWrapper) context).getBaseContext() : null;
            }
            int id = this.mHostView.getId();
            if (id == -1) {
                str2 = "";
            } else {
                str2 = " with id '" + this.mHostView.getContext().getResources().getResourceEntryName(id) + "'";
            }
            throw new IllegalStateException("Could not find method " + this.mMethodName + "(View) in a parent or ancestor Context for android:onClick attribute defined on view " + this.mHostView.getClass() + str2);
        }
    }
}
