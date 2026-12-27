Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.76.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397246;
	b=qtLoTLPXjycwGPuAnQjysWBEg/o1hhBkeAej6b4wj5CWpCZEenEIBBmocfnbF6DjeZV/
	 UJMEKtgWfCmISuajWP9hXU+oO55xXibaIMUcZv64z3K31OiCCwrC0Ums5vyzTOSQTELRy
	 nEecmHWywVujB5fLQRQLKmzma5c191CVJb0eM42R/qcPUOQFsO+E5+RyNuByPjOBx7pV0
	 ApnzrJ+qiOKmkNjrmw/+4I15fs3IBEqSKn277aREBLPXDvnCQCuB2rREpT38NntboaJE5
	 9nObUhdfkpH1uJL6tzrZyx1hzY88UWkfnWBGRZrnIDhbLyXiXVC5W4AP9wdl+jQwTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397246;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Content-Type:Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=ENv1tlitzQRgoDc4YtR+zctl6h/G7XF1WIcGS7jBz6U=;
	b=kAs8VcZtzax98WrtwIOciPC6bHyJqUaRJcaCenMUGpcKFyqN/w0wXJV9aMJ4NYAljbDH
	 5ygJFoayxNtq7X1efWJLLoi2RUK+RKral2gdbteMeZ+iUAjLZQXqV0IiLYocirfpsgWCu
	 xfQLRKyqffOXglbOgeqQGyvqSioAm8Aj7QWJVM8b5kdhvzUtV5c4lX/csU1LtWnrYkaZN
	 9drejmYsu4nFOgR1jS8i3E5A60/6vdg75ac0uEYRvShFN/xw6xFsGq+cmmSnCyXz8j3Jl
	 dJv4ecTcclodAqtpPyaf2Oe5l7q3V0SeGZxve15/AXiSUH04Nmu4ztqfhcAGtZ4GHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=C+N3CffW;
	arc=none smtp.remote-ip=57.103.76.48
