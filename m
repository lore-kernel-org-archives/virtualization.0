Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765521;
	b=FksuETEdiU4qtxE//NcVteoDWXfOWDHOpKTi0chg2VR9FBgguzNKvUmL9+zu6QcWt7as
	 pWUTrAEe0Nl8R7MHO6WZCO6BxUB61dJdlhuFrIls6u3X1d5/OvGxGD+OzMiQx9yMRYhuc
	 C5yB7yi7xDQ0qxf57x4XoZW3HoSBA5o4pt60o1OP7hG0IJJk9AHjTSSOQ3EZ8oJ+k13go
	 +WW2JvuDzhD/ZlRJRxtzEQKZGmdHDQUCoioMP7QhXkdIwL4QA9AgWOqIOtNapE5ycfbRL
	 9RZqGvav/zdpEShlX1Bw5OCL+LtzJH1M/71oKVeGB7MnrHCHHyzF7o4St/rBL9yy7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
	b=nF27OtwABEpaxDTs1b7et02YA3AEK3oiAF7FVJy9FQSvIHo5g8XC1HTm3wUt3iqQGPfR
	 P5XE76/c7ysRDW6CBG3rkFT3lrFm/kqZ3GYC7jG51t/X06np7XEY8ArR1Q53cbWbW5Dvl
	 rOyb3H3BHk/4aphz2oNs7GQDE5Yu87EmaI13HmSAbP0JqxiRhmcJPmfpueqKgs+HJTrtB
	 66xZenYwV6SzgKARtvX6n/50Z0d8YatgzpHdiHJzbtKswhZx/J6KYRFZ2DTKywcrvp/FT
	 ltZoCRwmhX6Y5lrOcW31RyVSHHnEFEG6Rwu7RPzfF0sL2GhfkpUynT1/1+r0kNFdLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=HMeJR88Q;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE6B606A68B
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 21:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE6B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=HMeJR88Q
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2af4c8d00so475705c88.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 13:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765520; x=1797370320; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
        b=HMeJR88QdtfDM2iCpggyIr7fEVslfxnKvuaflpHZ3d4SIVnj7D9KUBxSzp+8spB8e+
         guyRDCfIrG8tGvLdXTLFn7VcbIqs9qzkotFUy6mFNcsirsTGRVN6s/lbuM77ktyBJGCT
         UUum1SEyW8qc0RWntUk37nY0Awy3FKvYUVTlvc0ZuePUZHRnHF/wy0Ot3Z0HP6U3+TwP
         88sT9u8SaSk8JxnvPqlYyPjCQD4Ujhnu60aEMHH/sblR/4epZWtHyQwB5IpFZC+0COI2
         TxvoQAYy1gWErPTLnNq6Hqb24X7MHZQgxIe8mkLZ32Nf4fC8FcBuOlvuLfTFrSva9UuC
         M0RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765520; x=1797370320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJmhOCykC3DTNq1fwlnWqzsQ39ed86NJke62qLNEH2I=;
        b=kIxa7V+/S92zc0MnBuYy1pQukOIsq/mUo8bzgnUErU/v/PxA8XE/DsFRvLCQYGt3rd
         k2+BNoAyohag22kqn7PjwFlLdov97nkeagdaW2qaMd0N7XxsVblnvtUjkGcYkg3Ih/ft
         oLxfWM7i2I3XEVGJ/ZU4B7PIDTeEiZ6POZOnY5WpqxMis5ALmXSLSX+otr82Cop8WYJW
         NZ2urBgoALRSIneXT0qc8YkO4DgaP8IucKk9NqEZ/tM5bVvwR3eI/icUsNF5i0WsB8Cx
         wLlo4n7VW9D4EGDvmhrnDkesKLYrZYtlYOddrAvrJc9MANCKuxJ+BzaBfnUxLtlg8tmm
         gd1Q==
X-Forwarded-Encrypted: i=1; AL+hErHI3n5bAffcKL91K6OU5mpSHe1J0/l3E3MtrPJ9kLIOjMK6+Q/EJm9gpxmHRIQG5S1gPZbMjihw7sGC8nCq8w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/GpWsQ3F3QVG7jGmhr4v7sF7E6ubqExeAZHgH/ow/4KToH170m
	gQvwxGOFJjgVoE2mb/Pa0Zq/GqTNCn90kgKIRSRf/cGBzfu4Z6QeKdnw/4TbCEda+gve
