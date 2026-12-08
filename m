Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748921;
	b=XdZ+BrQdOF2ecksw7Q3P27USrNHKM3iLVb1tA2Ka/F31lLdknk/3AMaJlK0/7jLHs8da
	 Om7VavHeeL7rdXSKXoHpuKgmFX+LgQ0+EE0HI9In64+kRLpGZDqSJ/ssRTeH2SvMMS0Xq
	 6hOLiHoXomEvdl0E78WZ29iuTD9cc1E6KvG46/RJoyFq8WKhv1GdCN3El5+dBrxBH/e+H
	 qH/7naKsi3Duc5YUBU93EZgsNxfvQd/Ly6kNINfkLYiJ2N9XZfNXlOSFBzyGjw3BTZ+MB
	 aGfNd2hf5g3rdVlXJ/W2Yu6yaAo+GqKWeAlY7Og4UiBVTD/fqI+ik/J9sizzwXdwNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
	b=TwlZOx6ewjKuC2IrTfDjddZsm+jZASDKX20zf4m4F6YqLnrxm/jab7C5ZaBS3Xt3t8Em
	 bqqrlVfXq+TTlE4141qfKWfcX5ltnIBRahwXYgB54V/RWkBf0NlOhIirK+VE6HIiLRMyl
	 VomN4waDP0l7vKUrfikMo1DzJmyVrKIqUXaAol/4jIsmXIECm93G/cc3EFGXzhwlZslzL
	 80SgEo40ZOs5vSP0pQwaE9M6ICwrbLP7vbvEX9YT19eimgRwVe+iXqYXuI3L5MZb/39JY
	 cTIhuedWkVPh8LGN12vVaRzK3BC7uTQadHSECtv140IR0pbhcNoHHm3DUUfgh2BgmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smrsZJ+l;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C22606A333
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 16:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C22606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smrsZJ+l
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2913641a91.2
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 08:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796748921; x=1797353721; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
        b=smrsZJ+lcYjmHMkROWCL+LlvE+odtKKZU6DyIiRvhqJxmyBZCoknugD1isi+H3ScTC
         3/h3xUWGgv8wT7htNRiWC7SdN+f6rA760/ifTrFaL934n7RNmqjLks+4cF+i28mdzos4
         Xz4On+9pqQjF6UGaCntzRedxkUqJnxQkcZc8H+or3c7jiDUhVG/3RvLU5NVGrqnBfesz
         p60dL8yQtQ35AmgckGnmWwRiiAinNZukDEWeqIAfAsoLl/Aj+uIXZBqNnKde4NejVwJN
         jrOZEyZSKCl8JuaN/pCGqitw2Tbsu5JqqpN8loR4Q+RO6JrwrkCWIbMkjoXqnBUGGZgn
         eW7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748921; x=1797353721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
        b=FxTKrlvMOe361Dp+w8wy1gqGDk7gWITWcLvZBCWdu+rYKR6r6OOjqI+88vCnIagCIh
         d+3pMUI90QSLNaH1KLxZlZSKgPHLjQoy9lLs8evhmJRDHCf+HY46194Q7xQIMK6scQsa
         Scrc1v7bT7+sGmyBw18MxNMMpP6PICBW8/GuQyH7qIaeltX8Qfa8eBMi2YlkM7NYS1yl
         Er5RFMAzHXXBu3+YpVpniKK1Ila10tzl8IDcwVcI1gUoXS0KP5Zq7JOS+oavYER3P1vX
         AA1vFNXJulf1FV8It70NdnFYs4MCDd4COoLPj9G1VmFGh65YtFaL9XWW79+n58MxOF9u
         Ss/Q==
X-Forwarded-Encrypted: i=1; AL+hErGUxAAROiw2iLtrgGOGGWjyGdhbDnVcb7gTGmK9lyJdYqmdtIw0v5ll2Mcyq9PBsARpZhsR8v2OSpy0oqjXTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQ31wTd4SlujcoGOb3HyOW8af+6FnD/d8CoOHDq+tm7n641SuH
	paypu2Vk+bKJZJZovJO+OFRlpABt3zY4hsxazq+39+dvQGSDjwdF9r1TqtAGQ+iS
