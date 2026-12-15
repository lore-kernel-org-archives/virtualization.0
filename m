Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317700;
	b=xEjkhJ8mXDPpu2ulsSQdD41GqMdYezijOtk7GHky7jXBtoWp1Mvby0w2CtoeYrWkfXmE
	 DTfoV6jKjV7Xk4EHiwdd4+UMVrz8A9waRzuuCOKsQlGwGxFi84qSmNk9fXti/Solp+j1s
	 a5cYxz8uPtcBNql9FLNqIDQbXxT+vqsBSGrELc6rekhGiAm0LSsGOzeQ+IFFovO9L0SU4
	 uaMjaLQhVWbY6EzXjmjhJZ3jK5JueND7b+DA91WCthf3oSz7CYri1fB5J94wUgD7nrgAr
	 lpTrcbkpTLlqTu0Lr/D9ET7EWArxqb97cdgx59MNvNH2MP+YZiPWowU4zpxzewz2XOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=whnIgo68/OAgaKmemcFB44369hkV1Vn7Pirzam4xPUE=;
	b=kLGHxChfGqt6Mo9DjcsCN6SXPsxsXT72/PuGwLZ0IC6o8bi4HcbB7NMQ6qcQF+2fpFCG
	 UxHnTNgKxEKBzMJtDuCMpEO494FyEluQNwo9ujmIC12TGnQdT1dO+zEOYYwrUIV4kZc3C
	 TyLwF9pK/iTj/4xFxs/SAbWOIPWVjNF/pFqc5oGcoqBW/vpBGbKXkKyPtra3VHmCApdXR
	 TxUlRQ2HLEBNBEQ3Oq2ws/BaZkI1mwJrNlHYkUrxTKV8iU0w52/XmZrfZ1Rp1ALO0hvKf
	 5oT2udq9iYs486+X9uReQIhIs/XEWz9g/GtZpBBWVxiuNdbVcIrccpFatoD2/lpBr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLrCCbW8;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D030606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 06:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLrCCbW8
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso520753eec.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 22:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317699; x=1797922499; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=whnIgo68/OAgaKmemcFB44369hkV1Vn7Pirzam4xPUE=;
        b=LLrCCbW8cnDgRackoPB0QosdrhL3sb41bHEr3+tWN0Fwa2obZxnTiiX6ZtOGgT06U2
         T+/mVfpfcYSOn7jYRqnMfjOSS3y2nkrY9uIViaWGKPGYutsuKY8u//IzWYpHgMvbYkkf
         XtarKDbqWViIXNWB9wvStf7HTh2ujy8mCsF3yGLjB0ce306avxtM4PEqSZVNIG0n3sov
         QlSDGkQ8tc29OD+p0NE1sNddOmoc83WKGm9Xq26O8x1vx/rkBfkxWltEGvfcqSqTBFoM
         UQE0VLobKgFczyZNs/hgyRS3vsdp629sr12CKATYoU7lK4z9v0r1aTDXZFrLH6b5NBHI
         CMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317699; x=1797922499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whnIgo68/OAgaKmemcFB44369hkV1Vn7Pirzam4xPUE=;
        b=m6BVR8i7sdn/R9hpYD0is7gRH9IfbkpAWCbjT3NZK+HFf/tRhS4c1KOdUnicKSam/x
         SihoCjY7QgdKPs6cROpzkVRZrvqa5RRGDgOvkec6isGm463c0h2Ns5yMJw/FSsYkuZhs
         w76gdmIOwJfVWEQnO+08NWRSjvH0Lgfb+AN+dx2rqhNS7PC034m7qID2PlQpoHgbRMrO
         DNCalGfh1VJIASHuF+lzFvMhsS4ccmNPuSSDgWzyc6oNsZ7fmJEEeIdk+iipwb15zvQG
         2sxnWUE1sZfXGCaObrvioWKNhScRgVpFCj3lJJmBvjbxKUzvXmUBD67z3RvBiaPQY55d
         S/Ew==
