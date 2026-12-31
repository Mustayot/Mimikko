"""Opt-in physical P1 verification. All API responses remain private except typed receipts."""
import base64
import hashlib
import http.client
import json
import os
from pathlib import Path
import re
import secrets
import signal
import sys
import time

API="api-cloud.browserstack.com"
ROOT="/app-automate/espresso"
APP="org.mimikko.classicplacementprobe"
DEVICE="Google Pixel 7-13.0"
ID=re.compile(r"[a-fA-F0-9]{12,96}")
DRIVER=re.compile(r"P1_DRIVER_HARDWARE_GLES1=(adreno|mali|powervr|xclipse|immortalis|tegra) API=33")
LIMIT=1024*1024

class Blocked(Exception):
    pass

def need(condition, reason):
    if not condition:
        raise Blocked(reason)

def identifier(value):
    need(isinstance(value,str) and ID.fullmatch(value), "invalid provider handle")
    return value

class Provider:
    def __init__(self):
        name,key=os.environ.get("BROWSERSTACK_USERNAME"),os.environ.get("BROWSERSTACK_ACCESS_KEY")
        need(name and key,"missing protected environment credentials")
        self.authorization="Basic "+base64.b64encode((name+":"+key).encode()).decode()

    def request(self, method, path, *, body=None, content_type="application/json", raw=False):
        conn=http.client.HTTPSConnection(API,timeout=45)
        try:
            conn.request(method,ROOT+path,body,{"Authorization":self.authorization,"Content-Type":content_type})
            response=conn.getresponse()
            need(200<=response.status<300, f"{method} {path.split('/')[2] if '/' in path[1:] else 'request'} HTTP {response.status}")
            data=response.read(LIMIT+1)
            need(len(data)<=LIMIT,"provider response exceeded bound")
            return data.decode("utf-8",errors="replace") if raw else json.loads(data)
        finally:
            conn.close()

    def upload(self, endpoint, path, key):
        boundary=secrets.token_hex(20)
        need(path.is_file() and not path.is_symlink() and path.stat().st_size<10*1024*1024,"invalid APK input")
        body=(f"--{boundary}\r\nContent-Disposition: form-data; name=\"file\"; filename=\"{path.name}\"\r\n"
              "Content-Type: application/vnd.android.package-archive\r\n\r\n").encode()+path.read_bytes()+f"\r\n--{boundary}--\r\n".encode()
        response=self.request("POST",endpoint,body=body,content_type="multipart/form-data; boundary="+boundary)
        url=response.get(key)
        need(isinstance(url,str) and url.startswith("bs://"),"missing uploaded APK handle")
        return identifier(url[5:])

def validate_receipt(variant, logs):
    lines=logs.replace("\r\n","\n").splitlines()
    drivers=[line for line in lines if DRIVER.fullmatch(line)]
    need(len(drivers)==1,"physical GLES1 receipt missing or ambiguous")
    print(drivers[0],flush=True)
    marker=f"P1_NATIVE_SYNTHETIC_{variant}=PASS"
    need(lines.count(marker)==1,"exact P1 receipt missing or ambiguous")
    start=lines.index(marker)+1
    if variant=="bad":
        need(lines[start:start+1]==["bad-pin rejected; no presented frame"],"negative pin receipt")
        print(lines[start],flush=True)
    else:
        names=("portrait","landscape-shaped","restored-portrait","fresh-return")
        # Original probe emits first-latch after each enter. No tolerance or verdict changes.
        rows=lines[start:start+6]
        need(len(rows)==6 and rows[0]==rows[4]=="first-latch PASS","latch receipts")
        sx,sy,ox,oy=(.85,.95,.18,-.12) if variant=="B" else (1,1,0,0)
        for name,w,h,line in zip(names,(720,960,720,720),(1080,720,1080,1080),(rows[1],rows[2],rows[3],rows[5])):
            match=re.fullmatch(rf"{name} EGL={w}x{h} blue=(\d+),(\d+) orange=(\d+),(\d+) gaze=PASS",line)
            need(match is not None,"viewport/gaze receipt")
            expected=[]
            for c in (12,44):
                expected.extend(((1+(.02*c-.64)*sx+ox)*w/2,h/2-((-.028*c+.896)*sy+oy)*w/2))
            need(all(abs(int(got)-want)<=.501 for got,want in zip(match.groups(),expected)),"landmark receipt")
            print(line,flush=True)
    print(marker,flush=True)

