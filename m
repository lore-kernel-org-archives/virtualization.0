Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357904;
	b=irE0WNBHy7t/KOzCI1DMSS65ctSSfepsyD9AjlVf0E5oBz3eGm4Q0p2AHFed8+r1OBp0
	 zjk1wD/ULqHg3lUG8tLhS6MEjmqBSaAF0H7LqbTEre0OFDPEuumJsaa24SpFaO7OGaacg
	 eRD9Diw12kGD7hAKdHcxrdBftgSyJBZu3fy8m0lplbi/H6uJAwCAI8XSpMZM5F+lEnZhp
	 6blJWLRkxyqiJh5Six4UUpV5jwEuFz7uF5PuSBJIph2HjvqSc7cNYpdQsqmbvoKa7AXKw
	 qudlXJMkMt7bVkF6m89NT8yhL4dUpcRmyWGCv7reF8bH0wa38/tIKoiQ33SKJ8d3umw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
	b=IJDmG5QOvv5rLnGiOFNLHiZ0fvIByePeHaoSzeLoY99H8OHHRDvt1wsFV99p/TyduUVF
	 XMs0WE7sk+PqPjkVHhHxCn9Oy5dG28UNziNyMCb6RliKJzyKX/0trh2fiWCx4N1pHs/uj
	 pP8ZNFvW8gEp32iz1tF/NlMTUTxMAntNGqbmINo1Nu2MiS6nqOEwslX6fL5ZbPTnhUSBG
	 8arTkYysYIaHkDl0WmpCE7jeUJ1eFGhfJxyRGha4mTbItBv6dn97hR9zJqoCphK+04rBo
	 TmZ3ba7Mzb61y52Z9v0agBxN89wtogIOunKLN9YlKxfuCvwCDjttPk9IfP6ifTOsZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRJyRfx8;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236D2606A329
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 18:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236D2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRJyRfx8
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso417131fac.2
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357902; x=1797962702; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=aRJyRfx8VEWSCyErsKpGz1KW92Gb5yST0Krxb+6UqcL8DY5/froG+o+OALtqaAXfEo
         KhGQ33QMhgeCsRKt9pGVjQST/ZwsY8z1jlG8iHPlpQxG77BxTPz5epuSdXZRUbk8K56Z
         QekTREZP5m7kYi+HFHMwGQTfMK8ZHQjisZw9I9cSKGHdOtee2bI7Q0J7plpJf74d/2wN
         YXUJtJPkSN0us3Pq0TMb1s/u1HNm0za7yLXVXOH3OILM6knRWXEYqN1IdnZ8CUeIyA2V
         Jqz1CZnPt7KQMNlr8i63JeHzvTfYKag+XAoAPgwiqoRj0AhkBVWVlniqNpg8A0ciIMuL
         bH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357902; x=1797962702;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=lbZF3PQ6e5m9Igty++7o2i0eH8XvkcH5Scc4/8LoL8q91nGr8j9kvnDh5ckxcaeDyb
         yYHx7T6aElKuDQwIW6bsKuxoyJMCWJ7A0LN9cjpHgnpUDGMVT/DrkMevfBwebwq5it13
         hnP1YdNVPIbE4/xw71Satj9v487+SbNzKZhWCuJYLhSwKlVRokWD8dT01P6Dl33ybf6O
         ePqN9pepInPyJhDPrOJIOZk3jebi/UKBsdpUxDvv8GpUkZiuS8ylIWkSJaELBTUeCepR
         DrmidyoWtf/zVX/GJ2PEtco4jhEG2aSSpgD/NjJGnQVLzhOOlOquct9LjDt+48r1vMqL
         wZFQ==
X-Forwarded-Encrypted: i=1; AL+hErEDcDivpz9zoBSLHkjb81zKWEu0QNyDB20RuS8599Ah0Z/8/jbIlVprxY8vPSCoZBTRBA7119H79E5F5n3m1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZoYzGPwre7nRRYQMmvKZnA65suJnFPkTOpN5pT2mCsNnB/irB
	DMGf46LPOXE2WEbrWVgh9t3L7vwRFrvPgRKoYYYMpmmBfbgUg+7+qISq
