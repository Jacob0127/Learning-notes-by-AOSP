// Copyright 2013 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// Package path can be changed, but should match <manifest package="..."> in AndroidManifest.xml.
package com.android.partnerbrowsercustomizations.example;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.UriMatcher;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.telephony.TelephonyManager;
import android.util.Log;
import android.content.Context;


// Class name can be changed, but should match <provider android:name="..."> in AndroidManifest.xml.
public class PartnerHomepageProviderExample extends ContentProvider {
    // "http://www.android.com/" is just an example. Please replace this to actual homepage.
    // Other strings in this class must remain as it is.
    private static final String TAG = "PartnerHomepageProviderExample";
    private static String HOMEPAGE_URI = "http://www.alldocube.com";
    private static final int URI_MATCH_HOMEPAGE = 0;
    private static final UriMatcher URI_MATCHER = new UriMatcher(UriMatcher.NO_MATCH);
    private TelephonyManager mTelephonyManager;
    private static MatrixCursor cursor;
    private String mccmnc;
    static {
        URI_MATCHER.addURI("com.android.partnerbrowsercustomizations", "homepage",
                URI_MATCH_HOMEPAGE);
    }
    
	
    @Override
    public boolean onCreate() {
    	Log.d(TAG, "onCreate");
		return true;
    }
	
	
    /*public void getMccMnc() {
    	 Log.d(TAG, "getMccMnc");
    	 int simCount = TelephonyManager.from(getContext()).getSimCount();
    	 TelephonyManager tm = TelephonyManager.from(getContext());
         Log.d(TAG, "simCount: " + simCount);

        for (int i = 0; i < simCount; i++) {
             mccmnc = tm.getSimOperatorNumericForPhone(i);
             Log.d(TAG, "mccmnc: " + mccmnc);
			 Log.d(TAG, "mccmnc.length():"+mccmnc.length());
			 if(mccmnc.length()>0){
				 break;
			 }
        }
    }*/

    @Override
    public String getType(Uri uri) {
    	   Log.d(TAG, "getType");
        // In fact, Chrome does not call this.
        // Just a recommaned ContentProvider practice in general.
        switch (URI_MATCHER.match(uri)) {
            case URI_MATCH_HOMEPAGE:
                return "vnd.android.cursor.item/partnerhomepage";
            default:
                return null;
        }
    }

    private String getHomepage(){
        Log.d(TAG, "getHomepage");
        return HOMEPAGE_URI;
    }
	
    @Override
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs,
            String sortOrder) {
        Log.d(TAG, "query");
        switch (URI_MATCHER.match(uri)) {
            case URI_MATCH_HOMEPAGE:
                Log.d(TAG, "query URI_MATCH_HOMEPAGE");
                 cursor = new MatrixCursor(new String[] { "homepage" }, 1);
                //cursor.addRow(new Object[] { HOMEPAGE_URI });
                cursor.addRow(new Object[] { getHomepage() });
                return cursor;
            default:
                return null;
        }
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
    	   Log.d(TAG, "insert");
        throw new UnsupportedOperationException();
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
    	   Log.d(TAG, "delete");
        throw new UnsupportedOperationException();
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
    	  Log.d(TAG, "update");
        throw new UnsupportedOperationException();
    }

}
