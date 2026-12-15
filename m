Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358975;
	b=T+jOrpQ0diBnyZZuhXV/+dRFjS5DFlGFhimJXr4D9xzIGFpUOtvtYNMhkC8LbJMl1zZj
	 bSEMVxw419cGIk/qQIitRQkaBg8g12JYc3cdmvUWVIyjrtVaL6YmWy8WSWQqjT81KUAVg
	 vpA7+TV8HDP1FgdKJjSYS1/YEOH+7pQBD5j/y17FGW0teOe9sYcvAQ2OM0Q9ZGWCdFhOD
	 jrPS8g+3jWlMmA4g3nW8frE4r0gA8cSwN9bgZhaJZdXkF4H5KhirPVzwtlweUROdF1PmI
	 RuUY/7yNmb4K269jVukKbtS++BZU3e2a5ad2pCF9lObLDkv7jmbo28pRrQzRJSy0bug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
	b=UfSNIlUVruXjFHVxb/QmNSBskCWssEM9J+2uTSJ5JIM+2BKbkkcakhV0wnsrxvZz8Sao
	 sMAzyCzytZ4iX/oXTHk8uMw9+DcgFHHkPk99ny7LjPoMFRpSLV2WFz6mmWcNcSXK6ZY65
	 rzPszLXz9U7oXNn6oiHMCigTbbBpxO8AMXq0nxRr9C5vbCDy6Owg8AycX9fCaCGs7XG7I
	 6qqRqMaG0V5iJ1AiWJszXC4HCxIOkbPtRlpP5ZK5ADnQmCFH3+DyAaqGlYb/FDWxcEceB
	 8R/2+nnrPqmoVAD+QDwK+JZ0qG48SXrY61kmV84hMTX5NvYb5DYExxkVa+ll2+Qwnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBBP5xt5;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69630606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69630606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBBP5xt5
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4ed6d69bdfaso676910b6e.3
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358974; x=1797963774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=yBBP5xt5O9YHXU91BGx3JScXUUCTkEkg+ycmRuQ9AQmTdqipVnBtbToFF1YWuNT1E5
         Yc1grvPMw16vKA21tgQ9a0AiJJOzmwtJQk13gUTz1xL4cgyD0tCvxkWjZwVpIXgsSKFp
         kJ2cXvUsyISCyAxuMhMGseVrGE1rK0kHBRj/Z8DFv18Uap6uxKwQWjKMzzxyVlDsMAzc
         QMeCi5pUkg07BB0w5VenzFOe2JRyKQJ1prrcS8QuYKBewC60xcnClmivRUObPufk1FG6
         6R0YkWdOHe3F4+vTBxdWF73obuOkrFb/uqP4pvP7HyWuTqJovAJCT7l/RCs39H8tVF68
         gWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358974; x=1797963774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=N8U3YGBVe1yVCBwChad7c2jZ+id+OrmMeutJffWPhhyyE/nyQ+fw6vagm2N+58czVs
         ncS7QYcnsa+yTY9Y8SythJdFvSVkTuwkxhEZiZjnMMsJf96TPXu+70uuC7pRyMjPrpsQ
         Cv/AN2hodHDO6+WiacJGcuE8o3IhVdwGkUmvYY9WhDm5ZJJhS7rRL+/4F9MrkL58rTPW
         taL1r+SAG9fwzgpXnnEPUKL0x9QyM9hMCZkGp39C7NJfURQqIbhHadAFU/42jtDRt4bX
         t2cQIwMDFBadAoIgeVXhCHSf1btEGy3WFtamYOYCe8PZkf67A3e4KWqGOUj5g9ans7no
         /5BA==
X-Forwarded-Encrypted: i=1; AL+hErF5zymXlI2DbRyG56Haj3pNdpV/fNuudWJ3vmt4r7I7zr5T3GlBTklfqJ5m39iXkeHi1JvImFDNjdiftdbRnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGl4eOT9OffDVSmun8HMmV813eJCe/soypxfboSdqsHrYkcWQ60
	pdDJ7Fkgz2zQGh7GEjha7LY71lp3El4Kf15mjqopC9idAd59mZnDpvBP