def inspect_build(result, app, suite):
    need(result.get("framework")=="espresso"
         and result.get("app_details",{}).get("url")=="bs://"+app
         and result.get("app_details",{}).get("bundle_id")==APP
         and result.get("test_suite_details",{}).get("url")=="bs://"+suite
         and result.get("test_suite_details",{}).get("bundle_id")==APP+".test","provider APK mismatch")
    devices=result.get("devices",[])
    need(len(devices)==1 and devices[0].get("device")=="Google Pixel 7"
         and devices[0].get("os_version")=="13.0","device mismatch")
    sessions=devices[0].get("sessions",[])
    need(len(sessions)==1,"expected one device session")
    return sessions[0]

def inspect_test(session):
    data=session.get("testcases",{})
    cases=data.get("data",[])
    need(data.get("count")==1 and len(cases)==1
         and cases[0].get("class") in ("PhysicalPlacementTest",
             "org.mimikko.launcher.companion.PhysicalPlacementTest"),"instrumentation discovery mismatch")
    tests=cases[0].get("testcases",[])
    need(len(tests)==1 and tests[0].get("name")=="testPlacement","test case mismatch")
    return tests[0]

def positive(result, summary, detail, case):
    # The API documents terminal 'done'; the result UI uses 'passed'. Require
    # all three layers, and the one exact test, to be successful.
    return (all(item.get("status") in ("done","passed") for item in (result,summary,detail))
            and case.get("status")=="passed" and detail["testcases"].get("status",{}).get("passed")==1
            and all(value==0 for key,value in detail["testcases"].get("status",{}).items() if key!="passed"))

def run_variant(service,out,variant,suite):
    app=build=None
    finished=False
    try:
        app=service.upload("/v2/app",out/(variant+".apk"),"app_url")
        capabilities={"app":"bs://"+app,"testSuite":"bs://"+suite,"devices":[DEVICE],
                      "project":"Mimikko synthetic P1","customBuildName":"P1-"+variant,
                      "singleRunnerInvocation":True,"retryTestsOnFailure":False,
                      "deviceLogs":False,"networkLogs":False,"video":False,
                      "idleTimeout":120,"debug":False}
        build=identifier(service.request("POST","/v2/build",body=json.dumps(capabilities).encode()).get("build_id"))
        print(f"{variant} provider build={build}",flush=True)
        deadline=time.monotonic()+360
        while time.monotonic()<deadline:
            result=service.request("GET","/v2/builds/"+build)
            if result.get("status") in ("done","passed","failed","timeout","timedout","error","skipped"):
                finished=True
                break
            time.sleep(10)
        need(finished,"physical build deadline")
        summary=inspect_build(result,app,suite)
        session=identifier(summary.get("id"))
        detail=service.request("GET",f"/v2/builds/{build}/sessions/{session}")
        case=inspect_test(detail)
        test=identifier(case.get("id"))
        logs=service.request("GET",f"/builds/{build}/sessions/tests/{test}/instrumentationlogs",raw=True)
        if not positive(result,summary,detail,case):
            # Only typed witness stages may be printed; never forward vendor logs.
            for line in logs.splitlines():
                if DRIVER.fullmatch(line) or re.fullmatch(r"P1_NATIVE_SYNTHETIC_(A|B|bad)=FAIL stage=[a-z-]+ type=[A-Za-z]+",line) or re.fullmatch(r"P1_DRIVER_BLOCKED (unqualified hardware|no GLES1 identity)",line):
                    print(line,flush=True)
            raise Blocked("physical instrumentation did not pass")
        validate_receipt(variant,logs)
    finally:
        if build and not finished:
            try: service.request("POST",f"/v2/builds/{build}/stop")
            except Exception: print("BLOCKED provider build cleanup",flush=True)
        if app:
            service.request("DELETE","/v2/apps/"+app)

def main(out):
    service=Provider()
    suite=None
    try:
        suite=service.upload("/v2/test-suite",out/"test.apk","test_suite_url")
        for variant in ("A","B","bad"):
            run_variant(service,out,variant,suite)
    finally:
        if suite:
            service.request("DELETE","/v2/test-suites/"+suite)

def interrupt(*_):
    raise Blocked("physical verification interrupted")

if __name__=="__main__":
    signal.signal(signal.SIGTERM,interrupt)
    signal.signal(signal.SIGINT,interrupt)
    try:
        main(Path(sys.argv[1]))
    except Blocked as exc:
        print("BLOCKED:",exc,flush=True)
        sys.exit(2)
    except Exception as exc:
        print("BLOCKED physical verification transport:",type(exc).__name__,flush=True)
        sys.exit(2)