X-Gm-Gg: AZFdTZfka8LfL1GXhWGhtUcdzGLAZRNeir5YaMCx0bIImbATKQr5I/CCsdxId4/PwNr
	eyczgRZESVBJxWdjKSAM/NexSqhB7Rrx5e3y25VSGnDRCAY5Gyavq8q1CT3csmpSTqhfLaqL37P
	FUkcfNVabs8YgayL3hMQoqokMMDD69hwQt6qAmpf1yg7JWhj4/v82D+3MZYOALj9/UhEgfZ2VVt
	0Hxv8Ir+2vaiBmmLRs3xX8NEZrfngUwMe1oV4gWF90vJmoZFc/UmXqqU+JJ5+7lpobksma7gSYH
	RHNYxW7S9eM4CkrZsCYNkdAwuEAuxyqjxKBF4mSiWuyOXcvyZKRsZwWQjPeADwhpRxEweBlFh1p
	KHFIQfli4S0JwOn1sMYrP4pgoBzc/hgO6C8mxkpxrI7BkHzbHCZu+V7eiRYtLhWVKQocPscQHfh
	JnY0I/7mqIwRYzX/Mf+NmEdREeRMmEE2qZErjy4cKrq1veosIo2GZ5mYqSJ04+OY3JjmqEfCLXL
	rhnKn/2u/5K64PvU944VzYJ518agSS+2eatD2eRSBEENf21e0SZFNFhLEXkBSfGj2133de43eUl
	OyBZ+61keDy4eSlpCsRkdKQpr3NA03e/lKIQVHs0QknuuZ2pm+sxua8=
X-Received: by 2002:a17:90b:3a05:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b86f35a6f1mr162732a91.12.1796748920594;
        Tue, 08 Dec 2026 08:55:20 -0800 (PST)
Received: from localhost.localdomain ([58.230.132.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm7373712a12.26.2026.12.08.08.55.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:55:19 -0800 (PST)
From: annie <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hyokyung Kim <pulpannie@gmail.com>
Subject: [PATCH] virtio-pci: validate admin virtqueue range
Date: Wed,  9 Dec 2026 01:55:11 +0900
Message-ID: <20261208165511.16525-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.50.1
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
virtqueues are created. Also reject an admin queue that aliases a
regular queue after the regular queue setup loop, so a changing
device-provided num_queues value cannot reintroduce the overlap.

Fixes: af22bbe1f4a5 ("virtio: create admin queues alongside other virtqueues")
Signed-off-by: Hyokyung Kim <pulpannie@gmail.com>
---
 drivers/virtio/virtio_pci_common.c | 14 ++++++++++++++
 drivers/virtio/virtio_pci_modern.c |  9 +++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3..11f4f9ee9 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -444,6 +444,13 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 
 	if (!avq_num)
 		return 0;
+	if (avq->vq_index < queue_idx) {
+		dev_err(&vdev->dev,
+			"admin virtqueue %u aliases regular virtqueue\n",
+			avq->vq_index);
+		err = -EINVAL;
+		goto error_find;
+	}
 	sprintf(avq->name, "avq.%u", avq->vq_index);
 	vq = vp_find_one_vq_msix(vdev, avq->vq_index, vp_modern_avq_done,
 				 avq->name, false, true, &allocated_vectors,
@@ -506,6 +513,13 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 
 	if (!avq_num)
 		return 0;
+	if (avq->vq_index < queue_idx) {
+		dev_err(&vdev->dev,
+			"admin virtqueue %u aliases regular virtqueue\n",
+			avq->vq_index);
+		err = -EINVAL;
+		goto out_del_vqs;
+	}
 	sprintf(avq->name, "avq.%u", avq->vq_index);
 	vq = vp_setup_vq(vdev, avq->vq_index, vp_modern_avq_done, avq->name,
 			 false, VIRTIO_MSI_NO_VECTOR,
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df02..0cfe8c281 100644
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
2.53.0

