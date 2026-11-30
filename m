Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001838;
	b=Yc7RVEvmUITmmT9JIE+L8mIJkUF0C4hUFOm7e7dj1yMEsIYYZ6S5Wd38YYA3IwxADcXV
	 ZNjG0lfdGDUw599dZ4nyRmEKBVoOavoBVDLYwwlMNMAvROv7hyLTrBsYrt6/y2ZP23/Ry
	 YdajfidpNYI81nm97tjLzSPvix9ks1acjxnKscsZnqjoRaI5O7tCjKWHOykC6UIm7Ae7Z
	 1sSMIQCQkOVzysnhBqC8N1tdeV2tz/iWyAAMW60YMwxbEyZqFxDTb1uxRo4AIz2j611LK
	 SkJN3g6UgF74YTiuw11abDx7oR8m/N7k3Dvw2BckYqUoSW4kFFO0INY7CnvjeQQHPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
	b=Rw8izvhEmnuLOBgxct70fjnRV3bX1eUKVNsM46+uBMsFuortA/LiTV9BcTcC2rMCp2Mo
	 A2NmZU5S52LWvOnvEbPAmTLhnD2bsf6uauoCLYYcTZl89Tux+lqDpq6cZlH3CDrLbXIsc
	 oGC97WvcBEZO1nW97xshFVwW6GHyL7zZjPI+ziTQlG6AJnjNEcpOGsylfOfvF1ItGhmWH
	 61qH2Qv1DH8lqit7y9DzSfxVOc16fY1J2Isj+ASnts0VaXU3IqE3WzcsBG5pPwOwFuAaA
	 87oN3oCyu5tADsibVINJ/GAWp2ylC/8oVtarYHzIRim2k4JKVECyDIZozq3b0Z9gVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jOAzq6CN;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C56606A33B
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 01:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C56606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jOAzq6CN
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7877030a12.0
        for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 17:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001837; x=1796606637; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=jOAzq6CNahI33a2igXlAnTPQRR89Z2bnDnt9wIOszpXtti9yl7RGJjSpMNocoYB9bQ
         fiToT4/oCSpa7gTRbkqY65RrvsetVK35xt+YKaIgoaTTkwVfs3B8Jb+4GCu3cYUnvCat
         j/db0zMa76hWjH5Z6AoX7RYyUo28Nr1OS46m5rFDNrg63+zrxDEYJohIAgYX/LLashQx
         3EI3U/jafOWIUpOF+SatBtOI/bUIdNgh2lDAiYgj/6ujUQ5jzGzgI5PkudPa2DpCNnRT
         u0nGPdpmrdWPtMaRpTil54GhvoHFRWpLYb3v6vFmoMwcsUd70BBH9aGr7tFZy2poI/7z
         pJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001837; x=1796606637;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=BwBABFRCkiUCHEQRWpQ47hvSYzzCLkbLzYzdqoqXUKX8uaXG/PIriyVFXV4wxe74Gm
         T7oi0muuMaer9WrPvrw0a2iKoj6DPoZhMyDQ0DcHu60lRBq/cTxkDMkwuM3jWGfTAiLI
         6qrUWbtlb0bomoRPt1NKXguH7Al/l961bJAOZyzlbIzsqLbXmG3lkpKo+/FiYnuiNLB+
         tjVm5VNAw/6/9U61Lsr2AwNW1ImKK/fl1TqXHtVqrHjNKxAINYg4dixVfCUpUnxsIiKc
         pFUG0iglkKsFgyV8PsV3fWyyhpggUpvyV84Xxx7CmJ4aiYlpZNWkoX4ul10RuVxSlgie
         xhrA==
X-Forwarded-Encrypted: i=1; AL+hErENfSp0t9GKtJ4C3u70MwhpmcyHj2Pe6vx5TtJCj1hr6tYiwo4b8RWt7bPcLmRnAGZ8FRdCGxgJkdDe3UoTCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Dv7/Qfma5wFKX9mi/CP1I3hc3uwl2lfetIImuF6AaJ2wkIaCX
	woeJnE7cpLKUHZ1cO6Sfn0CRJJAG+VYeQ2LEIsHE+NG07ytzw0N9jBi5MYfxxdf9XxO4gsi8ADq
	gZJ3Q0sucvyl+BeFv7OQdRJTMWA==
X-Received: from pjzt15.prod.google.com ([2002:a17:90b:58f:b0:3b4:2ee8:7fa7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr29702469a91.23.1796001837275;
 Sun, 29 Nov 2026 17:23:57 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:50 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-2-souravpanda@google.com>
Subject: [RFC PATCH 1/5] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.56.1.839.g22a8290db9-goog

