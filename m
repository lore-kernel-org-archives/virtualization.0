Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644308;
	b=yTAI1+R95Y5R5JRqOI2uqqYPzvvs+TUJ+uw7hbzX7knjv2eXj0d0JgQwV2DCttiyoUin
	 9cGhm13PEVgxzUzjdlvlPp1IO07bF0NbsZsUn62LwAN2fdscp68sfMyDK25QYmtueE0tL
	 MI4w53wyan71e55cNQsc+RcRBS7+rP/R5Rg/HqMAz8/eUt6HEUoh+TJvemsAIdANTgfl/
	 pYfMTojNejVXbU1TNdM9ctXvrnBY9OGIjyBIuECWZ2lTNEQJy4wamGcmM71MvqHv56eRU
	 Vb/MozIFXGKfICohOJHCRWnb2+h4tRxSRVt8HwjXY4dodttAOStBjm3eYRqrt4X3Yrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644308;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5m7DkM6o/9SIDSpGf85mwHPJ5cTQxTVJ5d6M5cUWpM=;
	b=kX81IghfyvKiOBe3g8qG1vAsc+n67teLDL/yC2Ew9wG9vOslr7WWFpG2jcHOy78ppiX9
	 eWBAIErlOoXpb2cKbMx71csJq8qtYOOkA1UVw9/NehyZ5OxdIaqk5M+UPkxFS3TH6MbmB
	 AL3DpQkhuYpBYRohImqrjE1nHjbphehZts3wG4oFHlXllZGXvqrGFndKQWxUyesY1izkD
	 PFfq0Qbse8sy7F4M2ozdeht+ybcVbhOD9Sv7OKcs3fqH1GwjjCMnqR8S1Idt46d8RrRcp
	 d3yPs1T1rSO+l84tbB6pmC09iIJWMsk7V/U5l4sjkyjd/385DhpEUnodc0JjtI7+qhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ58cpO2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E56F606A31D;
	Mon,  7 Dec 2026 11:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ58cpO2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796644308;
	b=mIpIMDWdzLDEasUELAfZ/clnunUJKNcWcwW8API6bu2AwfZlktLcXslcfIlOVk31btLN
	 ce9zA3GoFX7ZF1wY1pYfu7REzLsah/y4H9HJFvH0ydNSMOKyDfNBKNJJwHjohusiVDPVK
	 BLnh3+JKvT8ugxEXK5eHxgaQjCLTArto649ntlYjhyrACtQ/iGIMzjD3CTRDZ5gePg1EL
	 DFS5ciCpV/NSVLo43QbMl94fhhZOejvJU1ECFtYmtXoDspS0/OVG2e7YWguMTx3Rrlhn6
	 rbWw5xPVPpP8a1agKHHcqIhwstX87Zvi+vbZxCXAbbM34L+EQfpj+PlIm8jCdodrUFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644308;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5m7DkM6o/9SIDSpGf85mwHPJ5cTQxTVJ5d6M5cUWpM=;
	b=y8YpEdt9jYONYzq4WWHbLXZbI+Nx+4FuEaLU3j3y1HPyBlnZykhQLLfK1JiHghk1x480
	 ztczId5HbU99sjSi5ZMiVeyNV11Yub5RlVPx3njm7o0jnRD6eM+CXgX73Zj3MAg2y3ZB/
	 h9GjioqiCpXgPtUXncdhsQvrBUT5bmExDdnmtFM8kGu98D+RGEUGviQJx9CWOwo2wnLz/
	 YQJFYDGUM64FL8AleT5TspnpB5r5Tivhcy5sYntoRm5HxOEiUjRUJwDTzxgfAR8XPH3Cn
	 2bf08NiU/8Q5qd2pkSbIepikl0x63Lly0zrtDh2BniUcTFUGupgxsR0Rm3sSWCbWDzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E604B1F00936;
	Mon,  7 Dec 2026 11:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644308;
	bh=z5m7DkM6o/9SIDSpGf85mwHPJ5cTQxTVJ5d6M5cUWpM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iZ58cpO2Pu8zl12NirYtnHKSh6GLNu8YsjH19pm9/H8fvT3qS9KHmm8NYuZK0rFGo
	 jN4py1CY8/J7/CAhi5jAzFigAPrREX51Jb1ddODuwiCjwt4DF0vgRh1xxup+370ozX
	 ORFTlQ4mOA72m4xRG6aso7qDZpyrxvVQ4lKmKfm7KbauwvM2aaJpLj07peVWokCj3R
	 CiUX397nhnsPeOUK/TFiNNiLIrkbDD1kJAPY4SGAmB6L/QHSFsIfLZLZj7zeZu9/8S
	 By9ptDdq13LCqfx5T2UmJ1f/5BG4gbySNTtRQgS9qZB0H2/klgGzKfWGK7Z2pzf17y
	 iRaGrZTuQ1X2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76B7A50C82;
	Mon,  7 Dec 2026 11:51:47 +0000 (UTC)
