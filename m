Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534671;
	b=RVGPJstMx+qvsfZ0jfjYDUI/gKvomrovR41TL1Hvd4pbiHU5seJipJoU5tdSPQ9nJDkr
	 dq7cgRH7FjJF9BUWUnM/Cmm0nFTEg+Uq5VIjZcYJBuviM8pIHVrRgRg01VJ3b2GlDmNlJ
	 rvDvemHAyz7ymInA4NSxCfoLymXJpCa8uw8kB24raPF2u5efwanBj6hTdErbmHHdhI9qR
	 sSZZgTXoGNpUt+bk+HtmMbr4PWlWUQKUe0GZp7e8TweufO4CDvIzcmogzc9VeCDJ/du25
	 bY4LXkJeb4EP6lEspB2QMYYI6dlt4xheQHZaSaZghoSANd27ke8jfCQjATKs+udBRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
	b=vyh8nqk4dItKV2N88hYEhBDBgJ+ulzVrX3o1t1JgDO/ez9YYsx5NilvuaVFPg4xq2Hgz
	 Zb9qUTz9MxC3wjrvrVCQXQWS4L8wcevRxKMvgsqx9Kd66ngJulP6dPNLFPYJGCnvqmZ3m
	 HrpMi6mqJ7oVDyGVydtDb5yDTM4UQPAWzQgEgzuvMQAtvdmjVVJAPeVDgRkphfKHBQPlF
	 oPuaVxobpEGqtcafVIsiX4gWh0Vt7R49p0cFNyoya/vM8D9z+YZ4hZF/b3Su8XRGIbtse
	 CDvMukScW9Tz0ohGSHBJbVXAt690MU1cD3CWWJyXNIjwX/Lu8AOOFRYBOq8TTIYgBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gx5nGcLv;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7B5606A32C
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 19:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gx5nGcLv
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d26ccbdso13359591cf.0
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 11:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534670; x=1798139470; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=gx5nGcLvN1JtfS9XAPiHKGzVljxpPttzCuHnWTIscynhJ7RZgwvQ4Kl6z0Z848saAH
         HU9ZmAwzc62t3wc50cwK4JBjOJC8PvDqrAIvz5tV6hGHXnu6LdLmM1faKVbGtESI9Aoy
         sZaHsWtlqqgtnVnb1iLv19OU15aFs8ZQ83Cg0+VUxAqYksv/wazpdrNRS59Zrt5t4DwO
         X4FK5y7U5Lkj0JuTzUJZ/vm1gy+x97OscvLqKmzrKZGgLuZQ8ipKLWdvrzDLH2vOU5So
         KS3tEwpmHFngvyIO5PkstYqByPkXk2ZN8c3iMuBsKX9eSm4K0moot/tWHoNviXd/Szn8
         QxRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534670; x=1798139470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=Nnk7/2CV3YLnLd2GW1M//JQiB5RfJl/zTZul6a5fX+GgbYbpNm5Pk4BlHeRAtzeNq3
         U1ssy7ZTXX98kzPTCyr+t9QA/lOGkACCE1z4qOUIq3UdHRxH+zoNzbFjwHUnhXMh3SwB
         PeiJBp1UwxGR1jKuFw+j5ISGHmxNLw42T/FFYT1/3CSGsKXWVNIysO4a3n8P2dahtZBj
         vh6e8FBfAy92maRnBeEnmeuVOPjg1SYf+cmVsa3cVmLIAVQnVWYc10DHwKVdXExcOED/
         zuPSHFgcgnQPZwv2P+3OtEcMYt1IsNn/Jx6vb8zKBoVFZRg/cGSmL0fjudufoWS7VXjy
         Ufxg==
X-Forwarded-Encrypted: i=1; AL+hErFotZZljrIeBNu60otAPgkyitg1HrPSkRGN+fz0GQ+CrHijXKk/ekGfPMUw6mkSvpeu9wFhBSjs6C+Iw2FabQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGoEIiicqCT6W6nR4WmyvLCgX/m+JTbtYco1i4/bs5iZWUD9LE1
	IV5xYBDRsGGOOuzAYPu+yOG3YtZxS16PBGx/y7WzsWbZud0ZVZCnBGfj
X-Gm-Gg: AZFdTZcIpUMGR5TkfzrE4/m21GLvoXgmbDa+k8CzSN4fqcNpUe45Ov0kgZtD6d9YuxZ
	zFCC7ewBMvHEgCJwE0q98mD2J78cyNsDUlx1e1t63KjHVxGcmU+YMnFiit6FSSbnPlKM7PbSL/2
	SVfFiYZhYxAEOj424Oh7aTVkuS1SYuRvm/OjnpmJj07kVCTnH6CJGG9zbj3yIVsabiCtU4//BJL
	NLJJsJyU36be/2Ossreh8aOyn4LC+Jad4SIBg6BRYDOPJNWoDPaV7oAEjWyVgp/sDWfyeHd4N3G
	SEyzf8/6i0BoWcUczlkSGnxSozCfrltlAvZtpdhoGwiq94onJexOmR5ZBN3B08epiiPseNns+sL
	vjJ5AkJDcuykV25idA81Tx1yvIyaOEyHKuhVwF4AE2FDToof2cvhkal81gzi2Hg33KUMnAyDGsq
	r/VMpI5rm0U3Rcb21BAA/UpUCjL/it20/7kESaeNvVV8G86R0XaHwYxWVkImCAwQ7aZ5i5gPCox
	UYwinkeEg+VjqnneYVpePTZtsZy47iw7pPVcHaD2zHWgnsoAhAfRa/JqUiATqzV6c673dybSgOP
	CfA/Y8zSqGr6aeEAdm9QV07McB4H2vXlsjb8cAYgFPOHS+SyMHgnaTaYJj2xDqEdtdQgWN93uco
	k9Kn1UI/RtYB4QBNT++ABRIHBKQ==
X-Received: by 2002:a05:622a:452:b0:536:72b4:b84a with SMTP id d75a77b69052e-56050a34fe9mr45828761cf.42.1797534669661;
        Thu, 17 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm51741381cf.12.2026.12.17.11.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Date: Thu, 17 Dec 2026 22:11:06 +0300
Message-ID: <20261217191106.18-1-ndokutovich@gmail.com>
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

vhost_vdpa_va_map() computes the file offset of a mapped virtual address
as:

    offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;

The shift is performed in unsigned long before being widened to u64
when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
at or above 4 GiB therefore produces a truncated map_file->offset.
VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
mapping backing an IOVA; the caller can therefore access the wrong part
of the file.

Cast vma->vm_pgoff to u64 before shifting.

Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/vhost/vdpa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ac67e7eef7b1..ab35a3330bbb 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 			ret = -ENOMEM;
 			break;
 		}
-		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
+		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
+			 (uaddr - vma->vm_start);
 		map_file->offset = offset;
 		map_file->file = get_file(vma->vm_file);
 		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
-- 
2.43.0

