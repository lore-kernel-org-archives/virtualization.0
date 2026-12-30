Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593918;
	b=n9k+VvoeZR5P4wh99zV9WN6px1fV/X1c59YzRe4Kg+wEBEYf55qN1ruNPI+8zlfMM/A2
	 DGcclft5fflDvQqxZTp7NkAqlSZe61btfc4Kl9QJdFtd1qqMIUV3mamyVfyiWa9Wbp5gL
	 WTFeYQE/61CeNSIIZWfSvFoRvdu6v/l2I/BGL+hv2fmE4jjQFlTMXpJ2pFfCz26E3fNsS
	 83rhZNcjb/C2kdxarw62qW5cn/Pb/BbO5/pWMM53tLcb0OYTJBSHDPdnIGQhhjGbmnwwT
	 vAGEpCO0TE/xbH/H4GL50nNk17zT1Dfq8A+5cSLDyMc9pAfJfJNYYAp9tk+UnuxFWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593918;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=yvoLcs2pqlnOk/NasK/73p2PocM/rXZfQO/mkqWjmzI=;
	b=b5/HPZq7U/ci1Em7a9XqRslIscRnKhlkWJWMvs4EyxZlzEnES25VtXX44hlZdrekfgwY
	 3Da1Njp+7B34z+Pg5XULr7SG+8LAht3BddyZtc2AGW0M3G7OkMKTP0Kz9mJa6B3gdU9Zl
	 tDJI/b5cqHELAarEnTvD4QWaJlJjs7JTvA+FV5fqsTttL8k5/iqlzRzlcHJwFidDXERMF
	 QPxYuVqywmFxz9/mNCgKHFwPm25ZC526ZJcd3pzuFny6TKS2WdSWNSix+VqmBppeKPWi/
	 Lh5hxYfXPahNQmU3Z4/P68eNshEbln5IKQnU32MY7dpUcdjlsaOV4JPrR0GdqbFt2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=EdkSXKPc;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id F0EA3606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 01:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=EdkSXKPc
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, David Hildenbrand
	<david@kernel.org>, Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] virtio_balloon: free returned hint pages outside the spinlock
Date: Wed, 30 Dec 2026 09:25:07 +0800
Message-ID: <20261230012507.2370-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc9.internal.baidu.com (172.31.50.19) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798593917;
	bh=yvoLcs2pqlnOk/NasK/73p2PocM/rXZfQO/mkqWjmzI=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=EdkSXKPcG6VA8ADahWy1jzhayTgcH7Yz6kiBbXfz5aBoKNGIfx1lp56rL+ZoSHnxZ
	 dg8Fj/lDWxtYdEy/bCUv+2T1p5QV45HjHKHjBenSBXDnDzLvOOX+Lb3UI71Aq7rqEj
	 ucj+fCBGFsHUeB7kAralNVg9hLDSUEEDLiFE+D8/Cq2ioPmtrk3Gj0NltkVSem2B9s
	 pbKDO7Ng60TpUwYiPB/y8ZaKyPDdNB685rZQRWZCk80p4tepG2dCYw5q9mGrGrlEyb
	 NNOkBeFPHsE9WX06DCPU906rT1jzJPiKIouMyofMu3LBlmW0hk3PptmK2GG72pg5Z+
	 1FrcYk1+ULzAg==

From: Li RongQing <lirongqing@baidu.com>

return_free_pages_to_mm() splices pages off vb->free_page_list and
calls __free_pages(page, MAX_PAGE_ORDER) for each of them while
holding free_page_list_lock with interrupts disabled.

Returning an order-MAX_PAGE_ORDER block to the buddy allocator takes
zone->lock and does buddy list and pageblock bookkeeping and merging,
so the IRQ-off window grows with the number of pages handed back.  The
shrinker can ask for many pages at once from direct reclaim, and
device removal passes ULONG_MAX.

Move the pages to a local list while holding the lock, drop the lock,
and only then free them.  List ownership and the num_free_page_blocks
accounting still change under the same lock, so the shared list is
never visible in an intermediate state; the pages just become visible
to the allocator a few instructions later.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/virtio/virtio_balloon.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index 432274d..2d87fc5 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -512,6 +512,7 @@ static unsigned long return_free_pages_to_mm(struct virtio_balloon *vb,
 {
 	unsigned long num_returned = 0;
 	struct page *page, *next;
+	LIST_HEAD(pages);
 
 	if (unlikely(!num_to_return))
 		return 0;
@@ -519,14 +520,18 @@ static unsigned long return_free_pages_to_mm(struct virtio_balloon *vb,
 	spin_lock_irq(&vb->free_page_list_lock);
 
 	list_for_each_entry_safe(page, next, &vb->free_page_list, lru) {
-		list_del(&page->lru);
-		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
+		list_move(&page->lru, &pages);
 		if (++num_returned == num_to_return)
 			break;
 	}
 	vb->num_free_page_blocks -= num_returned;
 	spin_unlock_irq(&vb->free_page_list_lock);
 
+	list_for_each_entry_safe(page, next, &pages, lru) {
+		list_del(&page->lru);
+		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
+	}
+
 	return num_returned;
 }
 
-- 
2.9.4