From: lixianming via B4 Relay <devnull+lixianming.19951001.bytedance.com@kernel.org>
Date: Mon, 07 Dec 2026 19:51:39 +0800
Subject: [PATCH] vduse: Roll back partial bounce mappings on allocation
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
Message-Id: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
X-B4-Tracking: v=1; b=H4sIAMqdFmsC/yWMWw7CIBBFt9LMt5OUNtroVowfPAZBCRheIWm6d
 0E/z32cHRJFSwlu0w6Rqk02+A7sNIE03D8JreoMy7xc2DJvWFVJhCIULwljcE5w+cYzJ8X1Kjb
 NrtC/n0jatp/3/vhzKuJFMg/ZWAg+NJF7aUZUTUgZnfWloaeWcfRwHF8andzsoQAAAA==
X-Change-ID: 20261207-vduse-bounce-rollback-5aedaf3b7f19
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com, xieyongji@bytedance.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 zhangtianci.1997@bytedance.com, 
 lixianming <lixianming.19951001@bytedance.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644306; l=2592;
 i=lixianming.19951001@bytedance.com; s=vduse-b4;
 h=from:subject:message-id;
 bh=FEwNh1OTDGZsG/g8AnaUe7cfqzTVkJqe+Lk5J7/TT2k=;
 b=SuFh/d4fMFD00yyZMjflqG734EsxubFyv7XMs9N8RpqR9HyhmkIfjF6+/j6i5KAovy5SQsPVT
 9NMNuvL1wqGDA/iASniv52ld3DF2rSHG9IJsO8O+0Qh+r9/zZ7uCqmj
X-Developer-Key: i=lixianming.19951001@bytedance.com; a=ed25519;
 pk=ne6n3n46ZykOkCn0cwAjdILh+xAH3iUfqS3LxrHcs7k=
X-Endpoint-Received: by B4 Relay for
 lixianming.19951001@bytedance.com/vduse-b4 with auth_id=1777
X-Original-From: lixianming <lixianming.19951001@bytedance.com>
Reply-To: lixianming.19951001@bytedance.com
Content-Transfer-Encoding: 7bit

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
Signed-off-by: lixianming <lixianming.19951001@bytedance.com>
---
Validation covered clean application to d849109353ab and a W=1 build
of drivers/vdpa/vdpa_user/iova_domain.o.
---
 drivers/vdpa/vdpa_user/iova_domain.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 8acd0672f..cb5d56d48 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -110,11 +110,15 @@ void vduse_domain_clear_map(struct vduse_iova_domain *domain,
 	spin_unlock(&domain->iotlb_lock);
 }
 
+static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *domain,
+					   u64 iova, u64 size);
+
 static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 					 u64 iova, u64 size, u64 paddr)
 {
 	struct vduse_bounce_map *map, *head_map;
 	struct page *tmp_page;
+	u64 start = iova;
 	u64 last = iova + size - 1;
 
 	while (iova <= last) {
@@ -136,7 +140,7 @@ static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 			if (!head_map->bounce_page) {
 				tmp_page = alloc_page(GFP_ATOMIC | __GFP_ZERO);
 				if (!tmp_page)
-					return -ENOMEM;
+					goto err_unmap;
 				if (cmpxchg(&head_map->bounce_page, NULL, tmp_page))
 					__free_page(tmp_page);
 			}
@@ -147,6 +151,11 @@ static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain,
 		iova += BOUNCE_MAP_SIZE;
 	}
 	return 0;
+
+err_unmap:
+	if (iova != start)
+		vduse_domain_unmap_bounce_page(domain, start, iova - start);
+	return -ENOMEM;
 }
 
 static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *domain,

---
base-commit: d849109353abbc32a3a10bbe65678b8f878fc099
change-id: 20261207-vduse-bounce-rollback-5aedaf3b7f19

Best regards,
--  
lixianming <lixianming.19951001@bytedance.com>


