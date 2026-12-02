Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174066;
	b=z28ajhFuowUcNQe7Bir4haFm2ZV+hWsFC8SxQNNvavAV6u4HpTYvfqKvbuTduu5ayaDu
	 1HDRlWusbek7kdKVMc9RZMbLbdJ3y5yuZGtllojMIP78bMc6OA3MXOB4Uzic2dq137dfy
	 +JZpxh5ubDW6K0QDNL7f8xZH/8GZ+tGyxPOs6oDYcRdPbBw1xW1fpwPjCrN13Ui7UuI5q
	 Cor6hRGMaHRvp3Piclsx3fFwal/AP6y687AIkfkPY8Ws6h06NuDburiAFC8VLs5vcGqGY
	 jG/Rfio24URKAx0VQoX5Q7eFIpzQ7HTUrKTZOYjNWQTY8/6MTP4dLYnupd3p3O3jNjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
	b=2E/YHsYGbKbH9DFTWyUyCvZMc2OlSBBgYdvXeLNSoOlTvZiVhRqN6h26DH32Uj41F5kb
	 TvJOowBtDdcHJj20ISEwvNrwzTfxsR8Y4C+HRQTLTxp9Vbe9xrlC7L0TgLD31PAuaIV60
	 6MTlGw0iLC6U8D8XyylVOjNPB3DR1a9uNRf/47GdcNDloj/ENu3tRyxrMuODCzFZiRl7q
	 +K9EKCcODyKjdenx614/22eQQD/sQqngbLQ+haTk2SJHCIbYFs2m9CqVwYU7eCWhBXqyp
	 MvvgOrDZhNBlX8MCxRrLIfW24gTFqFLxVhfgvP8a2muhqPrNClxZZGyZ23XrRrIvALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM7CR8xT;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF386606A322
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF386606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM7CR8xT
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so6636114a91.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 17:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174065; x=1796778865; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
        b=kM7CR8xTRQ0FH02BXdvIGGoLBf0Dpy0Pqxo4t/3ycS1aTYEBhoklcRyiGIakZcPSfA
         vstbYW1aIFJgmIZxPhmLGZP3IiSwsJZDIC3J5eX1bhwr9GmhRplsv9E8FDcQxrcQ5p3Y
         9VtQ3mLmrLJCD+vP0cKK5+BuegKNoCIH+ZD8aYH+VeoJ4jqvpstB1/WeM88RTS17NcAJ
         m0AJ93MX/i3m69u8MrHpFatZOCKCg3OWF9WNM4Ydv1C4GlcbJL0uFWNNxA0Ubbff6z/Z
         aqlo0FaBjtE6C6ZlWztWBUKDyImOfoszkAhx2kDe1P/RSuPdizlBDyW01F1eLocALKGw
         8tYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174065; x=1796778865;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
        b=O4GaquRWsu30rWjtgOKafCCRhZk2FioBSEps1MYSkRwc3wTLpr0G7dc2y9yYNPgntk
         fbU+ayzwjkyGI2NOjcpvGNS0zWZCLq4Cn81nlhfFfKw0b6tF7jsFGhitdZ8EBkzc+XZV
         YAnEByQ7kNuQILPpTbmg3F7KoEYd2pU+B1oxWtfBuBsFx3mmcx1F+BoB2oJ0Szj87whT
         O5D8MNnzixl4TqybJXcvmAu7ihM9pEHFmm6QhmlIoK1TDDQcGCw04dbjBA3ElmqZWWST
         Uf1r3BWSbhdAibRhw/niVaWFfglBe+FfsvAAXQE66L3s9IwSgfXrVDA5TPn6e5E46Ugk
         IzsA==
X-Forwarded-Encrypted: i=1; AL+hErFSzJzA0O+Lrl5i4ZKU3zyEo48eT++uaeXtooQkANVHO0m88tQ4iH3G2w1nSvXxTa+FrosZvcfYjJLjCdpWnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/CpOcnUwtzYNQSRwAuCsKU7jRA93Hm2cUG+px5g2yTpLHpI6cy
	9YwWXd1iGNcigzW/vCGmGSX6pZnDKvJ7tJ6YzMknIvqIou15feuONgAJ
