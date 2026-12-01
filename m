Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106353;
	b=DSOWMHX+FAXt0AWICP8r7QABkmRpkvSxX2bVs/7bejyWXfCtx9OGO+xqg/AnUGyJTi7s
	 9tTITA6A3EyQHAHmkp89W/0d5xKX75FNRll3risF227akGsa/omm6lUQplBmtTSIcN1S2
	 trS5nVE5quPK2CKV6Sa0PHn+mPuHFDabVZ8AZPyECnlw2Tbw3AjBL09VHrQMtvPBaEJbK
	 M52Qk32xORgaufU8RznUfsS5V3kwm/e4GHjdibnrn25nHbopsUDI363pBwTIbkkgIxnNW
	 yK0nHYdG6txY6lwqe8jdW3IuFlO9tEG3hpUrMjoyAyZIHuhozPyhpxLz4dHo6dB7cUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106353;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tIr9RYUt5520QZ097ezDQDJwJZ2dnGI7w26gZ95pPx4=;
	b=PTva33CvAJXdLyDmsk8nT2xXkAgU5Qh+fEJyy7voxEwF5b8vOEMWVf0hNU1UvJmAlDrJ
	 TiHWgy3FyPan99GsNqIfwhgFf0Ec/GtdoBsjlIPPKL7T4KzpaRbuFVO2xjTX62sLO1eZy
	 43WFgKc7mVkuj7HvBVkm1PlGv/pyjpxBYuO86LI87NF89Dpo+c3xOtQqvilwJfuMuUzW8
	 PxcnAFC+Z3GCe/xur1XACmgamcxsWmlzVZkwjMA7vpNCUUbJXQxwp4PU93/b2HPXpqEdd
	 nAt2oTKIyg8lizV5g2/MLytm+XQOCQ3T8OxAo+L1C3oiyQ+hJ4fOF5kZ8I/WtqE0iYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E734D606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 06:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E734D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 05420302ed5011f19a56ed5b684f684d-20261201
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_LANG
	HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN
	HR_SJ_WS, HR_TO_ADR_NAME, HR_TO_COUNT, HR_TO_NO_NAME, IP_TRUSTED
	SRC_TRUSTED, SA_EXISTED, SN_UNTRUSTED, SN_LOWREP, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:90127d53-efa2-4b8e-a5d0-747dbf5ce437,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:90127d53-efa2-4b8e-a5d0-747dbf5ce437,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:1f9ac8f1c37c2b24efe9586e748c137c,BulkI
	D:261201142541ZG5HZRK4,BulkQuantity:0,SF:10|40|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:5,IP:-2|1,URL:0,File:nil,RT:nil,Bulk:nil,QS:n
	il,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC
	:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_IBB
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 05420302ed5011f19a56ed5b684f684d-20261201
X-User: leixiang@kylinos.cn
Received: from ninol [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <leixiang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1651229805; Tue, 01 Dec 2026 14:25:36 +0800
From: Xiang Lei <leixiang@kylinos.cn>
To: 
Cc: Xiang Lei <leixiang@kylinos.cn>,
	stable@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Xie Yongji <xieyongji@bytedance.com>,
	"chenglong.ma" <longpareto@gmail.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	John Garry <john.garry@linux.dev>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <jroedel@suse.de>,
	virtualization@lists.linux.dev
Subject: [PATCH] vduse: allocate anon inode file after domain initialization
Date: Tue,  1 Dec 2026 14:25:02 +0800
Message-ID: <20261201062510.75707-1-leixiang@kylinos.cn>
X-Mailer: git-send-email 2.53.0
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

vduse_domain_create() creates the anon-inode file before initializing
stream_iovad and consistent_iovad. If rcache initialization fails, the
error path calls fput(file) and frees domain synchronously, while the
deferred __fput() later runs vduse_domain_release() on the freed domain,
causing a use-after-free and double-free.

Move anon_inode_getfile() after both IOVA domains are initialized so
failures clean up synchronously without calling fput().

Fixes: 32e92d9f6f87 ("iommu/iova: Separate out rcache init")
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Lei <leixiang@kylinos.cn>
---
 drivers/vdpa/vdpa_user/iova_domain.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 28a977248a0d..f3f12a0b875f 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -659,12 +659,6 @@ vduse_domain_create(unsigned long iova_limit, size_t bounce_size)
 		map = &domain->bounce_maps[pfn];
 		map->orig_phys = INVALID_PHYS_ADDR;
 	}
-	file = anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
-				domain, O_RDWR);
-	if (IS_ERR(file))
-		goto err_file;
-
-	domain->file = file;
 	rwlock_init(&domain->bounce_lock);
 	spin_lock_init(&domain->iotlb_lock);
 	init_iova_domain(&domain->stream_iovad,
@@ -678,12 +672,19 @@ vduse_domain_create(unsigned long iova_limit, size_t bounce_size)
 	if (ret)
 		goto err_iovad_consistent;
 
+	file = anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
+				  domain, O_RDWR);
+	if (IS_ERR(file))
+		goto err_file;
+
+	domain->file = file;
+
 	return domain;
+err_file:
+	put_iova_domain(&domain->consistent_iovad);
 err_iovad_consistent:
 	put_iova_domain(&domain->stream_iovad);
 err_iovad_stream:
-	fput(file);
-err_file:
 	vfree(domain->bounce_maps);
 err_map:
 	vhost_iotlb_free(domain->iotlb);
-- 
2.53.0

