Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428970;
	b=PgxU23r9eyVrCEqQXtQ7fyMejbwUkujUY9jZKHNorVuNQvBuAyoy9mxntD8gz6o3oSeF
	 HKr62UVFcCRHVcgM/7dot3gk2ugfJKDWr+l1faBpP2I+teBE3rmLNb51fbZcG/mWfDHnU
	 /h0k3eynykZPA1SBrcIvCkFjo574jl+7pBZpXw9t0W0YROqbnkmU+sMZz3w4cRp7n4qcr
	 C1ZHpIln8wvwPituZEiP+BmGvv4+z3HIwDg/9MbNeqGM6FLWqz50GrBoGGBJWFRJ6iWAg
	 uWybjSZRi4TvD0OY2Rw3VHmXZ96GSm+hbwUZdhlZSszpPU4bhn8ksObpyl5DvwJtvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H6vkYjUTaRZn/9PpwYDq7xDmiZ3bMwU/VloRGAW9xCg=;
	b=t4HmIusQGMgIc6Kz/XMOkMZ/UtLInwsKSeAyH6s4oa3LKts9GzQGTOZ1ISnX3dtN18Fx
	 HFJDOEECqP2CeEjaqnemHF9zCVEwjGPlXlPf6h6ZbBLL6p/b76pe8RQJGT+m0xfic6ose
	 yK2ZWMNdGWFRhhdgrqbjfCLMOb7H+kVLqciiTlRLkt3HIpTqSRht0oWnPewzVntO9BGIG
	 41cdxwaA0TVwOPJ/jjEEFQxH7+ZwgSEZ/MaDzo63qBNAv36c7ChAeZ03J9coNshERB1vd
	 TfSZhgmoJu1dKFBrYYCqYai7kc9uSrruX3U35Zmr5pSEWgjd703TLd5mZeyrjWA7gcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cipwzy8o;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C34606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 13:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cipwzy8o
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so436252eec.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 05:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428969; x=1798033769; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6vkYjUTaRZn/9PpwYDq7xDmiZ3bMwU/VloRGAW9xCg=;
        b=cipwzy8oluixeBVxp09aOZH79X0HOJv/nTJwgU7UBD1IKq0ZM7StmS2nq3Jqa+HhUb
         fpZBT1V1+whNzpVhhfC+dT1k0mbsVJZDxxwX+jn4o5Ok+DY0p/BM1Je8Wrxn0jKBiEqW
         kZoNSfAhXzcv7WCC9ZDBlIH+xVzNRLKpo9ubfUq1XPkWLmqXx//dJX4KNRBGgCjuOBDw
         HnckwnrsOJahJw81mW6Dx5dkU59KtQuvtIFmHJ23O6JepP9q/nUuAbbWkebfJ7ZSHLyv
         IAj1UWjYi1BgjoACgkaf34pn+u4SmwXyIfA7+7/x9Q8LfAvE/frg4zrfx5H0AHElsPFk
         2zsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428969; x=1798033769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6vkYjUTaRZn/9PpwYDq7xDmiZ3bMwU/VloRGAW9xCg=;
        b=U88ao57KHI6lqd3H/STymT8ziWTLWbRTMtUkTCjhOOOJDNcR0GKSEen+ftuxkAomhg
         gZJfZOra71Eg5PbFjsjPxwKBpjmoOJ+ov0sowfUdnqviozdoKenhT9WxXxg58V8sdPlV
         nRiqTB9E1VtktYJoPwFzxw4asBA5qKkAokuVGFVp/+wDfqPj74IttUMYkxJAbrjKN1ET
         F3W7RRM7mEISxbuACdkV2MOiq0UNEcsoncGYvvkb1ew1e5qZW+Xb4eDTs+2pYD4JYndm
         vPiPBT6R78hmOJZYVRiLK0dw0bd9SsyIlz6U6UOhQrGRStQIOBP2aLUUceg2Grn7Msn4
         +iRw==
X-Forwarded-Encrypted: i=1; AL+hErE2UtKhXLKoFaIHN7zw247YPD7WAJAD+MF935A+QXq5ChgS81uPqXfGZD4aszU2tDKkOwRrm055JDfw6h/mBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHbAQn4yshQIESie7P2v6A5WRHWwhaBLe8A+cOoevZEorujiKQ0
	PqbQ6JvPHEvXIok8dems03cAkyFfdL8XKC00fvTerGVXmoX8LupDqrz2
