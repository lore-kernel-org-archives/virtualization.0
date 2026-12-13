Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143362;
	b=yU6aA7H9nzIFdkYJx4nPVW5VMCoFizF1RhXTNGma5CStS+5UuQu64WXH+VP+suCaf/tB
	 eBk/lzipXqUVV/vlqhpXCfMyQj7ttanKA1z+04vRerxerp8IMS2HIvpTJiIphjGRLfPlG
	 hiI+D4aaBmDVOkY2EcM2/Tk9QjDvtTnnwR+v6I2ggu4Ixz8lZn3v2FT34H6TMbx2P4DA3
	 KP8Q7dFGVGaSq2FRZ24ZugxjBMfYTgHQB7HuVnhJMMO/TPXGKAIAe2Cja+TprWgK5C20y
	 6L1qcm/R2ab4jmpbSP5/FIw0Z/TXYec3EFlHfe73/Y3wRq9FoD/Uj6aosXrZwJm9h3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
	b=eoUbD9+/03cyBneczxVMY3UcnVmI7+MkRijFD2ZNmabHjUAj4+Fz+6PFHxZSa+sdakPS
	 sj2ULm30FTFKEDkw/seLEK38O4QBrAI15SlylH7rqZod34gnRvP3duriF6VYTTepKCHq6
	 pWf8+HPesaTfBRGDsqD9c+08C5eC9jAMOMaMCZCfLeN6pyRZAqMyKRB61N5QtPfbDhyT6
	 72rBMjqc91yihg5DunJU8vUgrI/MfseVbpBTsqz7MaIzZLwOFmWi7I/zc3PUgo8tzRBVC
	 49q1JbIovGaQhPqu1OxhSfyIVu5hpJzeSUoHKcQSwmA4BhmmeYiyMW3VEbEFn61OOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtwcT+Qh;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A88606A32C
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtwcT+Qh
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ae5389c00so1551922eaf.2
        for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 22:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143361; x=1797748161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=UtwcT+QhNFhPCOtjDFiXzeYGz6QB0lVEb5XmemvWhR02uqoPmlkkORs6y37R2NvG4m
         PpRkXpq2PbD9eSsl5uLRkNZ/WqlQOkkYUz/4Telid53LB79h+fr1RCQR5doWUV15RRP5
         3REMfaUrjJ61bkN5ZxYE6cbL6hURK+ZcqrHJjW/rfAizCrXDx5NnNdq/TehKahk7CQ3W
         H/o4v1BnyXtrvGlufCXFiDMTtTUqllqejk1IuKu8zHENf/cbEYSy7ZBqh0HS+Up8boiV
         Npp1Fcb6mIIN67DgalVd/Kg90QjZI8xLVq4u00y0YOcQXywzj0mdHwXcLba06jI0yn2m
         EdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143361; x=1797748161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=EgFpXUW1ixnJITb0EWh1k3FbjJe43UiLufQm5NwT58VQhYqaJ66sZkAabBFRSIMi2O
         Oa/500tI4JlroMtewRu4Wu9qHdRhuf9/7H4dTygtXPwe2FiqB5VO0zwHoU56/uk4kfzR
         69GsysqENtAJhlMrEJuccHp2OCuP32hyjgqCBUPG1HvUekSyFu/YCqlNX68HNQs/5vsl
         rSuPG3MzEkyKDOo2hKJnoaQza/Qp62RbqmrUL2e1sOcniERBnj2QxuKmGiG+hkRsDQrd
         njxwRoSVoF1WtnXtutgn72cBF5/LBMcVLfEQtBQ9eik6nIYQ7gwLU3bZ69rki4IYoREr
         ReXQ==
X-Forwarded-Encrypted: i=1; AL+hErHLkOiWMFJt/JoMHmYRTEEeJECnvX//f+1owlMqmNJKAzmMGGBk4uLBlDwKwMYTi49F4v2iUV0VPo4TKiwQnA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/zwIW+3T74I4lzL+LVThZ+voToQA6PYqg+oGxp/wJPabET4cSW
	iVb7WEL1zRqrnfXv6u1usCDUgi4WbBKnZpkxW9DeZckTx3sKI1clhatr