X-Forwarded-Encrypted: i=1; AL+hErF5CYkgyNpP3PjE/1EqnzG4+Mn0zxgJJoMtW+4LlsnQf6uRz2yavySiT4jvJIf0XVMTuZIY1B174YjfYTU8XQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLEoyVQvoeLc1wT0a5wbjt0yT4Omvj7mZYlU7WTsvXnrWAqdeo
	3Yq5ZB9XJ5cx/j6JPDCAOAsfFZePHxS2uwNM0urVcEONSDR0a7DGVpoa
X-Gm-Gg: AZFdTZdgET3DC88HlkOoLgF9Tn0CWzDcWg9SkqmuSbfVDf9isqCwNT0OJERS1dlqgnr
	hcOVdZbx0zJQPzDfYlbIUe50ZRh0WbyO/QhKC9WcNW2efuAb+bUd8RAXW7Q4P5jT2DiIDssXV+9
	HsTpjQiia2IBKdbkpau8qca0M8TbWVZJdF6BhkTDfZHbWKQOX3LAzn2iNShGxVnnu5t9LuwOOMU
	KqIwl2i6QrWLLuW0xuuKAqQ6GdtkGvqEFXxHcDms8osXUk8PFZzg7Cjd4uzsqhaMKv0AY8eWUF/
	2bGzp1laZdVilYgJ+6GQ63eseeDRLj8j95BeVC3ruD1/9g6qS6MEQDBp/HMCKz+HjNLOBBJXsCV
	cHev/k/yo4fD9xTQ4nRpyP/xAfyztB4h5AxznWH8eryMYIsrQPKXH3QanrClc8rSmqOAm52BB+I
	mHPtMTAigImPck7WLMZk22wh888mK0eWVuZuLlAhXWrVwp6312H45gByW1Uh5U46ijBW2v1mIKY
	0xckLFLPqbT/XpwnAy14KmbGKYWEEdxhq7m4qnyGCuF3ngb0Bar0fHJC58/tnPVlAosl7NhJg/1
	l1QpfrFtHcw8Mj/hhoWPUSpaezKT8nB1/Fnlb06wPXz8Ybdbag==
X-Received: by 2002:a05:7300:1149:10b0:38a:44df:5d23 with SMTP id 5a478bee46e88-38a44df629amr558157eec.9.1797317699133;
        Mon, 14 Dec 2026 22:54:59 -0800 (PST)
Received: from annie-ProLiant-DL380-Gen11.. ([119.204.109.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm2434691eec.29.2026.12.14.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:54:58 -0800 (PST)
From: Annie Kim <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Hyokyung Kim <pulpannie@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] virtio-pci: validate admin virtqueue range
Date: Tue, 15 Dec 2026 15:52:03 +0900
Message-ID: <20261215065235.2180912-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Hyokyung Kim <pulpannie@gmail.com>

When VIRTIO_F_ADMIN_VQ is negotiated, admin_queue_index and
admin_queue_num come from device config. The virtio specification
requires the admin queue range to start at or beyond num_queues and to
fit in the 16-bit virtqueue index space.

Without validation, a malicious device can alias the admin virtqueue
onto a regular virtqueue. vp_is_avq() then misidentifies both queue
nodes during teardown and vp_del_vqs() can free admin_vq.info twice.

Validate the device-provided range in vp_avq_index() before any
virtqueues are created. setup_vq() skips the num_queues bound check for
the admin virtqueue index, so a driver that asks for more virtqueues
than num_queues, or a device that changes num_queues, could still
create a regular virtqueue at that index. Also compare the admin
virtqueue index with the number of regular virtqueues that will be
created, before creating any of them.

Clear admin_vq.info when it is freed, so that it does not dangle after
teardown.

Fixes: af22bbe1f4a5 ("virtio: create admin queues alongside other virtqueues")
Signed-off-by: Hyokyung Kim <pulpannie@gmail.com>
---
Changes in v2:
- Check the admin virtqueue index against the number of regular
  virtqueues before any virtqueue is created. In v1 the check ran after
  the regular virtqueues were created, and its error path crashed in
  vp_del_vqs() (Sashiko).
- Clear admin_vq.info when it is freed (Sashiko).
- Link to v1: https://lore.kernel.org/virtualization/20261208165511.16525-1-pulpannie@gmail.com/

Tested on v7.4-rc3+ with KASAN, using a modified QEMU backend that
offers VIRTIO_F_ADMIN_VQ on virtio-net-pci and reports
admin_queue_index = num_queues - 1.

Without the patch, unbinding the device gives:

  BUG: KASAN: slab-use-after-free in vp_del_vqs+0x752/0x980

With the patch, the device is rejected and there is no KASAN report:

  virtio_net virtio0: invalid admin virtqueue range [2, 3)
  virtio_net virtio0: probe with driver virtio_net failed with error -22

With the vp_avq_index() check disabled for testing, the device is
rejected by the second check, also with no KASAN report:

  virtio_net virtio0: admin virtqueue 2 aliases regular virtqueue
  virtio_net virtio0: probe with driver virtio_net failed with error -22

An unmodified virtio-net-pci device still probes and unbinds normally.
Not tested with a device that implements a valid admin virtqueue.

 drivers/virtio/virtio_pci_common.c | 36 ++++++++++++++++++++++++++++++++++++
 drivers/virtio/virtio_pci_modern.c |  9 +++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3705..0d04e807b47a 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -264,6 +264,9 @@ static void vp_del_vq(struct virtqueue *vq, struct virtio_pci_vq_info *info)
 		spin_unlock_irqrestore(&vp_dev->lock, flags);
 	}
 