X-Gm-Gg: AZFdTZeJ+6I4MCYQnohfq3gFTiE9bxHsX7zLSAWoF52UwmonYmOF3DABHQOd/lHHCNQ
	5z44ms85mldzajSaz6n3pnJlijf55CREv4JgG0IcARl0Yvzv8NQXGMpAs+szD/ZLGOFfhb/iBQX
	5fIFdRhhjOTTq9x7WdyvgsBh38Mb56/YXd9Hv6ryENwDcNFDay1o/LHXZc6+q8HsHwp9L3Xayiy
	jSjGbgFD09DVpe/OnpgoGGV402quJ/XkRCJqdmWUPaCLcxVlyZRDdhsxLpGfqF60LfMyrrDGEl0
	XQaCwArMNIc1IPCcf/0cwpUI9KQctpXvIhBNiorlQX5BhvIBkhfnlMOQyZa+4KBagqImrOayrTe
	UjMNT3+ScJrK5P9LSsHABsNHraEvG82ZDyzW4DvYgZrsWEH5xczlpgxhxMG9xbn3UPty9IgZeXV
	HqzNap6YXBce6YsyTvNwpF8Bqc678LSgfCnQ457em09dkpJ1we/0qvzwFTf9onctPMUnjkPq0Y5
	24dx9aUM/cIF0TClN5YYxwgHsSqVFpGzDwWfeHdT+zQXViDvMvoKRp36p68VjiIcW0C5Q67vC7c
	m+eBNg2CL0mwUz0Ia45WMoyKdMNUo+goBhR4/3lbXWgpNu8+T/HyPw==
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2595275eec.25.1797428969380;
        Wed, 16 Dec 2026 05:49:29 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm1990437eec.2.2026.12.16.05.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:49:28 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Willy Tarreau <w@1wt.eu>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org
Subject: [PATCH v4] drm/qxl: validate relocation destination offsets
Date: Wed, 16 Dec 2026 21:49:23 +0800
Message-ID: <20261216134923.1030-1-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <179240154188.24976.18308245375219473922@gmail.com>
References: <179240154188.24976.18308245375219473922@gmail.com>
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

The QXL execbuffer ioctl lets userspace request relocations into a
destination buffer object at an arbitrary offset.  The offset is not
validated against the size of that object, and it is truncated before
being used, so the relocation write can escape the object.

Keep the destination offset wide and validate the complete 4- or 8-byte
write against the destination object.  QXL protocol structures are
packed, so permit unaligned fields while rejecting writes that cross the
single mapped page.  Use put_unaligned() when applying valid relocations.

For relocations targeting the command BO, validate the relative offset
against the current command before adding the release offset, and use
check_add_overflow() for that addition.  This prevents writes into the
release header or adjacent commands sharing the BO.

Finally, make the fallback mapping path treat page_offset as a byte
offset, consistently with its callers and the io-mapping path, and
propagate mapping failures.

Rejected commands free their release before a dma_fence is initialized.
Zero-initialize the release allocation as required by
dma_fence_was_initialized(), which tests a flag in the embedded fence.
Otherwise stale kmalloc contents can make the error path signal an
uninitialized fence and spin on a stale lock pointer.

OpenAI Codex was used to review the public v3 feedback and prepare the
code and changelog.  Its inputs were the v3 patch, the public review,
and the affected QXL sources.  Boundary-model tests covered object and
command ends, packed fields, and page crossings.  The patch was also
reconstructed against the downloaded base sources.

The patch passes checkpatch.pl --strict with the sign-off check excluded
and builds in a W=1 kernel.  QEMU Q35/TCG tests with one and four CPUs
bound the QXL driver and rejected four invalid relocations at object,
page, wide, and command-header boundaries without a kernel fault.  Full
details are recorded in the accompanying validation report.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
v4:
 - treat page_offset as bytes in the fallback mapping path
 - preserve valid packed, unaligned fields and reject page-straddling writes
 - validate command-relative offsets before checked offset addition
 - propagate mapping failures and unwind reserved buffer objects
 - zero-initialize releases so rejected commands cannot signal a stale fence

v3:
 - require dst_offset alignment to prevent a page-straddling write

v2:
 - use a real-name Signed-off-by
 - note that the reproducer and full report were sent on 2026-10-06

 drivers/gpu/drm/qxl/qxl_ioctl.c   | 67 ++++++++++++++++++++++++++-----
 drivers/gpu/drm/qxl/qxl_object.c  |  6 +--
 drivers/gpu/drm/qxl/qxl_object.h  |  3 +-
 drivers/gpu/drm/qxl/qxl_release.c |  2 +-
 4 files changed, 63 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_ioctl.c b/drivers/gpu/drm/qxl/qxl_ioctl.c
