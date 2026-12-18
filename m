Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584575;
	b=YYuwypPj5HNGWz/9jWTy1Fjx59+8kC6GtcUeoliBB3LVJKgI18qg1qAnb7JQFVXSaRCn
	 alIjsU5bZ6//rbVEWqzN5gNSV3ejdYJlKVIv27IQ/lWc6OMj0IhS2b1hLJPlc+DPfMlGX
	 QKVjmOB4v2UFbXI/Dqbxt/RZc+EvWn4EfkerP1rCr4csztzFLehod50ioBPGnXIV0ex8q
	 ETC5b7KR+xsN/VYaFBq/DN70r3bK8D3dsEs4wEnlEUI5PUO6UgTJergAHYVrEBvrx79+v
	 eRPqnwPZKlCnW/uCRxEng4mvAgdHNYuNTSK9DGCH/iakfS+N2lzPe3PQn/SVc0+Mjsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584575;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6ZWef1f09geKMRDXsTaBfiXSwdD9z4vN99gr/Bd+Jg=;
	b=3QRkJlZxclLJP6iZ/rJQnnjvXMI0WDv7PAoMPyRaoKm6/rU0kBEJGnq+MnFTdPdMMMYf
	 Zo6H85B/40LIHh8+hxKa16JO0ZMo/HPY/FFulUMfyoNcmyALZEnqrZbMtM94jCNcCnYy+
	 rleTexGDtXw1bbHt/XJ+M1yAjyEu4DXgv7UdfWMtUbsImWqIZLTQPGmxFmPn72RHMsPEr
	 hoLoXznDE99RfvzK2bW7ug5pkJG6eRnXdWN7RpvvWJQYK3kK2zNpBQVWYXU8of3h4IiwN
	 zoii33h+SpHx33YYpNpi0b7QBWTneirGkZQ+H44eMxN9mhvRVltk+Pd4MXJbGQj+jUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JafamE+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D88C606A32D;
	Fri, 18 Dec 2026 09:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JafamE+/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584574;
	b=v1VkvN6xFB3mEZ4pPCRT4/wQoT5/MMpnKzRBWq/QEpkPibq8C+IQzsKeeOYWooZyCpCc
	 rbCPG2j2PXakZWpu5un2MvSAG8zTr5QsDN6MVImhw+ttkfWfV6Puwv402oD0T8zjAxUWs
	 mv2lm5g2V4wQyH4jeYn0JruuI2NgNL/sHQVrkRJWITU9146/of1T/tPoS5siwx8hDF806
	 oXPhyUsCJ2QJiQe9AP27FZdRn1b7jHZi++jJRkomoWwkFaqURNr+/wMZJhNXyWkzJNrod
	 22wVf3RCwVHyhWglyRQddxS74+r5PjHb/DeUgQ6h7xXSzrWm6zHvi3etWz+OJoxHnsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584574;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6ZWef1f09geKMRDXsTaBfiXSwdD9z4vN99gr/Bd+Jg=;
	b=MP/hfgPGYEMWeCAFc+NS0AFeKKpSz00G7XtqRJu1XkKkavhyZMUt1CWb5xhX5ZbB85Rp
	 rOM6cV488SiHJpY/fweM00KKI3NiAG4aNW+DJ6tGiNj3Nxo368d2u2VlLJLzm80m16Lpw
	 SC/xrocHNNEt4b0cqgcDmjRyI5STb3bsewPqOVvuN7s3kyI92z8HflcyTdZCla8RyWzvJ
	 Bk78fX1xqJuSx/KCsRcG8ddmocRQe1cNTM9p3WDyGh9+Nz+rdNIFBU9jvce+TcQpBA1zH
	 BNdV/VaigSFYfBMLpNhKAppbfcmvj+NlE+CBpOy2wWUwsfDqzQBtdr7eqt8ZqavqE4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43E871F000D9;
	Fri, 18 Dec 2026 09:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584574;
	bh=W6ZWef1f09geKMRDXsTaBfiXSwdD9z4vN99gr/Bd+Jg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JafamE+/gcVeGn/b+PJI0weAOpopF5gzouqtPFfiN+7rjbFpSTp/FoutDqJcLnjcW
	 yr2srjOzxVP6rkTGMb4s0EEbqpzYlr63pVbiceRe9JljkAlw3Gpw8xD8CGDUONPNqG
	 8JDWgCHuW3LFOhwk0GJqypVwT0MxQwxdRhIeQ+SZ1pMWNAd1kAcXDKPV2fExRc+PCp
	 CP3sp0CCj/IsmyGe2w2KUL7gEKj4ugHYBmoX2rSLhP1Sx1WlW0n4GlVppApV3HnnyF
	 gGQXTbmjgBL0jmQvdZTybgy+kPiXg4M9O+vWXX3RyJhqektkdPxbwH9HCQ9QvG8cY4
	 STsHBDge2tb6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C489C50A14;
	Fri, 18 Dec 2026 09:02:53 +0000 (UTC)
