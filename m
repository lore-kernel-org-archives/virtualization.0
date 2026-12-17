Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524531;
	b=PIPK/GwV8ExOcfEXQ1gRUvxOaWS1wClYbOpoZxpOmgX0hQRLWV15RROLgpDAgIGQp143
	 jSIqulm2d8iZjSO7bTPi1thdPS+O3xBg4s8bytH2WajZTygWOkfcsgmwIzU1zOe3ZQ+6H
	 xaGUzGwBN19m6Vn7pKbs3tPay0kHx2ZKXyMSyEceUHJf7jWox+4mnwzTX8PjV9kC0tYNH
	 +FXa+NODsyIcLEM4djQsz3BogHxMb6ifmVR7RvMkmgNm+3FynJgLQwDfCXp6O5TOFmzeo
	 eh5naVbZSf4iBZRngfOenmfaWFBKUOD84Z0FkiAMy/1Of/Xamt6Klkcqac1gDHVTQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2iVOygqW7TRgBoDpBVR/NEt+/hpO4UVn5p9hN5EAYEc=;
	b=NKXqPtx/bH5hhfpOXA7XV1sHt1RJNFRKfvQXCzusSAUYn13PROMY9YvA9s1ugmtGBl3k
	 sHErXdSSakLwmr5AaCBiSrqRUE+a6z6DhurqymTCvY27KLiP0ybTpRJhpDldvCrURMnxI
	 umu2W3VVv2tHnhIADUrt4/8fz3fZsTmU22sBrfXoXXdoEMfLhI4spxml7WreiTrF4+bcB
	 ueQH6mo6zv8gK18V0/rpxVVjMod3B+HIedpaOLzERqJiKdoXyAi+bAmFJg/txdxTF+cBB
	 ZNYUxJBYD5VjtEOGBZjR/AO95fqNeqE8rXnAgxQpbA/0tCM072sY4G+1hrifcG89sYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=cIvEfm5I;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8223A606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8223A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=cIvEfm5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524531; x=1829060531;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2iVOygqW7TRgBoDpBVR/NEt+/hpO4UVn5p9hN5EAYEc=;
  b=cIvEfm5IltQdDGtx30InqAio4b+vCnwzn/w2mM8r5vIC2wefHGN0MC0Q
   N+xhbP5QnO+ujWGNW8ifEPR9SG6obj/qEY5WAuRocXgctUz3mbn/Qe5np
   8+ntDcaF27fORrFu2ydgNH3NzDQiIcl+xGDJXwON/NjKWXEDqrzHGE1K7
   Mpum5cV2En7ow6RakKhvUWaIej8x4eIk8DUIY1JPdGILou73mcJI/nAKw
   BbTAFkPKXssTr81XjJKQrVIJa4ma7rovBS4cnknnseF9OnKq14OcsSyd5
   GDSV5ZrVUBa0EJtrq6S80GgPEqzUojAvKS1VpqDZGhOyMwVLbDfMgFYeG
   w==;
X-CSE-ConnectionGUID: WHUv+QIFQXyc9Jr7rWqSGw==
X-CSE-MsgGUID: ATjeVjx/T0K6c6n8vtyMVQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37123589"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:22:08 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:25199]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 7481ac28-36c1-4a54-94f7-b4fda5e95b12; Thu, 17 Dec 2026 16:22:08 +0000 (UTC)
X-Farcaster-Flow-ID: 7481ac28-36c1-4a54-94f7-b4fda5e95b12
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:06 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:04 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, Parav Pandit
	<parav@nvidia.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 02/14] virtio_ring: remove the unused map sync API
Date: Thu, 17 Dec 2026 16:19:12 +0000
Message-ID: <20261217161924.1174113-3-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

virtqueue_map_need_sync(), virtqueue_map_sync_single_range_for_cpu() and
virtqueue_map_sync_single_range_for_device() are exported, but no driver
in the tree calls them. They are the only path into the sync members of
struct virtio_map_ops, so whoever implements that struct next has to
decide what those members do with no caller to learn it from.

Remove the three functions, their prototypes and their exports, and the
DMA sync shims that the virtio userspace harness kept for them. With
this, virtio_ring no longer exports a way to sync a mapping.

Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: Kiro:claude-opus-5 checkpatch
Signed-off-by: Alexander Graf <graf@amazon.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/virtio/virtio_ring.c     | 89 --------------------------------
 include/linux/virtio.h           |  8 ---
 tools/virtio/linux/dma-mapping.h |  7 ---
 3 files changed, 104 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index ab7f38fd05b0..4b1757900c57 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -3946,94 +3946,5 @@ int virtqueue_map_mapping_error(const struct virtqueue *_vq, dma_addr_t addr)
 }
 EXPORT_SYMBOL_GPL(virtqueue_map_mapping_error);
 