index 591b026..6ded25d 100644
--- a/drivers/gpu/drm/qxl/qxl_ioctl.c
+++ b/drivers/gpu/drm/qxl/qxl_ioctl.c
@@ -23,8 +23,10 @@
  *          Alon Levy
  */
 
+#include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/uaccess.h>
+#include <linux/unaligned.h>
 
 #include <drm/drm_print.h>
 
@@ -73,7 +75,7 @@ int qxl_map_ioctl(struct drm_device *dev, void *data, struct drm_file *file_priv
 struct qxl_reloc_info {
 	int type;
 	struct qxl_bo *dst_bo;
-	uint32_t dst_offset;
+	u64 dst_offset;
 	struct qxl_bo *src_bo;
 	int src_offset;
 };
@@ -83,19 +85,24 @@ struct qxl_reloc_info {
  * are on vram).
  * *(dst + dst_off) = qxl_bo_physical_address(src, src_off)
  */
-static void
+static int
 apply_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 {
 	void *reloc_page;
 
 	reloc_page = qxl_bo_kmap_atomic_page(qdev, info->dst_bo, info->dst_offset & PAGE_MASK);
-	*(uint64_t *)(reloc_page + (info->dst_offset & ~PAGE_MASK)) = qxl_bo_physical_address(qdev,
-											      info->src_bo,
-											      info->src_offset);
+	if (!reloc_page)
+		return -ENOMEM;
+
+	put_unaligned(qxl_bo_physical_address(qdev, info->src_bo,
+					      info->src_offset),
+		      (u64 *)(reloc_page +
+			      (info->dst_offset & ~PAGE_MASK)));
 	qxl_bo_kunmap_atomic_page(qdev, info->dst_bo, reloc_page);
+	return 0;
 }
 
-static void
+static int
 apply_surf_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 {
 	uint32_t id = 0;
@@ -105,8 +112,13 @@ apply_surf_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 		id = info->src_bo->surface_id;
 
 	reloc_page = qxl_bo_kmap_atomic_page(qdev, info->dst_bo, info->dst_offset & PAGE_MASK);
-	*(uint32_t *)(reloc_page + (info->dst_offset & ~PAGE_MASK)) = id;
+	if (!reloc_page)
+		return -ENOMEM;
+
+	put_unaligned(id, (u32 *)(reloc_page +
+				  (info->dst_offset & ~PAGE_MASK)));
 	qxl_bo_kunmap_atomic_page(qdev, info->dst_bo, reloc_page);
+	return 0;
 }
 
 /* return holding the reference to this object */
@@ -183,6 +195,11 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 
 	/* TODO copy slow path code from i915 */
 	fb_cmd = qxl_bo_kmap_atomic_page(qdev, cmd_bo, (release->release_offset & PAGE_MASK));
+	if (!fb_cmd) {
+		ret = -ENOMEM;
+		goto out_free_release;
+	}
+
 	unwritten = copy_from_user_inatomic_nontemporal
 		(fb_cmd + sizeof(union qxl_release_info) + (release->release_offset & ~PAGE_MASK),
 		 u64_to_user_ptr(cmd->command), cmd->command_size);
@@ -204,6 +221,9 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 	for (i = 0; i < cmd->relocs_num; ++i) {
 		struct drm_qxl_reloc reloc;
 		struct drm_qxl_reloc __user *u = u64_to_user_ptr(cmd->relocs);
+		u32 reloc_size;
+		u64 cmd_size = sizeof(union qxl_release_info) +
+			       (u64)cmd->command_size;
 
 		if (copy_from_user(&reloc, u + i, sizeof(reloc))) {
 			ret = -EFAULT;
@@ -219,6 +239,8 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 			goto out_free_bos;
 		}
 		reloc_info[i].type = reloc.reloc_type;
+		reloc_size = reloc.reloc_type == QXL_RELOC_TYPE_BO ?
+			     sizeof(u64) : sizeof(u32);
 
 		if (reloc.dst_handle) {
 			ret = qxlhw_handle_to_bo(file_priv, reloc.dst_handle, release,
@@ -228,7 +250,27 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 			reloc_info[i].dst_offset = reloc.dst_offset;
 		} else {
 			reloc_info[i].dst_bo = cmd_bo;
-			reloc_info[i].dst_offset = reloc.dst_offset + release->release_offset;
+			if (reloc.dst_offset < sizeof(union qxl_release_info) ||
+			    reloc.dst_offset > cmd_size ||
+			    reloc_size > cmd_size - reloc.dst_offset ||
+			    check_add_overflow(reloc.dst_offset,
+					       (u64)release->release_offset,
+					       &reloc_info[i].dst_offset)) {
+				DRM_DEBUG("reloc dst offset out of bounds\n");
+				ret = -EINVAL;
+				goto out_free_bos;
+			}
+		}
+
+		if (reloc_info[i].dst_offset >
+			    reloc_info[i].dst_bo->tbo.base.size ||
+		    reloc_size > reloc_info[i].dst_bo->tbo.base.size -
+				 reloc_info[i].dst_offset ||
+		    offset_in_page(reloc_info[i].dst_offset) >
+			    PAGE_SIZE - reloc_size) {
+			DRM_DEBUG("reloc dst offset out of bounds\n");
+			ret = -EINVAL;
+			goto out_free_bos;
 		}
 
 		/* reserve and validate the reloc dst bo */
@@ -251,14 +293,19 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 
 	for (i = 0; i < cmd->relocs_num; ++i) {
 		if (reloc_info[i].type == QXL_RELOC_TYPE_BO)
-			apply_reloc(qdev, &reloc_info[i]);
+			ret = apply_reloc(qdev, &reloc_info[i]);
 		else if (reloc_info[i].type == QXL_RELOC_TYPE_SURF)
-			apply_surf_reloc(qdev, &reloc_info[i]);
+			ret = apply_surf_reloc(qdev, &reloc_info[i]);
+		if (ret)
+			goto out_backoff;
 	}
 
 	qxl_release_fence_buffer_objects(release);
 	ret = qxl_push_command_ring_release(qdev, release, cmd->type, true);
+	goto out_free_bos;
 
+out_backoff:
+	qxl_release_backoff_reserve_list(release);
 out_free_bos:
 out_free_release:
 	if (ret)
diff --git a/drivers/gpu/drm/qxl/qxl_object.c b/drivers/gpu/drm/qxl/qxl_object.c
index 313f6c3..c796295 100644
--- a/drivers/gpu/drm/qxl/qxl_object.c
+++ b/drivers/gpu/drm/qxl/qxl_object.c
@@ -204,7 +204,7 @@ int qxl_bo_pin_and_vmap(struct qxl_bo *bo, struct iosys_map *map)
 }
 
 void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev,
-			      struct qxl_bo *bo, int page_offset)
+			      struct qxl_bo *bo, unsigned long page_offset)
 {
 	unsigned long offset;
 	void *rptr;
@@ -223,7 +223,7 @@ void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev,
 	return io_mapping_map_atomic_wc(map, offset + page_offset);
 fallback:
 	if (bo->kptr) {
-		rptr = bo->kptr + (page_offset * PAGE_SIZE);
+		rptr = bo->kptr + page_offset;
 		return rptr;
 	}
 
@@ -232,7 +232,7 @@ fallback:
 		return NULL;
 	rptr = bo_map.vaddr; /* TODO: Use mapping abstraction properly */
 
-	rptr += page_offset * PAGE_SIZE;
+	rptr += page_offset;
 	return rptr;
 }
 