X-Gm-Gg: AZFdTZd329tkZHhxkTxJTKHgrUFhzRvQ4rYPwz9FZzLT5JMyPINFHPtDCTrzk8BrYRe
	sKGZg2S4KYJFDDQiLq1VQTKH5iv/b3Sij1W3+ckJqOj9UVIqZEjSFcv3od8SnxKkHozlJSh+4L4
	uiqbQ7Pyvi1KzAIo1mmKwTpKrQ4eYqgBiiEx7dKh36uRLy0hvxR54jbuqpK2QnaYQtU2ZqOKHVA
	n6HidQvCXyXiUy/Orsf6iFNzyJs62cqfjkfTR/le6wm1IMV3bbcM34eslNGfpulToxM5fdUz0YE
	hWNzV14kHsJnOl5BaQo8o5F8wql9cbf/RQHwYpZF/QFuloH6Y8NDSz12tnppQK5RrzFs3H60VXL
	X/uHJLtp7MVzGpWkz+Qi3zLkfkxyDvUQodmb8brftR7w5WEHQHVmf9BrM8LIzaBMWoNiltS0Zgt
	FvG6yVBwXR0gLpBS86I3nwfeU/IqPZzId3Lz/0rTpHoKXo36P1P1/jiqsxeyw3b5JcDP0NH2WeY
	kn0Pa9vCp8W9Ua3YSomdV0BYYqq8t9UURJbp8KG8P9WfHHsYXpmBfp3WAA31KP02nhA1ZCZMUZi
	xJep5/GXe5aW8pFm8qiBbQCfQgdQlVuDRshvVuVp6310CTywlkJ+5U6vBBR5NRAWwsS4W7Ffrh/
	BrhZ8S0HrVdihbMlNRC9CowE1zekziHCh/FZaR5Ed0RLW25nN0JFq7CHsMSa394liyauKm0mhfC
	FSK0nZQAdycULl
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr2868902eaf.24.1797143360934;
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3943337eaf.3.2026.12.12.22.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtiofs: flush the done works again after resetting the device
Date: Sun, 13 Dec 2026 06:29:02 +0000
Message-ID: <20261213062917.1520799-2-oss.patchbox@gmail.com>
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

virtio_fs_remove() flushes each queue's done_work while draining, and
only then resets the device.  A broken or malicious device can interrupt
in between, so done_work is queued again and can run after the
virtqueues, and with nothing mounted fs itself, have been freed.

Flush the done works again after virtio_reset_device(), before the
virtqueues are deleted.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with
vhost-user-fs-pci. Test-only parts: a fake vhost-user backend that answers
every kick with a used entry for a buffer it never got; a hook that kicks
the hiprio queue just before virtio_reset_device() and waits until the
callback has queued done_work; and an RT task on the CPU that takes the
interrupt, so the kworker runs only after the remove is done. Unbinding
the device (nothing mounted) without this patch (3/3):

  BUG: KASAN: slab-use-after-free in __queue_work+0x12e8/0x1580
  Freed by task 1:
   kfree+0x129/0x3c0
   virtio_fs_ktype_release+0x74/0xa0
   kobject_put+0x101/0x1e0
   virtio_fs_remove+0x395/0x5c0
  Last potentially related work creation:
   queue_work_on+0x6e/0x80
   vring_interrupt+0x204/0x560

followed by more reports from virtio_fs_hiprio_done_work. With it, the
work runs before the virtqueues are deleted and nothing is reported (3/3).
I did not test the mounted case.

 fs/fuse/virtio_fs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..e28aa6defb7c 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1242,6 +1242,7 @@ static void virtio_fs_stop_all_queues(struct virtio_fs *fs)
 static void virtio_fs_remove(struct virtio_device *vdev)
 {
 	struct virtio_fs *fs = vdev->priv;
+	int i;
 
 	mutex_lock(&virtio_fs_mutex);
 	/* This device is going away. No one should get new reference */
@@ -1253,6 +1254,9 @@ static void virtio_fs_remove(struct virtio_device *vdev)
 	virtio_fs_stop_all_queues(fs);
 	virtio_fs_drain_all_queues_locked(fs);
 	virtio_reset_device(vdev);
+	/* Callbacks before the reset may have queued done_work again */
+	for (i = 0; i < fs->nvqs; i++)
+		flush_work(&fs->vqs[i].done_work);
 	virtio_fs_cleanup_vqs(vdev);
 
 	vdev->priv = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