Received: from outbound.st.icloud.com (st-2001k-snip4-5.eps.apple.com [57.103.76.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44815606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44815606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=C+N3CffW
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-1 (Postfix) with ESMTPS id 950621800252;
	Sun, 27 Dec 2026 18:47:24 +0000 (UTC)
X-ICL-RepId: 01a2b8d4-34ad-71a2-924a-ae61e362087a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798397245; x=1829933245; bh=ENv1tlitzQRgoDc4YtR+zctl6h/G7XF1WIcGS7jBz6U=; h=From:Content-Type:Mime-Version:Subject:Message-Id:Date:To:x-icloud-hme; b=C+N3CffWH5Q7qjTYWOg3E8GjRT6DmSx+d4SO8Vb+vZLbi5zFNPUtsvEwvrmYyNTghmyNwziNpOWZtEsFO3xVy6XIVvBD0mLfgvW4ri7Y8bPpiUoEuMFnK3QPjHU1nQMtMYDa7QdNEhaiSA8Mp+H3HnIqJkP77wcpVM4oZl4VbUwH2VBOHpZ08I7maawBRfDY7XMJ7QCoUCIWCQaZmQkGUMdVWsumNwioo17lNZ33UatcxCe0CQzQBCftQjJFm1I4LbF+a1vf4edaWHOYpdE7nXuyHgrfUINr4xX8Em4AnK1JTN3cGFLOGcD2N/XaF3Xra8Qz4s2315OBQRJ0e6iW/Q==
Received: from smtpclient.apple (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-1 (Postfix) with ESMTPSA id F14E7180018B;
	Sun, 27 Dec 2026 18:47:22 +0000 (UTC)
From: dominik.a.frisch@icloud.com
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_F6F63162-72E6-48CE-AB70-1773052CAA87"
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: vhost/vsock: host connections stay established after a guest reset
Message-Id: <C5FBAAC5-846A-4E45-980A-4B6DFB153DC8@icloud.com>
Date: Sun, 27 Dec 2026 19:47:11 +0100
Cc: bobbyeshleman@meta.com,
 mst@redhat.com,
 jasowangio@gmail.com,
 eperezma@redhat.com,
 andrey.drobyshev@virtuozzo.com,
 kvm@vger.kernel.org,
 virtualization@lists.linux.dev,
 netdev@vger.kernel.org
To: stefanha@redhat.com,
 sgarzare@osdev.it
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: dc68omS4ViZQ1LjXKXqMbUXAKRnFR3BT
X-Proofpoint-GUID: dc68omS4ViZQ1LjXKXqMbUXAKRnFR3BT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NCBTYWx0ZWRfXz4k79RUHw5MP
 p5JR2arcQM0poIVRooUpc6t8POoCTK7B1OxjfxHYSGVlfoczC0kn6BB8uaNHi0lYPnFsm4t9lUX
 JV+fmOMO9Qwukr0w/ugQeGHTfCLOIg4=
X-Authority-Info-Out: v=2.4 cv=WdqZ+EhX c=1 sm=1 tr=0 ts=6b315d3c
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=EmTZQha9bAnfYDchpHGQ:22 a=VAQadxmspFnCwYoQy_MA:9 a=CjuIK1q_8ugA:10
 a=kDRN1zNAVXdPjLfRn5YA:9 a=5E2Q1Ldc8e8A:10 a=O8hF6Hzn-FEA:10
 a=fevkW4FQPjwxl2FDC1wA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NCBTYWx0ZWRfX/nG15zbAE/oE
 hEagKho2NqKpjYXXTFkgG9lgAYtlvjqXgICRbQ8Xn5uQAhDLTw2t9e1XFDMbEKXzhBJOq1P2P38
 5lX6C3re7zVuzdFUD00wWwQ8ZZl0d3zAf3HjEonWC7S/Nj8rYzTgLWnbV38IeHuhP6UwvYQiZ5P
 ZLi9A5koODSrflNdWLgwMZMYNeja/b7xY5ljgApiJ3RJ3eB+Tmyhc0BQ++kBBiFBwU/KNHKAxFm
 9bo5M+aoZlw90tqPAFsDPVr+htS5Et2IMRINO5pvgg9KsidNfsT9DUpFWR2wckaW5HMrYtCNAf6
 5puWXBVrJnF52XGeeCDpIresTV2aZfeieYhLJC6W5cUfjusG8Ds0v3IrRB7bDY=
X-JNJ: AAAAAAABo/aUb58uWE1yswBWyFDWs5NjGzG4N0WR76/L9/yqTcGsO/WzxUlPL7p8JPakEC
 etVrBvkbt3/ZQdTrluf6rvqFEpRgX8nttFYpn2QstWLw6kK9rfjuTCSeGwgy5BdY+tVjUJ
 OUTHW0KFjF6FcJa6FykknEpnsGgS3VMLi3Ys7FflfLTuqNkSwDC7Pv6vqTqbwVlfVDEkVt
 zbRu6ONcNrfT9kTpM27V2M2NwcQYrGKzzLi9EUurtUAFIboRcwdDo4gVWMVVwsFvN5fXA+
 g0owy4Eysu5dgaGBr1bNgjVU2XVTusuILi9WGUSlNYCWpp8VJLqAnsjKrmXIsUbfq3mQjc
 61gV4AmOuXJh1CibGj2yFhKZTi0XKpLLV5RlSALkiXt/Zhth83t+yB3cw54DWi3Q/iGJ96
 EvkuZJkyOzTtDEnP7qPbFSUZ9NFVePCMyU/8WzUQtku3z1wga/Xbm6ddzmvJGR3nRQIIcf
 QtUM4pss7BTtpEkPNY/grH5XIEsbs8aDlatBPWXTaCJvOHeu4UIFL/R/hi9ltw1MCwn3gM
 8B0Db6gU/IaSGLCULRBSyrqKLabkcjVnE0lOzo8sTwe/BlzIR/BkYfndYHpkZ7W71+IVCd
 a7ajdTiyLVGcLrRqdtZtomGl9DQnN2q3MUJDylLgdNoJQfRcZNzV0iNdsaf/Y8vzuzwDsL
 3EQDzEmvA7OK/E4k14mMgb12p1U+hsgQFyUONdO3PlqkvU8nF37TiXBOm1Wgz00sM41svn
 YoDjJdOzyb7iG5VtUSO/neE4/S6F0Zr247OLPa4MaEjQXnXr2t6XQ0YNXWw2QHFWEn+mXi
 rWbUNWX+e723ACZ+M8z81MWFH0uCkyyXzR1jut7IQ9OkQof1n/0EoasKvuu2weyY2iDtwq
 EZyeAOB2OQVaGGjR77n/ZxDD/QHMi/Rc45T6g6mghpBkcx9Hn066I3IFl9hONmle9IlywC
 kIhfPlrm7bbDKgE2evEDcL70A9wnDLc33InGPJv5EynwhGdRLj2QWqLH4+F8IWXZyvRuXx
 WerL04F4yHru9xyixz4a4SHzW4G5WjyOsllbmA1NVX/NNayFBv6J/VMj1Ea7UyPi3OU6dL
 DwXRAUPPlhjdRD3pob+5Y8jhd8EwyzKifOWpdoChR8Yih7jUw/m9KXboYFaRaTKjTaj78C
 zKGl4IC98TbJAduakulrovDhIX4uFAsCt9eKTr6OJn0anTQLOzEa0ayFTyVSA8jsUo3cT/
 QZ2p21ZKsVCKE+rrE59CM6Q3U5S1whXNF9q70IfYKpGVop1ps65b6XfMQjTabKcSk639Q2
 NQav9C4zZXDLvmwJLRgzv7


--Apple-Mail=_F6F63162-72E6-48CE-AB70-1773052CAA87
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi,

When a guest resets while the VMM keeps its vhost-vsock device open, the
host's connections to that guest stay established and silent:

- The host gets no event, and SO_ERROR stays 0. The longest wait was 300
  seconds. The new guest had been answering under the same CID since =
second 6.
- The host's first write is accepted and its data lost.
- The new guest's reset then arrives, but the host sees POLLIN | =
POLLRDHUP and
  no error: the next write fails with EPIPE, and recv returns 0. That =
looks
  like an orderly close by the peer.

This happened every time, for SOCK_STREAM and SOCK_SEQPACKET: three =
resets
each by QMP system_reset, by sysrq-b and by a guest panic. When QEMU =
exits
instead, the host gets POLLERR and ECONNRESET at once.

I saw it with the host on current master (a79543c10b20, itself running =
in a
KVM guest) and on 7.3.9 (a Fedora-based distribution kernel, on =
hardware,
where I did the 300 second run). The guest ran Debian's 6.12.122.

The attached vhost-reset.py reproduces it, together with guest-echo.py =
from
the same directory. It needs a guest disk with python3 and an SSH login =
that
ssh_config names "debian":

    vhost-reset.py system_reset 3 15 71 22901 disk.qcow2 ssh_config

In the source, vhost_vsock_reset_orphans() runs only from
vhost_vsock_dev_release(). vhost_vsock_stop(), which the VMM reaches =
through
VHOST_VSOCK_SET_RUNNING when the guest resets the device, leaves the =
sockets
alone.

I know that a stop cannot simply reset them: since 8f2c2fb94a01
("vhost/vsock: add VHOST_RESET_OWNER ioctl"), a CPR migration relies on
connections that survive one. But a guest reset looks the same to the =
kernel,
and there the peer is gone for good.

Is the VMM expected to tell the two apart, and if so, with what? Or =
should
applications use their own keepalive? I have no patch, because this =
seems to
need a decision about the interface first.

I found this with Claude Code, an AI coding tool, which also wrote the
scripts and drafted this mail.

--Apple-Mail=_F6F63162-72E6-48CE-AB70-1773052CAA87
Content-Disposition: attachment;
	filename=vhost-reset.py
Content-Type: text/x-python-script;
	x-unix-mode=0644;
	name="vhost-reset.py"
Content-Transfer-Encoding: 7bit

#!/usr/bin/env python3
"""Does a host's AF_VSOCK connection notice that the guest was reset?

vhost-reset.py HOW ROUNDS SILENCE CID SSHPORT DISK SSHCONF
HOW: system_reset (QMP), reboot-b (sysrq b), panic (sysrq c), poweroff-qemu (control: the VMM exits)
The guest needs python3, sshd and the virtio vsock driver. The disk is not changed.
"""
import errno, json, os, select, socket, subprocess, sys, tempfile, time
how, rounds, silence, cid, port, disk, conf = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5], sys.argv[6], sys.argv[7]
here = os.path.dirname(os.path.abspath(__file__))
tmp = tempfile.mkdtemp(prefix="vhost-reset-")
KINDS = (("stream", socket.SOCK_STREAM, 5000), ("seqpacket", socket.SOCK_SEQPACKET, 5001))
def say(*a): print(f"[{how}]", *a, flush=True)
def ssh(cmd, data=None, t=8):
    try: return subprocess.run(["ssh", "-F", conf, "-o", f"Port={port}", "-o", "BatchMode=yes", "-o", "ConnectTimeout=2", "-T", "debian", cmd],
                               input=data, capture_output=True, text=True, timeout=t)
    except subprocess.TimeoutExpired: return None
def boot_id(old=None, limit=90):
    end = time.time() + limit
    while time.time() < end:
        r = ssh("cat /proc/sys/kernel/random/boot_id")
        if r and r.returncode == 0 and r.stdout.strip() != old: return r.stdout.strip()
        time.sleep(0.5)
    sys.exit(f"[{how}] the guest did not come up")
def name(e): return errno.errorcode.get(e.errno, str(e))
def attempt(f):
    try: return f"returns {f()!r}"
    except OSError as e: return f"fails with {name(e)}"
def events(s, seconds):
    p = select.poll(); p.register(s, select.POLLIN | select.POLLRDHUP); t = time.time()
    r = p.poll(seconds * 1000)
    if not r: return None
    names = [n for n in ("POLLIN", "POLLERR", "POLLHUP", "POLLRDHUP") if r[0][1] & getattr(select, n)]
    return f"{'|'.join(names)} after {time.time() - t:.2f} s"
def connect(kind, p, limit=20):
    end = time.time() + limit
    while True:
        s = socket.socket(socket.AF_VSOCK, kind); s.settimeout(3)
        try: s.connect((cid, p)); return s
        except OSError:
            s.close()
            if time.time() > end: raise
            time.sleep(0.3)
q = subprocess.Popen(["qemu-system-x86_64", "-machine", "pc,accel=kvm", "-cpu", "host", "-smp", "2", "-m", "1G", "-display", "none", "-monitor", "none",
    "-netdev", f"user,id=net,hostfwd=tcp:127.0.0.1:{port}-:22", "-device", "virtio-net-pci,netdev=net",
    "-drive", f"file={disk},if=virtio", "-snapshot", "-device", f"vhost-vsock-pci,guest-cid={cid}",
    "-qmp", f"unix:{tmp}/qmp,server=on,wait=off", "-serial", f"file:{tmp}/serial"])
bad = 0
try:
    boot = boot_id()
    say("host", os.uname().release, "guest", ssh("uname -r").stdout.strip())
    qmp = socket.socket(socket.AF_UNIX); qmp.connect(tmp + "/qmp"); qmp.recv(4096)
    def command(c): qmp.sendall(json.dumps({"execute": c}).encode()); return qmp.recv(4096)
    command("qmp_capabilities")
    for n in range(1, rounds + 1):
        ssh("cat > /tmp/e.py; setsid python3 /tmp/e.py >/dev/null 2>&1 </dev/null &", open(here + "/guest-echo.py").read())
        cs = []
        for label, kind, p in KINDS:
            s = connect(kind, p); s.sendall(b"hello"); assert s.recv(16) == b"hello"; cs.append((label, s))
        start = time.time()
        if how == "system_reset": command("system_reset")
        elif how == "reboot-b": ssh("echo 1 >/proc/sys/kernel/sysrq; echo b >/proc/sysrq-trigger", t=2)
        elif how == "panic": ssh("echo 1 >/proc/sys/kernel/panic; echo 1 >/proc/sys/kernel/sysrq; echo c >/proc/sysrq-trigger", t=2)
        else: command("quit"); q.wait(20)
        if how != "poweroff-qemu":
            boot = boot_id(boot); say(f"round {n}: guest is back under CID {cid} after {time.time() - start:.1f} s")
            # The new guest's driver answers: nothing listens there yet.
            probe = socket.socket(socket.AF_VSOCK, socket.SOCK_STREAM); probe.settimeout(3)
            say(f"round {n}: a new connect", attempt(lambda: probe.connect((cid, 5999)))); probe.close()
        for label, s in cs:
            left = max(0, silence - (time.time() - start)) if how != "poweroff-qemu" else 5
            e = events(s, left); s.settimeout(3)
            say(f"round {n} {label}: {time.time() - start:.0f} s after the reset:", e or "no event", "| SO_ERROR", s.getsockopt(socket.SOL_SOCKET, socket.SO_ERROR))
            if e: say(f"round {n} {label}: recv", attempt(lambda: s.recv(16))); s.close(); continue
            bad += 1
            say(f"round {n} {label}: first send", attempt(lambda: s.send(b"lost")), "| then", events(s, 5) or "no event")
            say(f"round {n} {label}: second send", attempt(lambda: s.send(b"more")), "| recv", attempt(lambda: s.recv(16)))
            s.close()
finally:
    if q.poll() is None: q.terminate(); q.wait(20)
    for f in os.listdir(tmp): os.unlink(f"{tmp}/{f}")
    os.rmdir(tmp)
say("connections that saw no event:", bad)

--Apple-Mail=_F6F63162-72E6-48CE-AB70-1773052CAA87
Content-Disposition: attachment;
	filename=guest-echo.py
Content-Type: text/x-python-script;
	x-unix-mode=0644;
	name="guest-echo.py"
Content-Transfer-Encoding: 7bit

# Runs in the guest: echoes on a stream (port 5000) and a sequenced-packet socket (port 5001).
import socket, threading
def serve(kind, port):
    l = socket.socket(socket.AF_VSOCK, kind)
    l.bind((socket.VMADDR_CID_ANY, port)); l.listen(4)
    while True:
        c, _ = l.accept()
        threading.Thread(target=echo, args=(c,), daemon=True).start()
def echo(c):
    while (d := c.recv(4096)): c.sendall(d)
threading.Thread(target=serve, args=(socket.SOCK_SEQPACKET, 5001), daemon=True).start()
serve(socket.SOCK_STREAM, 5000)

--Apple-Mail=_F6F63162-72E6-48CE-AB70-1773052CAA87--