From: lixianming via B4 Relay <devnull+lixianming.19951001.bytedance.com@kernel.org>
Date: Fri, 18 Dec 2026 17:01:45 +0800
Subject: [PATCH v2] vduse: Roll back partial bounce mappings on allocation
 failure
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
Message-Id: <20261218-vduse-bounce-rollback-v2-1-a8b6fba38669@bytedance.com>
X-B4-Tracking: v=1; b=H4sIAHn2JGsC/4WOQQ6DIBBFr9Kw7jSAUWNXvUfjAnAstBYaQKIx3
 r1gD9Dln3n/5W8koDcYyPW0EY/JBONsDvx8IkoL+0AwQ86EU94wTltIwxwQpJutQvBumqRQL6g
 FDmKsZDuyjuTux+NolsN77385zPKJKhZZIaQoGi+s0uWUtAsRJmPnBSwuEcq/cNqE6Px6DEys+
 P5tSQwYDGNTSeyopLW4yTXmeRm6KPcm/b7vXy7nBn34AAAA
X-Change-ID: 20261207-vduse-bounce-rollback-5aedaf3b7f19
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com, xieyongji@bytedance.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 zhangtianci.1997@bytedance.com, 
 lixianming <lixianming.19951001@bytedance.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584573; l=3362;
 i=lixianming.19951001@bytedance.com; s=vduse-b4;
 h=from:subject:message-id;
 bh=UO0/nY3aUvXhmPwwvQyvgKuXKGYERYzAD88ZPvni90A=;
 b=C5fuCdALkXHaM6XnGT26fas9664LPTlVP55Zh5itWg4qdH4OWFqo4mwT9PXJ8DRHUJgvZhMTX
 3BptTCaRs9lCOWmS/CkRdeV2BLcKkaLoVKRwXgFnFRsfsOsmrj4+QDM
X-Developer-Key: i=lixianming.19951001@bytedance.com; a=ed25519;
 pk=ne6n3n46ZykOkCn0cwAjdILh+xAH3iUfqS3LxrHcs7k=
X-Endpoint-Received: by B4 Relay for
 lixianming.19951001@bytedance.com/vduse-b4 with auth_id=1777
X-Original-From: lixianming <lixianming.19951001@bytedance.com>
Reply-To: lixianming.19951001@bytedance.com
Content-Transfer-Encoding: 8bit

From: lixianming <lixianming.19951001@bytedance.com>

vduse_domain_map_bounce_page() registers each bounce slot as it goes.
If a later bounce page allocation fails, the caller frees the IOVA
while the previously registered slots retain their orig_phys values.
If these entries are still present at domain release, cleanup warns
and skips their reclamation.

Unmap the registered prefix before returning -ENOMEM. Compute its
length from the starting IOVA and the slot where allocation failed.
Leave the bounce pages cached and let the caller free the IOVA.

Codex assisted with comparing the upstream error path and drafting the
rollback and commit message.

Fixes: 8c773d53fb7b ("vduse: Implement an MMU-based software IOTLB")
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: lixianming <lixianming.19951001@bytedance.com>
---
Changes in v2:
- Move vduse_domain_unmap_bounce_page() before its caller to avoid
  a forward declaration.
- Add the Acked-by from Eugenio Pérez.
- Link to v1: https://patch.msgid.link/20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com
---
 drivers/vdpa/vdpa_user/iova_domain.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 8acd0672f..3b04d6e82 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -110,11 +110,25 @@ void vduse_domain_clear_map(struct vduse_iova_domain *domain,
 	spin_unlock(&domain->iotlb_lock);
 }
 
+static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *domain,
+					   u64 iova, u64 size)
+{
+	struct vduse_bounce_map *map;
+	u64 last = iova + size - 1;
+
+	while (iova <= last) {
+		map = &domain->bounce_maps[iova >> BOUNCE_MAP_SHIFT];
+		map->orig_phys = INVALID_PHYS_ADDR;
+		iova += BOUNCE_MAP_SIZE;
+	}
+}
+
 static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 					 u64 iova, u64 size, u64 paddr)
 {
 	struct vduse_bounce_map *map, *head_map;
 	struct page *tmp_page;
+	u64 start = iova;
 	u64 last = iova + size - 1;
 
 	while (iova <= last) {
@@ -136,7 +150,7 @@ static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 			if (!head_map->bounce_page) {
 				tmp_page = alloc_page(GFP_ATOMIC | __GFP_ZERO);
 				if (!tmp_page)
-					return -ENOMEM;
+					goto err_unmap;
 				if (cmpxchg(&head_map->bounce_page, NULL, tmp_page))
 					__free_page(tmp_page);
 			}
@@ -147,19 +161,11 @@ static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 		iova += BOUNCE_MAP_SIZE;
 	}
 	return 0;
-}
-
-static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *domain,
-					   u64 iova, u64 size)
-{
-	struct vduse_bounce_map *map;
-	u64 last = iova + size - 1;
 
-	while (iova <= last) {
-		map = &domain->bounce_maps[iova >> BOUNCE_MAP_SHIFT];
-		map->orig_phys = INVALID_PHYS_ADDR;
-		iova += BOUNCE_MAP_SIZE;
-	}
+err_unmap:
+	if (iova != start)
+		vduse_domain_unmap_bounce_page(domain, start, iova - start);
+	return -ENOMEM;
 }
 
 static unsigned int offset_in_bounce_page(dma_addr_t addr)

---
base-commit: d849109353abbc32a3a10bbe65678b8f878fc099
change-id: 20261207-vduse-bounce-rollback-5aedaf3b7f19

Best regards,
--  
lixianming <lixianming.19951001@bytedance.com>


