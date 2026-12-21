Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822495;
	b=b5y0OhrQzNrjGJciOjNCwznqYH+7TUhvBiZcBurz7R7RXbct8kyONHIjR+3GlqIf9h/A
	 3Xoutv1Io5RsjNrv6SE5/wESbhskYR3MdzH7xXti7q6/kiCH5K5JA6sZrc7vq5UwT8b7x
	 NxpCnZpczzXFsdtddUktyPy8qYseeKYffGpbHvF3T1du3gZUICQ0vOrxqn8SwAZP4pTWn
	 K9N8oVvoVZvtPM/3BWQ8hgI4Q6wcQ+vbvrfNC4Dk/VTrBtxm/WUAERFU3bXgQLAg7dNwf
	 Vj/AlvZ8FS8nxDGiyW6Rkk738yQ77q/5v8RlKBz1qVwfkQ6RR+zEOpqqvJkC75ioWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
	b=Z3gA1VFsVskWL8g4Qs0FOvXEejD7Z5PdmCeuZ8SF4UhsD0eTNYS7+R0RPiWLTTX+0Mb5
	 CAeiuTStF/EAU3+nkspFUSy6awqIhP8OdjArDlGzPOloK+sEsUCekst8LQEbuhkCjjaBH
	 sph94WvqwouaEIADALPDErxqm+w+v2IXEjaOQon9s6KcSF2MIb8N/wYtA08JJ9F3wTJaY
	 7HZPdJ+2Uk44IbFnre+aEuGabXlWN+icIyAmt8I6KXhKBgf1n33GcQx1CRZ9V0HCDwqxG
	 a1ma6CYqCKd6uJF78uqHEUef/WIIcUT27P+aPxNbZMA2pVYM9+aum7W/ashvyh2TZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWKCw936;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDA6606A68E
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDA6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWKCw936
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8e3244f6cso12334837b3.1
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822494; x=1798427294; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=fWKCw936c7fmtX6IBsIB5xLpflcg9X9MtqIzrRZzYULo8o2zgRVJsOogkfdcMaorC5
         gDyFrUKcEuDUCQCoEg9aHL2vdoqlRoh/6iQQqZ3ohtV6zgO3ArBt1FEh+QQsqgHXp8sD
         Xjbal/rzYvZ1pUxPjCmlF+uNf+19HS+NhbuWsuze/orIZSpytuKjseLbCl68/GFg29aZ
         U6w/fa2A8V62+886tRISdC5rvbdZh0N0m9VPTUkZTd0i2e4ReINP4MDNbcYyIQQTOPOp
         BK1x9p1wRWCDrdomMeBVIxsGEYsXKTzE+wJgAUzAuh3yosc97P8ejo8Vn08CP8+d3wxH
         3bPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822494; x=1798427294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=VjQc1dG7GxeL+bWKix0NOlNqjw4amSi4obixxwbPRQSv4REw6dPy1AxvlXI4ngV9mC
         FBqPYjvsklS4dg39JAni1VgKrk6cy0trY3RXzDfmACC5QUYjZEnVuf4nyR1+K8bvFwzZ
         OfYt7G5fjxdsmgPwW4KhvujOicVMDCpHVHZimJhaoAr1FsDzOPRlA2P7DGSHGVycL+Zk
         3JNvhQ7yaF7+DamiK+qMkuV6SnXUfu/NbAa3Y+qlzT1Dgphk/2OXTBhSixl2CNudW6yK
         d9ACTvv21l0Hns03Ecva1bA1LGl5R4xEAUiXgenyMFsAIlW3b40mBqziEBu5q+qLG4fu
         Ac9A==
X-Forwarded-Encrypted: i=1; AL+hErGtVkuTTG6SsiuuUL3updP6cN/Xk6MGhcyGhnNWTxWDLZlHq76ClZfCMgfeCK2R26PVYbgNuhvVwFkTvAIKyg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKJ7rcgGB78UHoz7UmL8PGpsxIFbSmtlWTOTiH1OvM5RyuF27L
	KrssGDIW4186NWQniu0E+4HGMEs5apWjnGzpC0+eU8MSZZWkW3ddd/Fz