+	if (info == vp_dev->admin_vq.info)
+		vp_dev->admin_vq.info = NULL;
+
 	vp_dev->del_vq(info);
 	kfree(info);
 }
@@ -378,6 +381,27 @@ vp_find_one_vq_msix(struct virtio_device *vdev, int queue_idx,
 	return vq;
 }
 
+/* The admin virtqueue must not share an index with a regular virtqueue. */
+static int vp_check_avq_index(struct virtio_device *vdev, unsigned int nvqs,
+			      struct virtqueue_info vqs_info[], u16 avq_index)
+{
+	unsigned int i, nr_vqs = 0;
+
+	for (i = 0; i < nvqs; i++) {
+		if (vqs_info[i].name)
+			nr_vqs++;
+	}
+
+	if (avq_index < nr_vqs) {
+		dev_err(&vdev->dev,
+			"admin virtqueue %u aliases regular virtqueue\n",
+			avq_index);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 			    struct virtqueue *vqs[],
 			    struct virtqueue_info vqs_info[],
@@ -400,6 +424,12 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 		err = vp_dev->avq_index(vdev, &avq->vq_index, &avq_num);
 		if (err)
 			goto error_find;
+		if (avq_num) {
+			err = vp_check_avq_index(vdev, nvqs, vqs_info,
+						 avq->vq_index);
+			if (err)
+				goto error_find;
+		}
 	}
 
 	per_vq_vectors = vector_policy != VP_VQ_VECTOR_POLICY_SHARED;
@@ -478,6 +508,12 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 		err = vp_dev->avq_index(vdev, &avq->vq_index, &avq_num);
 		if (err)
 			goto out_del_vqs;
+		if (avq_num) {
+			err = vp_check_avq_index(vdev, nvqs, vqs_info,
+						 avq->vq_index);
+			if (err)
+				goto out_del_vqs;
+		}
 	}
 
 	err = request_irq(vp_dev->pci_dev->irq, vp_interrupt, IRQF_SHARED,
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df027de..0cfe8c281b5c 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -32,6 +32,7 @@ static void vp_get_features(struct virtio_device *vdev, u64 *features)
 static int vp_avq_index(struct virtio_device *vdev, u16 *index, u16 *num)
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
+	u16 num_queues;
 
 	*num = 0;
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
@@ -41,6 +42,14 @@ static int vp_avq_index(struct virtio_device *vdev, u16 *index, u16 *num)
 	if (!(*num))
 		return -EINVAL;
 	*index = vp_modern_avq_index(&vp_dev->mdev);
+	num_queues = vp_modern_get_num_queues(&vp_dev->mdev);
+	if (*index < num_queues || (u32)*index + *num > 0x10000) {
+		dev_err(&vdev->dev,
+			"invalid admin virtqueue range [%u, %u)\n",
+			*index, (u32)*index + *num);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.43.0