X-Gm-Gg: AZFdTZet2F+u/oMzrlvAQ7xOZiDl8akpx5mcqxKGlDRMaoBnBHz7Qudc6XbnZhaxQij
	CC3ZMhsz5IVtlzC0tvIqzXc7SLi8x9s6fy0hNpcjOXUZLxI4OkwEma71jvWie23xUraVZGPV19m
	dJjxVoUOJclFAYhkeG7GLrdoBjN5gVUWrplCHagbXKJSVX1HHkT0F67nTdw0hcMq1yarYmCYXOI
	FB2kyNAQAAVSTUbjufkhCeBKkoJZP+O8MrBdn0/3twmXGcdxUf9ZL/8Hypkox4ADR7bKlrTVs77
	fhX/btpc966aWLHakJnj676HtbqF27LGTJKxIMbZKYQNpMIwL+z8ewz6BsyPhGExSTxcFGSeB6H
	ZPxtGCi0snHc4ZE/UHeKWUH2NvoSK4zc7+OTrvi0dy5ujMMOlwooHLDIo75vljVHZb40aGqsgKR
	wt2xshaKAAwcgfwuCzXK9EnKb8offgNqXvHdEG6/Ji+6JYKDSDEmbjvmjNKOIaA1cvlbbzs0aFh
	8gTef6xWEdfl7Jo5qggoisCSMZNw9xmgZGLpcp5qXIYmsFZPnS5iAGCSnZtKmvFc059sbspXrH7
	eBCXF8NJfp6/Y0yVMJcIsksZMYQK7swALf5F+cLrLVTnpt0+0ORAPpU3qeh6waKJ1pByeINh6qz
	HUEOEavUWk1yJZftm3ZaBSOITIZJnahuX/Ty01Y3OCuqJRnpif6CUC6OgWDNL0VCy//l13+7gte
	VY4SoK0K7x8y49Lw==
X-Received: by 2002:a05:6808:15a2:b0:579:2ebf:822b with SMTP id 5614622812f47-581f1d554admr406838b6e.40.1797358974305;
        Tue, 15 Dec 2026 10:22:54 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a1193csm1903350b6e.2.2026.12.15.10.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] 9p/trans_virtio: set up the channel before finding the virtqueue
Date: Tue, 15 Dec 2026 18:21:51 +0000
Message-ID: <20261215182251.3099912-1-oss.patchbox@gmail.com>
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

p9_virtio_probe() sets vdev->priv and initializes chan->lock only after
virtio_find_single_vq() returns, but the virtqueue is live as soon as it
is found.  A device that sends a used notification that early (the spec
forbids it before DRIVER_OK) makes req_done() take a NULL channel from
vdev->priv, or take a lock that was never initialized.

Set both up before finding the virtqueue, and let req_done() use the
virtqueue it is given, since chan->vq is not set yet at that point.

Fixes: e2735b772032 ("9p: block-based virtio client")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-9p-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
  Write of size 4 at addr 0000000000000004 by task swapper/0/1
   req_done+0xd0/0x2a0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   p9_virtio_probe+0x1c4/0xab0

With it, the driver logs "requests:id 0 is not a head!" and the guest
keeps running (3/3). Without the QEMU change, both kernels boot and mount
the share. This is independent of my "9p/trans_virtio: reset device
before deleting virtqueue on probe failure" from 2026-12-03; the two
apply in either order.

 net/9p/trans_virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..0a241722cd8e 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -136,7 +136,7 @@ static void req_done(struct virtqueue *vq)
 	p9_debug(P9_DEBUG_TRANS, ": request done\n");
 
 	spin_lock_irqsave(&chan->lock, flags);
-	while ((req = virtqueue_get_buf(chan->vq, &len)) != NULL) {
+	while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
 		if (!chan->ring_bufs_avail) {
 			chan->ring_bufs_avail = 1;
 			need_wakeup = true;
@@ -614,6 +614,8 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 	}
 
 	chan->vdev = vdev;
+	vdev->priv = chan;
+	spin_lock_init(&chan->lock);
 
 	/* We expect one virtqueue, for requests. */
 	chan->vq = virtio_find_single_vq(vdev, req_done, "requests");
@@ -621,8 +623,6 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 		err = PTR_ERR(chan->vq);
 		goto out_free_chan;
 	}
-	chan->vq->vdev->priv = chan;
-	spin_lock_init(&chan->lock);
 
 	sg_init_table(chan->sg, VIRTQUEUE_NUM);
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

