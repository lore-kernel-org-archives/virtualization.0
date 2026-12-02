Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174128;
	b=1NhWyTfwuzwjVgTJ91tioi7l1se8CcuW/z3THE2qr9qbEZDWOVqVStDhlW7wbEpnEHf+
	 bihYh0kezDY9vk0d/bOQwoDotcIyrM8gxNOhyZp8mGondeIDs7heqLy9ETdma0TA2uI4o
	 lzfz/rVV5jafxCOkwQWRv4GMBX7F8ycGDX8uXlmbTsxntPNEPzNugeb8eiMlE5sSqc/s0
	 1M2HSMvdoNI3DtP/bpbGE3pkQKHw+QBiuqK60cSjpV8Lq4gnzrQcj1w8l2S85QSjNlp1J
	 XCltIADfFU0+/riyh+xTu8w7TN+/yJ5PTZlf2+M+sNaFFaXQFK+sLXs6tgMoGt8BXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
	b=00SnGVUWFEn+dcu+PQInnolY28Cp/jeXLxhlg90kTilip2r9L09G5/LAXPllE3NdurtP
	 9yd30MVxVCFsTvB0UlkWpYEfHPBiHOhdfEcgx7qvg/X1AtXKvDEV/O0BrddhDXyInVOvs
	 4vDw1z2M+XuUk6wbEgcrCkwzLSkDXJPIMKYg5RVzaVecAx+jWmuAZmZQ9zEhhlZek+PVs
	 0W/BuDZt561J71iJlqE8g7HsHq3qh0ttE79vEg1N8Qc4FwLw0rVrPTbPdfNFxwfchE2Pm
	 Oxg2Q4J4q/ZTKIyI1wX6s3o8NUrez+CmT9YQQoTU12XRQhKfb4/cW5Wt41vtoT26LPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdZArIYf;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C5606A325
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdZArIYf
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03920c477so103583325ad.2
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 17:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174127; x=1796778927; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
        b=rdZArIYfoGjSKjNF7nT2m/eSNorF6Zg5e/Offn0poIXrDggfMePBJYGl9Xq52dCXiG
         cXjNiWiIVzA1jVPhaNrRRT9y5nQ+HtzA/ztbhSncNw7T+3UifVtWcBWus3wCErkhd1Cm
         rv6A3YS0kOJEhqaW11w6xGCZYEDLPajwlTX6gE7TpoO29FaFpCiqkKTsXhWjJX1yFsm/
         qH7EntdX5KtZihFctM7a/epzn2T8EX45p2WLbIvBOPJtX505zi6QnbwwGmc3uqvGq3xa
         QImWOkaz76nWASsmwX0HpScWGmytqx7LLBWgCbO/+wC10k+zh6u6mseEtHNuv6pVzGNj
         srqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174127; x=1796778927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
        b=eQywz7JyqH6AiPuA0OaZcAQmcH3OYsrWake0aOFNN9RW6RXJp6jOEM8hes2eEakdJv
         airETK5u+2I0qjS7xxBWv68V5eH/qXKZiorjEaqFl6L0jg8P6gYrTQg9pP2mW0HayWky
         Leec0drDCPao1T3PjGFlssI2B8xFuyrO3zSRGr5kNRi1oDhcybYfB6e6plHWP6wqZF0V
         JDLdm61fHMvybnscU2It9XH3DcJrfeGl5lX2x9nZnkzz4MkgWwcI91gBtg2kz8LaUWf1
         w44E+W6YtWwu7zhPwISKnNfZfD18M+ZSYnzt8IEoij2KjhOpUvP5osjhnl7F9CmdLUYi
         GrGw==
X-Forwarded-Encrypted: i=1; AL+hErFl0h3CTQYB9g9ynkct2Ir5qaG4S+M/IpHHL4/a+AUL4ysXsQnhOpAvMGZ6RizehDMUn4hLQT7oXMl/lA2Wsw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9TlfKFI5hj0xylWF1PGeGbQb8rMWq5gnH77HK9KqSPaHGEgStg
	520wBxtWykU61noBuiqD11MXahoBHnxbx8akK5qGbHgb2Y/ds9Ai3WpZ/rRhIG8m