X-Gm-Gg: AZFdTZcOyunC2oy9e1vk4E+7ZrVpa/+Wul+/vxHHCc7cjZNpD8+cXOuPChRMorHwYZj
	btGmOUQphHxEqdmRRu7KD/8aIj4kELBTyjG0+O9nTzCnq42e3ulUxCPSs8m0hlt026TZ81QMvm9
	syeie7z61uKYWAHApSURkYY5a3+NRVdGA5bJnJ2fSmXP6cDRrLlPppeoSQW4z/ySTSPL7dpy7/X
	s6cnMQKG62fom1ee0v9JLdL9tZAFisTaFHrRqCXOFxeC6+h9dLlYwLq9bSMaeRl7yo4VwesuwvX
	iTnc+v5AHWWCvvQwvjQpKl6+25czgelGNA2FhkEpfHXOahWds7/zYMJXiaP5kD3xrBMnbgCyHtM
	ICXQ7ndZTCSqrFjrMnQfTBLvnNTvGthr5qKIarLrV5tD3WGIfI/rzqiS5ojoOBcTo56uxxnK+Tt
	rVeMmZZ/qKKTMGwdbmodCtkjqBpbsNRP66V5cNQPVrIqsk/+lyXYc9ooEJGr4mM3fvUAov4W2Nf
	u43OlKIItXA/eaY/dm+x00f+5D4YenQcuzSDeQRHvxdy1p7etP5ga8K60iBFlI3cQtxfcuDEN4E
	abaw2giA4m35Hn36H0wH2DHLg2kwM2GgVPJmyQOCeUD4CvGIVcck3+fB0JkSP8TM2YVWnih5SBu
	kiweaxLwtp+lRk26aO6gKr+fSZA1qXcLvfhosVn+ilUGFEuW6P8AOWt+1CU/CJ2WwobM/pHG5FI
	bhzBTR+LnOZSVz6vMcxglC0qlANRHKVEqlTw==
X-Received: by 2002:a05:6871:d216:b0:4b9:7bfe:14b6 with SMTP id 586e51a60fabf-508c2a54ff7mr353709fac.17.1797357901878;
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm2066959fac.5.2026.12.15.10.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtio_blk: set up the queue locks before finding the virtqueues
Date: Tue, 15 Dec 2026 18:03:59 +0000
Message-ID: <20261215180458.3089298-1-oss.patchbox@gmail.com>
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

init_vq() initializes each queue's lock and records its virtqueue only
after virtio_find_vqs() returns, but the virtqueues are live inside it,
and vblk->vqs comes from kmalloc. A device that sends a used
notification that early (the spec forbids it before DRIVER_OK) makes
virtblk_done() take an uninitialized spinlock and pass a garbage
pointer to virtqueue_get_buf().

Initialize the locks before finding the virtqueues, and let
virtblk_done() use the virtqueue it is given.

Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
change posts a used entry and raises the queue interrupt as soon as the
driver enables the queue. Without this patch the guest crashes in probe
(3/3 with one vCPU, and once more with two):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtblk_done+0x199/0x2f0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   init_vq+0x425/0x8b0
   virtblk_probe+0x464/0x1eb0

Here the stale vq pointer happened to be NULL. With the patch, the
driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
the guest keeps running (3/3, and with two vCPUs). Without the QEMU
change, both kernels read the disk normally. A W=1 build of the file
shows no warnings.

 drivers/block/virtio_blk.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..449aadbf854f 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -366,7 +366,7 @@ static void virtblk_done(struct virtqueue *vq)
 	spin_lock_irqsave(&vblk->vqs[qid].lock, flags);
 	do {
 		virtqueue_disable_cb(vq);
-		while ((vbr = virtqueue_get_buf(vblk->vqs[qid].vq, &len)) != NULL) {
+		while ((vbr = virtqueue_get_buf(vq, &len)) != NULL) {
 			struct request *req = blk_mq_rq_from_pdu(vbr);
 
 			if (likely(!blk_should_fake_timeout(req->q)))
@@ -1025,12 +1025,14 @@ static int init_vq(struct virtio_blk *vblk)
 	}
 
 	for (i = 0; i < num_vqs - num_poll_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		vqs_info[i].callback = virtblk_done;
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
 
 	for (; i < num_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req_poll.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
@@ -1065,7 +1067,6 @@ static int init_vq(struct virtio_blk *vblk)
 			goto out;
 		}
 
-		spin_lock_init(&vblk->vqs[i].lock);
 		vblk->vqs[i].vq = vqs[i];
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

