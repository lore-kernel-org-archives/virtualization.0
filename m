Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815617;
	b=rp7lLeBS3FbbhIYpRVlflAFKGRq62t74XDBeKslf3bpXyj0gUVK+7Z12VUrjtZsFFprI
	 ElvMy/4DYpIGG/IB63jQz/NmYg/P8NCxiIles83ZsnK3bILshOZla/I798k0CjQewE3jC
	 jHlLmQIYtwHf9Xjo8Md9CfaePqjmbbz0NCY4lriZAVJj7OzADpPrkSYltehh0A9PMBWtw
	 OK4GWe7oj6ZusDRvFfCsherSnR6ij84/58lYHyJx6UgNZk5zvjDZfbuVDhPeW0kbJoIUg
	 ywRMHyVlBws9Ef3aD9PDXJRdrrTO9ZIwiFnF5+AOKtXRu/wlAwfkO67La3QalTDjE7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815617;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Tu7LUcio2mrWvfhPQBBp0CeP/0CH76GkIkgj4/oSQM=;
	b=2dGN7XExNsJ15GXB3h5dsfNDskpVcdDQ8KFcJgEseD8DUxYpBMdPDjaBMnSgHarxo80k
	 vrgfHDPtsoVqSo8gDiajVRIi5S/SEexnjnMlwQyZBDHcMk+hq6YmIpmdZQpsyKcaPICRr
	 sba38421rCggtAGioab0XDbv8R/XD7q7b014s9JBVAjOn1YBmwFahIjDNSj47L8D0MX5f
	 zM7tAAJIYy6V4HYfeINXcTGX1sLPdoxs3FwA3wH+Nm+OVjVyRh/7f5RoAZg2WUtH2wNOr
	 Jcp9qSxJo+nLDCB1mj4W7SZFmUFBInk5ojhUcoiIva99aIZp3lS1h+mnlWYPfrtsriA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhboeq5n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0118606A334;
	Mon, 21 Dec 2026 01:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhboeq5n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815616;
	b=OBJfNy4EAdn8p/A32YsuFzwc1BvAOln3hmZh5mTGLPQTGm+xlwV5dn1JTbY0ON9wUtS2
	 ZbxuSDzlaAnVuwqpRqVazEqkOFF3XAEVWQ0yDSUzd51VVdTPbKzfIq7jbAEiqeZ7+j3US
	 pfi9djm6u1kV+LMFZS2Dg9TgCgYcm5N/h9QimcWq1lkcTJ2M1qbIiBV724q4UGMKzS06C
	 Cks7WP73izb8zx7EvVCn1xwCKi0kPXMi7gQS0cdpWGcTry0V4WC0CVPCdIQ6xkQFUdnSY
	 WgdXIYod9qJE/pE5HbCuWCq9izht0DEmXlGzCpwRoTnRzNJ8uAG2LPY5e9Od4MMuWkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Tu7LUcio2mrWvfhPQBBp0CeP/0CH76GkIkgj4/oSQM=;
	b=FDTAqbpgseU5xm/JbJF5OynzocmLKJa9eML1vmwDAzbm2xVIPMXVfs814SoHP6f9MJKV
	 viGnNA1ObbZOn9K6NtIYw19UQUEsTvSGhHQbJe4iNSTEGRCze7jKfLrRJqFnA7ZeE6Ohp
	 KMLpjfeI71Q7ZdhjzPEfYJ+NqJhKwNczGLWhgwar5Zm9mEJMESz7KF5rx1jCEdRyAXBjh
	 GVjjzjFzgIrtgAIeAFwdyd/Mb70r/5Fl42VJ66fxsi6s0SD/QS7R0gR5rVoGKZ3RmNyOl
	 YnMIPSYcuvVWhSkgXkYIEZft3MjU42BEjuQwPoasNBBp47q7NYWVrOfQZfZxMk272iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47F361F000DA;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815616;
	bh=6Tu7LUcio2mrWvfhPQBBp0CeP/0CH76GkIkgj4/oSQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nhboeq5n9tNZL8EJ+/Ck8sCoV3XsplvO07uGyJEKrY0ymgqMAO/ONR9T5ln0e9nuC
	 IcTgOLN9SpNRhVifLHdYCjCLVfD0ldzzZ4DY51uyLj1CiSoAEd/UzMBayOaCCU3APY
	 t27Y4fpsX7bAPJsWokEehWrrYfxHxT8d3+x7UIGrhNqvv+LrFOtXEOuhHS6H/arHbX
	 /ImpJHqcPf/Zc9qzYdArdRlQwDh8NhvgWkVm23iaIN5F2HrAUYvkDNQ+GAM+UX2IJy
	 R1GmuMEvRVzW4HqV8FWy/ZgU85scCrM9oJpPl9NtWBeHraku3biOzVyrzYWLW/dm5x
	 k90znq4hVYvZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 93A9B55EA9;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:28 +0900