X-Gm-Gg: AZFdTZeTAQx/PvsdmJ5Xw/xtbPWOjvKKa+X95UcZypQI20cmQVsI0OOEecOXiCe56I6
	c2FBV4oW8LJvdX60PnKyX/9rVtq7w96d43qtB+QVpJgNlykgML2GHLS32GuTj8761bWcSyo1G6v
	fb9kHM7/jwJ0jn0RCOAxGHf4hGbbndj+z9gavndmIXKMKtFMUTQdynaTTvTq8kzAdviyDme5Gy4
	o/9YH/gz+McZbDt/s9g9NxAgohEgp1KTBrO2eyXHT91qCNyWKufeGKFHLTfq5jif3pW/2MuWsDG
	5U/BJp9t021Pq3tDCpwV8chUhI6L/flzWMAPrzgn6hKiZ+W+Wdl8SP5AnTGj0TFCrZ9Qc1ucez4
	6fRnSgAPlXcqAQcIRqwXbgdEnHYwTM5A2pDXOYa032HLAYbBdmTvbHxMnLxAW07t3ZCcf2gvlrV
	i0Kj+MSZLhw86h4z0/ibyacqcIbpilVKt5+3YzV8bqiPQvdWkGEt9sI6LGi4IB4LK4AKV86eelS
	cLbb+u9bm0BtJF7WYqyel74I5swSCbg9DcWkW6wnqfzL765RRn56ChTyOpmuMgNFJ3ySydGA2l9
	9E1XCrKSZMMp6kbQ9LPmqtlkKkvrNJvlpz1DQJ/ZWY6dLuZ4RSjVpLBkt0lQCh1EWkuVRfRieT3
	f
X-Received: by 2002:a17:902:f54c:b0:2ed:146c:cbb2 with SMTP id d9443c01a7336-2f03f0fcd67mr409393145ad.21.1796174127012;
        Tue, 01 Dec 2026 17:15:27 -0800 (PST)
Received: from O1PCCC03033100.cn.corp.seagroup.com ([143.92.127.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0f5a31dcasm94132015ad.66.2026.12.01.17.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:15:26 -0800 (PST)
From: chenglong ma <longpareto@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] vduse: don't set VM_IO on the domain file mapping
Date: Wed,  2 Dec 2026 09:15:18 +0800
Message-ID: <388b521bc7ce839edcabc01c0998fee0711e6e17.1796141756.git.longpareto@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
References: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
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

Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
fault path") set VM_IO on the domain file mapping so that
vhost_vdpa_va_map() would skip it.

Commit 99fd6bf43d5d ("mm/vma: enforce that mm-managed mappings may not
set VMA_IO_BIT") disallows VM_IO on mappings managed by the MM. On
v7.4-rc2, mmap() on the VDUSE domain file triggers WARN_ON_ONCE() and
returns -EINVAL, so VDUSE userspace cannot access the mapping.

Drop VM_IO to restore mmap(). This relies on "vduse: reject imports
backed by VDUSE domain files" to keep VDUSE domain files out of imported
mappings. The coherent page fault handler checks that each entry is
backed by the faulting domain's own file.

Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
Cc: <stable@vger.kernel.org> # requires "vduse: reject imports backed by VDUSE domain files"
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: chenglong ma <longpareto@gmail.com>
---
Changes since v3:
- Keep the VM_IO change on its own and restore Lorenzo's Reviewed-by.
  Together, patches 1/2 and 2/2 produce the same code as v3.
v3: https://lore.kernel.org/r/20261130095135.862-1-longpareto@gmail.com
v2: https://lore.kernel.org/r/20261126062915.209-1-longpareto@gmail.com

Please consider this mmap() regression fix for the 7.4 cycle.

Stable backported bb2e6f166547 in v7.3.5 (4c8fdb725614) and
v6.18.64 (1b46b4182d3d). Please apply patch 1/2 first when
backporting this fix.

With the combined changes, QEMU testing of v3 on v7.4-rc2 confirmed
that mmap() succeeded and a coherent vring page could be faulted in.

 drivers/vdpa/vdpa_user/iova_domain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 9955d66d9e83..8acd0672fd30 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 
-- 
2.45.2.windows.1

