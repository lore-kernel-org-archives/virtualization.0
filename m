Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143645;
	b=UBUwMIXOogbEfOX2BYYWRwteT38tSmt5MEZPn/DHdjJMyURdnxvI3xBFg/bk2Xk/Izv+
	 Od4RpiWo996WvVcRwgFfVjHZaXAZXApaU/GHvsw1aiwQbD5hDw/V+Ywozapjvj5bcT3D0
	 wY0qmK5oe4yJ68CLj4WqYebfxGZju7akk0De5M00OeS4ZIfUpKDLo0mmtaaK5ry2jPv1d
	 tjKdBG4Fl1M6zkX4RNorQgJSHQuvgYYR8tBBKb+W674AzLOaewpJf7j4jMkBsGar85KXg
	 1t0YaJtXC74X08nkvooG9vlEkLEqbr5dYP1rk8e5+DXc21ZuDglKCnsGtlyPpfPOFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
	b=MBJvBZcXVv4XEwBX/n6HWnr3f9FtVXszJG0wu1Qnsr8+NeHdlCoTK9XUi5ed2CKSwpGL
	 qUeFWxzs5l5t4Hiq8kuii6wfGjbvVKwytVESHyQAx3sDmQKoD0Mv3Ilvi8ImFDnxQeHGL
	 cZSW4DK7Xxmo/EnY4OyOTgZe9R8sXMGmifasnZ9Z2OGv6IYwWPK7U/EGmYXvFUvlsfaOq
	 EnLv3n1mjul6ogU6mXoHGILWIh9yhW41XeeimnDsSo7fx1L2kAdXeH2T9vD8nx9817f42
	 +0M+2VA6uBdyKrL9halFX8H/phLr+Gm0e2YfHuTpecYAFSeOnZ5gcMJlw8b2CJIgqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbK1X04U;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE18606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbK1X04U
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad2c6491fso1073624eaf.0
        for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 22:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143644; x=1797748444; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=QbK1X04UwNZRdORsPL8phmAvrxjE/oAixUuYXJDjRZfMQ0uKGMOHp+rkFvwLYxXsjA
         QCSK6UtoCcSRrRkgQhivVYQIPf4RNqEdWcZ3/rpleC7uhjkyoDrnNlcEfiRpSYoIwJ2v
         IgmGsycMkLW7x0fd2IuOGBXXst/7r5BBzVqlWeVkBU/YL3LKHFvBYTE0vlGOxV1SUheg
         /l6Rood54t4+jw9Eu4OvKVz8hOv6cobAywwK30VDL9ffmeiwEjWl4tAlJPBPqwAdzLf1
         6AbLMXrEs0YiyIwlRkQ6pZEd0BQbzrSH+YCXnEeD/mbqUxavJ0oizo+3u72APvEf8izs
         yTgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143644; x=1797748444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/McvzuFcEYs1XmfKS4JQhnU70br6YbCQXMbWSIdVng=;
        b=0QPrzPUOBgAZBez6nMrnAv3LRvPQ7FfqRPEPR1y9FJchAcbDFWUO+8Ee4dOwL8atcA
         Yg5ilvQNoNOgx9q9xVNxRyi6om5e9d3je30RudEqNSDnoxGm0v2igW9xuStJMHnvhwfG
         szuX2mGq7nlei9bzr27sJ0ksFtoF7Qoa+zVcew+ixKisXYGPHh69DB0g4A83g0Zs3fh7
         9LZuPAZ1Ecw7s817UDqBLJZXPhkMRzV1W7YJCMiyzIWfZKmIGjahT0asJeBY2iot70js
         1CdCH9rNBCHsDR7H5KkdoiUbgAdGs5EAccFPRlCqYb/s6yYmJpZExgoPQ67Cc7KOzhpL
         FgMA==
X-Gm-Message-State: APuU4Z/OkRVj7eLbkjClPopd0sYbJvddo+/evoKiYUiV2Duoi2YL8PVO
	fCy6leropdk8rWr/ljCcONo19/bz+oQZEB9mWampd8Q8SrfEpmlXZzM1
X-Gm-Gg: AZFdTZdJESboPHDfIcoo4gwS5Uec8/ZSj3TKIccVRtmHg7ZRP6CyfpN5tYo2XDdLaey
	wRVFCdmK5dmI7sOpLxoP4TW2K9IwXXovaN3lVRE8Hu7QcAcKvatyc270Ku8SHl1h0+YeO6jxoI0
	eyLR67AZpCOjqEghurv27IIZpxyDWEDy3cYBKYcSpbYKaNZYgNu6eUbLkLrAcaI+hnJ8IN+zefC
	XFBXzXEgejlJSAWjpYDbhmMvxtPcB4XgQgJRmaRi0ocKMlg/SwlJqNXoz7REoPY/i6YDIAYWKQA
	pe1jDOS752c6wG+CvmK6QRgmFSXoOxLqZwf/ZHrvP3sVQYWcdZRUdy8ocHIk0OdqdmPj9fgN3tA
	xZphdsMR2XJ0pwVvxyrRJM6k5JOA2QViUZkM+5FVl4hBwccbjhqdXbQNpWIDK+B3+zmjrH1a93B
	ZYq+5/owJySKR9SOV2arGDt+TF8n/HD4q26n0qgXXgco58Rpdp1FI5fy9YHJJVytfPJnoISiyFR
	AJ6H9OU/Mg1Vpi+gWF/caQFixfSRxQ+9FRRSm8vGruioQJBMdFjovFhbgKHdAM5elT4gomMSDzm
	1P1CsOXF4qlJhlLKFHIPOd3ZVadASzFwYs6rupQVMcyJtOwOgVSBY+h5m4tzXcX3Mb+ZuC2Hm5Y
	83xx+oaPbhYc/X0j7pe9ZXbsTgCI+XVSQmLdNs6z0tmuLcyHxrPQoSaVr9zfHmYTaZ50=
X-Received: by 2002:a05:6820:2d04:b0:716:b936:7cf6 with SMTP id 006d021491bc7-71c5b7d6fe0mr3125423eaf.4.1797143643747;
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5fc6dccfsm3367703eaf.11.2026.12.12.22.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:34:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Laurent Vivier <lvivier@redhat.com>
Cc: virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
Date: Sun, 13 Dec 2026 06:33:56 +0000
Message-ID: <20261213063400.1522688-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

random_recv_done() takes the virtqueue from vi->vq, which probe_common()
sets only when virtio_find_single_vq() returns.  The virtqueue is live
before that, so a device that sends a used notification that early (the
spec forbids it before DRIVER_OK) makes the callback pass NULL to
virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as most virtio drivers do.

Fixes: 08e53fbdb85c ("virtio-rng: support multiple virtio-rng devices")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-rng-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   random_recv_done+0xd0/0x180
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   probe_common+0x31a/0x6f0

With it, the driver logs "input:id 0 is not a head!" and the guest keeps
running (3/3). Without the QEMU change, both kernels boot normally.

 drivers/char/hw_random/virtio-rng.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index 45d87c0614a5..24b661fcb088 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -45,7 +45,7 @@ static void random_recv_done(struct virtqueue *vq)
 	unsigned int len;
 
 	/* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. */
-	if (!virtqueue_get_buf(vi->vq, &len))
+	if (!virtqueue_get_buf(vq, &len))
 		return;
 
 	smp_store_release(&vi->data_avail, len);

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
-- 
2.56.1