-/**
- * virtqueue_map_need_sync - check a dma address needs sync
- * @_vq: the struct virtqueue we're talking about.
- * @addr: DMA address
- *
- * Check if the dma address mapped by the virtqueue_map_* APIs needs to be
- * synchronized
- *
- * return bool
- */
-bool virtqueue_map_need_sync(const struct virtqueue *_vq, dma_addr_t addr)
-{
-	const struct vring_virtqueue *vq = to_vvq(_vq);
-	struct virtio_device *vdev = _vq->vdev;
-
-	if (!vq->use_map_api)
-		return false;
-
-	if (vdev->map)
-		return vdev->map->need_sync(vq->map, addr);
-	else
-		return dma_need_sync(vring_dma_dev(vq), addr);
-}
-EXPORT_SYMBOL_GPL(virtqueue_map_need_sync);
-
-/**
- * virtqueue_map_sync_single_range_for_cpu - map sync for cpu
- * @_vq: the struct virtqueue we're talking about.
- * @addr: DMA address
- * @offset: DMA address offset
- * @size: buf size for sync
- * @dir: DMA direction
- *
- * Before calling this function, use virtqueue_map_need_sync() to confirm that
- * the DMA address really needs to be synchronized
- *
- */
-void virtqueue_map_sync_single_range_for_cpu(const struct virtqueue *_vq,
-					     dma_addr_t addr,
-					     unsigned long offset, size_t size,
-					     enum dma_data_direction dir)
-{
-	const struct vring_virtqueue *vq = to_vvq(_vq);
-	struct virtio_device *vdev = _vq->vdev;
-
-	if (!vq->use_map_api)
-		return;
-
-	if (vdev->map)
-		vdev->map->sync_single_for_cpu(vq->map,
-					       addr + offset, size, dir);
-	else
-		dma_sync_single_range_for_cpu(vring_dma_dev(vq),
-					      addr, offset, size, dir);
-}
-EXPORT_SYMBOL_GPL(virtqueue_map_sync_single_range_for_cpu);
-
-/**
- * virtqueue_map_sync_single_range_for_device - map sync for device
- * @_vq: the struct virtqueue we're talking about.
- * @addr: DMA address
- * @offset: DMA address offset
- * @size: buf size for sync
- * @dir: DMA direction
- *
- * Before calling this function, use virtqueue_map_need_sync() to confirm that
- * the DMA address really needs to be synchronized
- */
-void virtqueue_map_sync_single_range_for_device(const struct virtqueue *_vq,
-						dma_addr_t addr,
-						unsigned long offset, size_t size,
-						enum dma_data_direction dir)
-{
-	const struct vring_virtqueue *vq = to_vvq(_vq);
-	struct virtio_device *vdev = _vq->vdev;
-
-	if (!vq->use_map_api)
-		return;
-
-	if (vdev->map)
-		vdev->map->sync_single_for_device(vq->map,
-						  addr + offset,
-						  size, dir);
-	else
-		dma_sync_single_range_for_device(vring_dma_dev(vq), addr,
-						 offset, size, dir);
-}
-EXPORT_SYMBOL_GPL(virtqueue_map_sync_single_range_for_device);
-
 MODULE_DESCRIPTION("Virtio ring implementation");
 MODULE_LICENSE("GPL");
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cfd01..6c9987d5a363 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -313,14 +313,6 @@ void virtqueue_unmap_single_attrs(const struct virtqueue *_vq, dma_addr_t addr,
 				      unsigned long attrs);
 int virtqueue_map_mapping_error(const struct virtqueue *_vq, dma_addr_t addr);
 
-bool virtqueue_map_need_sync(const struct virtqueue *_vq, dma_addr_t addr);
-void virtqueue_map_sync_single_range_for_cpu(const struct virtqueue *_vq, dma_addr_t addr,
-					     unsigned long offset, size_t size,
-					     enum dma_data_direction dir);
-void virtqueue_map_sync_single_range_for_device(const struct virtqueue *_vq, dma_addr_t addr,
-						unsigned long offset, size_t size,
-						enum dma_data_direction dir);
-
 #ifdef CONFIG_VIRTIO_DEBUG
 void virtio_debug_device_init(struct virtio_device *dev);
 void virtio_debug_device_exit(struct virtio_device *dev);
diff --git a/tools/virtio/linux/dma-mapping.h b/tools/virtio/linux/dma-mapping.h
index b9fc5e8338e3..eae160ce7142 100644
--- a/tools/virtio/linux/dma-mapping.h
+++ b/tools/virtio/linux/dma-mapping.h
@@ -36,16 +36,9 @@ enum dma_data_direction {
 
 #define sg_dma_address(sg) (0)
 #define sg_dma_len(sg) (0)
-#define dma_need_sync(v, a) (0)
 #define dma_unmap_single_attrs(d, a, s, r, t) do { \
 	(void)(d); (void)(a); (void)(s); (void)(r); (void)(t); \
 } while (0)
-#define dma_sync_single_range_for_cpu(d, a, o, s, r) do { \
-	(void)(d); (void)(a); (void)(o); (void)(s); (void)(r); \
-} while (0)
-#define dma_sync_single_range_for_device(d, a, o, s, r) do { \
-	(void)(d); (void)(a); (void)(o); (void)(s); (void)(r); \
-} while (0)
 #define dma_max_mapping_size(...) SIZE_MAX
 
 /*
-- 
2.50.1