Subject: [PATCH v36 07/16] virtio_ring: allow bidirectional DMA for
 writable buffers
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-7-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=5202;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=diJvZqdbxv9Bk9AF/7hwSKWTl+VMEJdm/GgZm4GXZKU=;
 b=m07nQKpfG1EqKWBUY4lChwh8O7H8Tb15IUHMh2shPfzmBXEZux99S1jmVh7XRTd9wzPv8W0Uw
 N2QI7gGPUrADAXFiS75a01hZfJi4pPnsveIPuMSeFPb6/RSsmRgRo8K
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A driver may initialize a response buffer before handing it to the
device. DMA_FROM_DEVICE mappings need not preserve those writes. Let
the driver select bidirectional mapping on an unused queue and use the
same direction for unmap on both ring formats. Keep descriptor
permissions and caller-owned premapped mappings unchanged.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 drivers/virtio/virtio_ring.c | 34 ++++++++++++++++++++++++++++------
 include/linux/virtio.h       |  2 ++
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index ab7f38fd05b0a5d3224caabb56f8977c34f383c3..dec07d732dbbc39add2467b81edb840a4022183f 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -194,6 +194,7 @@ struct vring_virtqueue {
 
 	/* Is DMA API used? */
 	bool use_map_api;
+	bool inbuf_bidirectional;
 
 	/* Can we use weak barriers? */
 	bool weak_barriers;
@@ -330,6 +331,25 @@ static void vring_free(struct virtqueue *_vq);
 
 #define to_vvq(_vq) container_of_const(_vq, struct vring_virtqueue, vq)
 
+static enum dma_data_direction vring_inbuf_dir(const struct vring_virtqueue *vq)
+{
+	return vq->inbuf_bidirectional ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE;
+}
+
+/**
+ * virtqueue_set_inbuf_bidirectional - preserve CPU writes to device-writable buffers
+ * @vq: newly created queue, before publishing any descriptors
+ *
+ * Use the same direction on map and unmap. Descriptor permissions do not
+ * change. Callers using premapped buffers still own their DMA mappings.
+ */
+void virtqueue_set_inbuf_bidirectional(struct virtqueue *vq)
+{
+	if (WARN_ON_ONCE(vq->num_free != virtqueue_get_vring_size(vq)))
+		return;
+	to_vvq(vq)->inbuf_bidirectional = to_vvq(vq)->use_map_api;
+}
+EXPORT_SYMBOL_GPL(virtqueue_set_inbuf_bidirectional);
 
 static inline bool virtqueue_is_packed(const struct vring_virtqueue *vq)
 {
@@ -588,7 +608,7 @@ static unsigned int vring_unmap_one_split(const struct vring_virtqueue *vq,
 				   extra->addr,
 				   extra->len,
 				   (flags & VRING_DESC_F_WRITE) ?
-				   DMA_FROM_DEVICE : DMA_TO_DEVICE,
+				   vring_inbuf_dir(vq) : DMA_TO_DEVICE,
 				   0);
 
 out:
@@ -751,7 +771,7 @@ static inline int virtqueue_add_split(struct vring_virtqueue *vq,
 			if (++sg_count != total_sg)
 				flags |= VRING_DESC_F_NEXT;
 
-			if (vring_map_one_sg(vq, sg, DMA_FROM_DEVICE, &addr, &len,
+			if (vring_map_one_sg(vq, sg, vring_inbuf_dir(vq), &addr, &len,
 					     premapped, attr))
 				goto unmap_release;
 
@@ -1374,6 +1394,7 @@ static struct virtqueue *__vring_new_virtqueue_split(unsigned int index,
 #endif
 	vq->map = map;
 	vq->use_map_api = vring_use_map_api(vdev);
+	vq->inbuf_bidirectional = false;
 
 	vq->indirect = virtio_has_feature(vdev, VIRTIO_RING_F_INDIRECT_DESC) &&
 		!context;
@@ -1498,7 +1519,7 @@ static void vring_unmap_extra_packed(const struct vring_virtqueue *vq,
 	virtqueue_unmap_page_attrs(&vq->vq,
 				   extra->addr, extra->len,
 				   (flags & VRING_DESC_F_WRITE) ?
-				   DMA_FROM_DEVICE : DMA_TO_DEVICE,
+				   vring_inbuf_dir(vq) : DMA_TO_DEVICE,
 				   0);
 }
 
@@ -1567,7 +1588,7 @@ static int virtqueue_add_indirect_packed(struct vring_virtqueue *vq,
 	for (n = 0; n < out_sgs + in_sgs; n++) {
 		for (sg = sgs[n]; sg; sg = sg_next(sg)) {
 			if (vring_map_one_sg(vq, sg, n < out_sgs ?
-					     DMA_TO_DEVICE : DMA_FROM_DEVICE,
+					     DMA_TO_DEVICE : vring_inbuf_dir(vq),
 					     &addr, &len, premapped, attr))
 				goto unmap_release;
 
@@ -1736,7 +1757,7 @@ static inline int virtqueue_add_packed(struct vring_virtqueue *vq,
 			dma_addr_t addr;
 
 			if (vring_map_one_sg(vq, sg, n < out_sgs ?
-					     DMA_TO_DEVICE : DMA_FROM_DEVICE,
+					     DMA_TO_DEVICE : vring_inbuf_dir(vq),
 					     &addr, &len, premapped, attr))
 				goto unmap_release;
 
@@ -1912,7 +1933,7 @@ static inline int virtqueue_add_packed_in_order(struct vring_virtqueue *vq,
 				flags |= cpu_to_le16(VRING_DESC_F_WRITE);
 
 			if (vring_map_one_sg(vq, sg, n < out_sgs ?
-					     DMA_TO_DEVICE : DMA_FROM_DEVICE,
+					     DMA_TO_DEVICE : vring_inbuf_dir(vq),
 					     &addr, &len, premapped, attr))
 				goto unmap_release;
 
@@ -2629,6 +2650,7 @@ static struct virtqueue *__vring_new_virtqueue_packed(unsigned int index,
 #endif
 	vq->map = map;
 	vq->use_map_api = vring_use_map_api(vdev);
+	vq->inbuf_bidirectional = false;
 
 	vq->indirect = virtio_has_feature(vdev, VIRTIO_RING_F_INDIRECT_DESC) &&
 		!context;
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cfd01104a59d4cbca3c8d17a23fd1747f..02214ea7902a1adf5cd8cd39bf9b955143347466 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -91,6 +91,8 @@ int virtqueue_add_sgs(struct virtqueue *vq,
 		      void *data,
 		      gfp_t gfp);
 
+void virtqueue_set_inbuf_bidirectional(struct virtqueue *vq);
+
 struct device *virtqueue_dma_dev(struct virtqueue *vq);
 
 bool virtqueue_kick(struct virtqueue *vq);

-- 
Git-157)