X-Gm-Gg: AZFdTZdLEh1yp8OsIghJvQQSj1UXhsJ+NETEpbAEj+et8mX0Ps/zZh4ThZiNhRG7PRL
	iZz3bax1V1Kn4Pcf6+NUJFyN34SobUsTcOsC/jJtRFAMOv18/kJTnhGN5MUPPHSWcoUwrZeeTkm
	PfTbwlIcb08CJLxEOk8QXNXeI+xevNHH/bd/A4R0J653Ob0GBc0HOla9uWzvLY7omg92UImHZCd
	SewRNVt+1f409WjRsHmIus6515usoA5MBhs/iY3w9yO2AMxV2X2Brb8mY+l9JIyIqFVsL1tOsIj
	ySsqwIKyf/V7nXGGEd2sOrCRp+jDXYYCzHJ2hFoQB5Qv9zx7xjGeoMxwukDT25oRkxbI0OPg424
	bWbi5knR/972AcK8+IhC+31OIRn9WyEuMCyq29JJYHh9fGXtfGMfoK1wb283YPUVhWocegIZ2Sw
	8y9MJxqpe/nzXcONSLlojAPKAEVhF8EdaLqy71R2v6e0gaCHkSlQ/wro7z7Bs17f25T727815FF
	6s/p5ntiwytnJcAh5OBZ8a3abcHwsUGB10vpqcuoBZw+6WEuL6N8FDtMBAllW/TgmDu1yODhklg
	r/O715lgnNF6ca0ory6Xv+BgLakcFLEyVKp1BiRBDgzBdU4WqTxqKiQiOH0wpeYbeQ31Px2nbEr
	GX7cBlL6192bKEbJT0jNHN/O4Uh8eaYldNnDEWHPla97oNsa1LoLxA1CtdrTaB5fkBglv7u9gwW
	2nz33tUmyWcN563XavmQ==
X-Received: by 2002:a05:701b:2410:b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b5fe845deemr411696c88.26.1796765519898;
        Tue, 08 Dec 2026 13:31:59 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm1483147c88.10.2026.12.08.13.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:31:59 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
Date: Wed,  9 Dec 2026 06:31:52 +0900
Message-ID: <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796693971.git.ryosuke@ikotaslabs.com>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In vsock_do_ioctl(), the SIOCINQ handler stores the s64 result of
vsock_stream_has_data() in a local ssize_t and writes it to a userspace
int with put_user(). When more than INT_MAX bytes are queued, put_user()
narrows and wraps the value. On 32-bit architectures, ssize_t is also
narrower than s64.

Keep the count in an s64, preserve negative error handling, and clamp
non-negative values to INT_MAX before calling put_user().

This issue was discovered by the Sashiko AI code review agent during
review of an earlier vsock STREAM fix. It was validated on an unpatched
x86-64 kernel in a 6 GiB QEMU/KVM guest without kernel modifications or
error injection. Queuing INT_MAX + 2 bytes from userspace on an AF_VSOCK
SOCK_STREAM loopback socket caused the SIOCINQ ioctl to return 0 while
writing -2147483647 to the userspace int.

With this fix, the SIOCINQ ioctl returns 0 and writes INT_MAX. The fix
was tested with this reproducer and a new vsock_test regression test,
which passes together with the separately posted STREAM fix. The i386
kernel object and test built, while 32-bit runtime was not tested.

Codex assisted with implementation and VM testing, and Gemini drafted
this commit message.

Fixes: f7c722659275 ("vsock: Add support for SIOCINQ ioctl")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 360e1c3d4..f53f58b6f 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1591,7 +1591,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 
 	switch (cmd) {
 	case SIOCINQ: {
-		ssize_t n_bytes;
+		s64 n_bytes;
 
 		if (!vsk->transport) {
 			ret = -EOPNOTSUPP;
@@ -1609,7 +1609,7 @@ static int vsock_do_ioctl(struct socket *sock, unsigned int cmd,
 			ret = n_bytes;
 			break;
 		}
-		ret = put_user(n_bytes, arg);
+		ret = put_user(min_t(s64, n_bytes, INT_MAX), arg);
 		break;
 	}
 	case SIOCOUTQ: {
