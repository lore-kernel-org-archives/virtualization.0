Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486559;
	b=qWcMCTjgGFCQ+WeAbOVWjveudYBEBpPn5gaBX5pm8raolwL02aNah8UvP4QK1gOO9hUD
	 6q11vYwHbuJ0JyoT2zC8T+gI5xC4FBY8FbInwpGWNQT2s4yyXhI5QQBbjG1WLhDP8gCZP
	 t5jvRlN0q2KsbLE9+xi/oNE61G2LVEryyoISDy7E8JHbHUtwbymafYUmD6hMZbFH4Kvdp
	 9fb4ZokQbfcVSNVV9VsHzg+Vnb/WKkztb0dub0aeUGuk7RZx/Ahe3O4tf1PWQm5a8twMb
	 oAgg0lUh2N/FQkqpsFeVQS9asoJ8xUwIcF90v39fl/rtz40xXCGBDp8sNhESOqiwHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
	b=yNOSfWwS49f9Y+1TYrIZSMGj3ErqFEcIizgJ4PV6+0bimJ+y2AOujkiFLWAJrZESllmU
	 1xflrBgo94lERsbRAAq5bKM/cZWKJGOJ7P4xGafQHwqDK0tk4CfOCx+5mZR2RaphRRKht
	 Ln1IxIUzLjntNE//ZY8RSxTg8ox6W3/vRujT2W0Z5lWN09qjQsuDtuI9phc1TqCOlJzKK
	 sF2r05MfKYCCkGgRu6MxyC3yqL/kzgR1IsSE2JukvQC77MWAp0OjreLQMpRHufupV835X
	 aU870sBTPkPpP3K+x00lMxRhEoBh4sA36DogittGP9Oi8pOIQKB00JFlF1qAa+WPrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGa+vP8S;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49620606A320
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49620606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGa+vP8S
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57ed36fe5eeso243605b6e.3
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486558; x=1798091358; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=YGa+vP8SDwA8tOcSxHipwhToIF3xp2iE3UPb3wJlaHjl5jWGvlfMgdGPk5rkpvZVwK
         vWoksdRKQfno5rKi79lPLUs0uaNFTIO5DMsopIbdYJXd5xpOkqNNiw+ApZhV/mApvmvB
         k9BjUfE++M7qIMSLmADwp36QH4E/Nvgq55kdpYRaThAIgRBKY963dfMHEZ+/VKVRA9Rb
         ZPVwIFpwI3kOFsc0374rEaqaU1JNb2YDyBNZQGT7Jh7Mm+uwTR3wMac+OGwzFuKYjYDX
         zlpwVwKEgm/MkJgU2O3alnhx1G8Q+3D7AT9WAh+U6kOO16VR6TdfJnPZZqwySG3e6gZ9
         jFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486558; x=1798091358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=Rs+9TOq2z5O9sU6U5M2cniBwIwWhx3vsVMJBsf/fjRQhOBF3I+i5pwn1zyPXmmh+ng
         /5GsKhEwuNTjbmyFAgpFG+5SPqhnOKKy3GpCYvSxuO+4jw9UnrOuDaasN/pJ7guHQ2kV
         8SCqSStHbC5fPI9np1Xv4xA7Q8PARYi/oHRQWIocSyykughss5NOUEZE1Xsrq/x1m1CC
         7oomTZo5qmKIM9M9jIlDw5/SlaaIc8a3vTGKfRzvstqRZmT5tNVKvEk7PdjHhki8QmF1
         FDQtcZxpm4x4MP90bE/gQF5zyRkMETXqrmFseSM2xoox+JuOfycuAq2GiE4JSNcyFrnB
         /4Ig==
X-Forwarded-Encrypted: i=1; AL+hErGZt5mBqyYu6SM1nBZLG3N2XDkLmQ2BqsAgAcZRAQC8vA6yi6kKnybNd3RxLDJHZTIXk+vhe/XscmpLSfr0hw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU7wxLgl6khKQpCJA2KoxyZnerdIRGcqn81jzegOgobqxbxweU
	DLd96SQxw6lmmbv3OTmnwLGw8Lx1yihFcUDAGI8ZXAq675nYlewhKS9t
X-Gm-Gg: AZFdTZcpDe1eJAt/bXJFAQlA5wPW38owfh7W5KB3Pcw/GTxARtsotYaSXIHnlldH+pA
	e5kVFprWMzqbJcEp6fpbepRWxisC+jtW0UcvZ7uD60Zupzwe5MUQHWlKD5si5Ya1wxKq9psLk0B
	1UHwFS3Dx13u15ed6RPgBSPQWVAkXgvVlD21DL1JS/SEAw+CJXCJRe9URZotevgC1EH6ZiFhgYk
	b4M+JyoDgBnuVw+OlwgnlYcPmpIo+I/Amf44NT15pZ/jJ+Vwi1+8CSfS2K6JaQJFusyOwrj1wvD
	+fKBbLcqX2nsr37ECHV8nLJCyRt5rpTAiiufT6vMbdb6l5hP2BfPNVrCn4AI91J3IAmrjh7yX9I
	+j6/Ly9zzJWCUvUL5BSXp4GguJvxBZcit21ULPc/FTHBn5uDI5iQfEPUrNrT8RiG+vl71HcHagE
	nQaoZOykoad2Lb9k1s/XQKBT829XVzt89Tnw8f/9j10b+zKKYK/6E6RamSq1FUbVSgIkMz2AF4z
	mb3Qifm/CHZqOLPCL6HQsrS7LTympn5wK7FJRZPcNJPPmqtxv67UwFJr48FRyUB2/R+EtCJ8Imf
	wz2NvM4rSJc4sH8NxqYBQ11qkNdH7gHJtIrtzQjJQpbM/lZXFuxb1yJVTWDiJyh5U2uZbeebH1g
	I2/VnbmBxOnE7uS3/JQAJnF1LwQcltrhFMLsyB6JLo2hcUKNBiZlllT9do+Ae0xCm0uW3tXLbfq
	25Lc5LVtJG1vsi
X-Received: by 2002:a05:6808:c1ca:b0:4d6:9283:1dec with SMTP id 5614622812f47-58273be783bmr480076b6e.58.1797486558164;
        Wed, 16 Dec 2026 21:49:18 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5942577b6e.12.2026.12.16.21.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:49:17 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v2] gpio: virtio: use the virtqueue passed to the event callback
Date: Thu, 17 Dec 2026 05:41:16 +0000
Message-ID: <20261217054913.550369-2-oss.patchbox@gmail.com>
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
I used an LLM to help write and run this reproduction test.

Changes since v1 [1]:
- Removed the stray prerequisite patch IDs after the base commit. The patch
  has no dependencies; they came from a local branch with unrelated fixes.
- Added Viresh's Acked-by.

Tested on db76e4b3b62c in a KVM guest: a vhost-user-gpio device served by a
small fake backend, and a test-only QEMU change that writes a used entry and
raises the interrupt of each queue as soon as it is enabled, before
DRIVER_OK.  Without the patch the guest oopses in the probe, 3 of 3 runs
(timestamps removed, trace shortened):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtio_gpio_event_vq+0x12f/0x410
   vring_interrupt+0x204/0x560
   [...]
   </IRQ>
   [...]
   vp_modern_find_vqs+0x7f/0xd0
   virtio_gpio_probe+0xa09/0x12c0

With the patch it logs "eventq:id 0 is not a head!" and boots, 3 of 3.  A
boot without the early notification is the same on both.  W=1 is clean.

[1] https://lore.kernel.org/all/20261213063656.1523948-2-oss.patchbox@gmail.com/

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.56.1