X-Gm-Gg: AZFdTZf8u9iROzYQDrGCOa0siF304QKjPFt5fqSiiCHVvJulo7GOVcd/UQcCCxY2opS
	zXRHyxCJPhBtwIi2kkhVWLMi/YyOZZwBzAmvJLtdtsBkICmYskAOtpH3ZmtVFK4jSOvcOOtljT3
	M5iR7vJz3A8J12Rp6NoeA3jwBViPcWIXe8P90JkOaAzLrEBspk5TA1Ifvev0fmiujLQ717EYVgE
	Ub2KXGG0PG65rM3LbagMBGPJaM7vHwXgznoGS4YtGLQDk9FhouL8AKwso6TbqHDfjZa5QMBLz3p
	KOxg/mzx2PXgAx8amlCwR0Sg6LcFW0HGFgAjHsKz6oM0Onpt0oUDjt5j7azgnGN29v7qdM2CP0c
	KkW3G0idzgx9nyJZksBztFvVO2m4qgwoxjYbOiOIEs9TqyCC4zcmbZtMSjYmA+TrEFufPTxE8/0
	tplJ4khBLU1kvuDAd6fiL4/UpgEr4KCnTmqL2ie1cbR+o9sQES6LEHYoWyqbxNdhgC7s1EkBnCc
	87UHi2H3APUqqfZFMoLf+7DOyRPXS6r2iYZIwgT7lpfvC73fnFQhe6Dpr7Onv6Y+p8eliSyqvZz
	cLOH6zKu79Mi/WWJ4kdAGxfEuc5mldvOUy4cieXbn9XzCl5NcEzyzFZ+oIvJ3WEtRF2v+1neJpR
	hXWvkk4erRATfd9eKucef2w==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr37471902a91.56.1796174065040;
        Tue, 01 Dec 2026 17:14:25 -0800 (PST)
Received: from O1PCCC03033100.cn.corp.seagroup.com ([143.92.127.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm64249991a91.5.2026.12.01.17.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:14:24 -0800 (PST)
From: chenglong ma <longpareto@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] vduse: reject imports backed by VDUSE domain files
Date: Wed,  2 Dec 2026 09:14:16 +0800
Message-ID: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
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

vduse_domain_set_map() rejects the target domain's own file by comparing
file pointers. Sashiko pointed out that once VDUSE domain mappings can
be imported through vhost-vdpa, this check would allow one domain to
take a reference to another domain's file. Two domains could then keep
each other's files alive.

All VDUSE domain files use the same file operations. Compare the file
operations at import time to reject any VDUSE domain file before taking
a reference.

Link: https://lore.kernel.org/r/sashiko-outbox-234880@kernel.org
Signed-off-by: chenglong ma <longpareto@gmail.com>
---
Changes since v3:
- Split the import check into its own patch as Lorenzo requested.
  Apply it before removing VM_IO in patch 2/2.
v3: https://lore.kernel.org/r/20261130095135.862-1-longpareto@gmail.com

QEMU testing of v3 on v7.4-rc2 rejected imports of both the target
domain's file and another domain's file. An ordinary memfd mapping
imported and shared data successfully.

Codex helped split v3 and draft the commit messages for this series.

 drivers/vdpa/vdpa_user/iova_domain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 28a977248a0d..9955d66d9e83 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
 	     map = vhost_iotlb_itree_next(map, start, last)) {
 		map_file = (struct vdpa_map_file *)map->opaque;
-		if (!map_file || map_file->file == domain->file) {
+		if (!map_file || map_file->file->f_op == domain->file->f_op) {
 			ret = -EINVAL;
 			goto err;
 		}

base-commit: 44293796526f4343639f87b2acc53811c78b5d54
-- 
2.45.2.windows.1