X-Gm-Gg: AZFdTZehJ78UO5NHpCbwVxEBVvOclOyxLMZ2ccSN/xulo41zODEyjrPPEVWj9KpTGj1
	oJCrGJVz1UB5sVjEgo0jeHMSHEwsCZSF1cG7jNwer3lpcSQmB3jei/UwPKZABtLW8paprQkmxwW
	JIDVqQlX+ab8AbNcSwBg/7VXhvQJbJ2Ubk/PNHkKvkc5HhNJrI85l5wM8Q3dff+PoC7dPMZLkL9
	E3Uw9qOy35mPTELIANfb8dc10myvwvIQJ3kLNrhw46cdw+YdtIZAWxLnWMcQVmXXDCKdxjNZKfd
	gK/eBZb1mE42jgAcxIQFvaOML0wxkK5OwU6y+AnNveqTbxx4MftA+nJE2wazJQTakbWhNshsi0l
	mvidlO5dM5Axbr+ZDn0TZ803VVPawkg5Ax5HIjPJJt3Ibx4bYh7huZddnncpVTkIs+9yWg+2LMk
	45TfR+aaBVe2KKKm4lMBSfNBc7SIPP+7HS6whQ4+iqGPaYEblAAbabRgkr8lGyPAqHIsaCxV3rF
	rZBbxgDe7vmncXr2vFRYmB75qF/aP0dabA5r5NH38SraiAgMk8qlnc+6bHxxvRDmrFaNjtjg4Ap
	GkxQCQhQoRKYn/H8P8LRcOpDTCXwWBcg1+ty1nr2EQi5BRFeg+8J/sPt9Yu16qsFUNzYcuUKsKp
	IYfEYgH6eyNXATTFDog9xQHhLfDY=
X-Received: by 2002:a05:690c:7108:b0:8b7:e433:180 with SMTP id 00721157ae682-8b8e4e3a5bbmr16701407b3.48.1797822494071;
        Sun, 20 Dec 2026 19:08:14 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:13 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET
Date: Mon, 21 Dec 2026 03:08:09 +0000
Message-ID: <20261221030809.2623255-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

virtiovf_read_device_context_chunk() reads the device state with
DEV_PARTS_GET into a buffer that is not cleared and takes the state's
length from the used length the device reports. The pages come from
alloc_pages_bulk() without __GFP_ZERO, and in PRE_COPY a buffer read to
its end goes back to migf->avail_list and is reused as it is. A device
that writes only the start of its result but reports a longer length,
which the specification forbids, therefore makes the driver return to
the reader of the migration data fd the previous contents of newly
allocated pages, or the previous device state when the buffer is
reused. The length is chosen by the PF of the VF being migrated.

Before every DEV_PARTS_GET, clear the first ctx_size bytes, the state
size the device gave, and fail the read with -EIO if the device reports
more. Clearing only at allocation misses the reuse. This is enough on
its own: the previous patch bounds the result only by the submitted
buffers, which can be larger than ctx_size.

The stale page contents were pointed out by the Sashiko automated
review bot (link below).

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: the cost of clearing ctx_size bytes before every
DEV_PARTS_GET. The runs check that old contents are absent, not that
the unwritten bytes are zero. No physical device.

A device that reports more than the size it gave in the metadata now
fails the read with -EIO even if it wrote those bytes. I do not know
whether a correct device can grow its state between
DEV_PARTS_METADATA_GET and DEV_PARTS_GET during PRE_COPY. If it can, I
can clear the whole submitted buffer instead and drop this check.

Stable: this patch does not need the previous one. It applies to 7.3.y
as it is and to 6.18.y with offsets.

The test code and the logs are available on request.

 drivers/vfio/pci/virtio/migrate.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/vfio/pci/virtio/migrate.c b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..9a359c8f7 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -574,16 +574,32 @@ virtiovf_read_device_context_chunk(struct virtiovf_migration_file *migf,
 		sg_mark_end(sg);
 	}
 
+	/*
+	 * A device may write only a prefix while reporting a longer used length.
+	 * Clear every result range before submitting it, including recycled
+	 * buffers, so the unwritten suffix cannot expose prior contents.
+	 */
+	if (sg_zero_buffer(buf->table.sgt.sgl, nent, ctx_size, 0) != ctx_size) {
+		ret = -EIO;
+		goto restore_end;
+	}
+
 	ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
 					     VIRTIO_RESOURCE_OBJ_DEV_PARTS,
 					     migf->obj_id,
 					     VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
 					     buf->table.sgt.sgl, &res_size);
+
+restore_end:
 	/* Restore the original SG mark end */
 	if (unmark_end)
 		sg_unmark_end(sg);
 	if (ret)
 		goto out;
+	if (res_size > ctx_size) {
+		ret = -EIO;
+		goto out;
+	}
 
 	buf->length = res_size;
 	header_buf = virtiovf_get_data_buffer(migf,
-- 
2.43.0