diff --git a/drivers/gpu/drm/qxl/qxl_object.h b/drivers/gpu/drm/qxl/qxl_object.h
index 875f632..8f935f1 100644
--- a/drivers/gpu/drm/qxl/qxl_object.h
+++ b/drivers/gpu/drm/qxl/qxl_object.h
@@ -63,7 +63,8 @@ int qxl_bo_pin_and_vmap(struct qxl_bo *bo, struct iosys_map *map);
 int qxl_bo_vmap_locked(struct qxl_bo *bo, struct iosys_map *map);
 int qxl_bo_vunmap_and_unpin(struct qxl_bo *bo);
 void qxl_bo_vunmap_locked(struct qxl_bo *bo);
-void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo, int page_offset);
+void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo,
+			      unsigned long page_offset);
 void qxl_bo_kunmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo, void *map);
 extern struct qxl_bo *qxl_bo_ref(struct qxl_bo *bo);
 extern void qxl_bo_unref(struct qxl_bo **bo);
diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0..ffc9e8f 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -91,7 +91,7 @@ qxl_release_alloc(struct qxl_device *qdev, int type,
 	int handle;
 	size_t size = sizeof(*release);
 
-	release = kmalloc(size, GFP_KERNEL);
+	release = kzalloc(size, GFP_KERNEL);
 	if (!release) {
 		DRM_ERROR("Out of memory\n");
 		return -ENOMEM;

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1.windows.1

