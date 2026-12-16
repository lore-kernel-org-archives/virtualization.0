Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437157;
	b=Pj3OMISnmLWe+HOOqA3LCnLXzS8aaFSeXVWo2Gjtk9tTUv26GId06hNtIZU1jQ+KRZvZ
	 RlvwnoGanvafkMsSFEjQ8lMCXxMCsg2CvsbZsY8fzDvVBIiquNUCIB5kiRmzxUeWkWQgJ
	 CUw899W5Iw00nLPiarfA3ENpi35aHuRsBNw6wHJ2w87/2KqvYlLKshVZCUqrKBkEDa92W
	 zziYQRSLXVDJ9oEWFkAY5Bw5j8TEr0HMm5CirEU2DYILCQcR8dtlJ+UbZBC5BSXxcBFdU
	 xRjnzp4RukgAawXBg9YF+V4RoZ13MT+cTIrzN6hcIIVHgXrdSUKbNoOZ7GrT+Apn3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
	b=Mzte5Ur8HDmM3kjv9/ev47D2ry5HQY2yMd6Z6SmlSL54NSmVV+zSnH7RCb9SQG+GnFjM
	 N3/UMHbXCH+OP2pOoET2uT+gg7E+4g4e5b837PQ7ITdzJ+4ySrjEcbJNXD9+zISIylyNa
	 FTcRzZBdU8vYQdwcrvo9EUVDH9TBqiv151k+t0wP52UD7dd5W9+b+Bfm/loLPdHTtBwu9
	 +NL8Di2T0KQMlLr45pS9bVnYPnkIZ7z53BAHKSoLEAt/hWgrtngooMLLOeqoXZeYt3ZU0
	 ZC1UUoU72xfenF7QTyLAfLdL2Fenf1qTXlgoD3klKIlCnzEXbosJJpVX7OLeGa/yj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORd22nAT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DCE606A33B
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DCE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORd22nAT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so2281702c88.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437156; x=1798041956; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=ORd22nATJk7dBbzcRCakXb29tSb6SzuyeQlL0J3zTFEtQgCUMJKNaWpSQkyoO0MBr/
         6eKc467+KCOaygcFb/9ilE1M0STv0tfGHzESCKS6ANo8miIiTpSunBRgp8p6Zl4wFJaT
         Q3WEvS24O0f0OW6CoDmgpX7JSaB7CA32b1TGhMGFP8mRLXQFgT/s94iOMjwCvvQzKgCq
         NGS8MxVVMjWVl6M1phFLHykV77Tig6YdXd7AlGMhE+Dt4uZfwCGUY7zbjOm8efdSdmCi
         27GRlra9V0wOX/CKpfHDYUe51mjeBKKoLrsQDd5CslSyoYIF4HoAiJASFAbeU130NqJh
         5/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437156; x=1798041956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=ZLoGFpj/+o7y26sUb9th9DtzJnYN8kfi6qk83pq6I/5abYTh1QKxkrbPARJPvZvJcK
         XT+XKLbN2KU/6ESm4r4btnvQDJvSdszUmQg7LZoVJzc78s46glWCiN65C17cqOfQJtnm
         4ukBSyhcO0R7BJyDzVMsj+JZ4Q23EuCXDTVE+XtloXrxJrVNddgYGx2YtZb1zmq4g0/2
         ZT+GhWYxkUyiHFwCXVH+WcXWtNlGIVjZzcKfU0JSGUAerjrLEKIBySWyW/YMw0e8tCia
         eBk4pFWuNJVhObDWFLtdL3yvEkfeFRdlMDSookfNQZsWtldeqGpNyvXi3HGANj9ljijN
         kXVQ==
X-Forwarded-Encrypted: i=1; AL+hErGriFB/ks5gjLeSY45tKAwSalTOZU1qvybUppPoSyHgmVS/IDzJ8wBWHY4NUK8dcwo/HZtqfjFi2xQCck33Wg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF91CQXOVRbvofQ4urJ4OZxB7Woq+sh8R6FWuekDNF2cNdiahXx
	kDIqmAZAk0ZymrkOtfLjeS0NoNChu5X/mkDDDV3C2J9OVFYHpjcDI8CG
X-Gm-Gg: AZFdTZc0pKlQFo2ozebUv/pYuR8KzymJIhXh1CYpOdQCjml+xP3sbNCdOtrFI1ITQ5M
	xnqC7hanGwSNZbGz+0OYRzRHwuFWos2h3J6lSDQCa9JVrmKLmFDsevkPH78NiHXLHEBcozYwTXd
	+K3RZb1aNp9CvaTOqSPAp+2d3uX5CUkCkRqkO9HFQz3tTr6pK4m3v6qGwyReEK6nTZJaQ6CJv3Z
	gKs+ax2rqQM0w2BwzsECAVUCX3x8YVZ82wOTvdzSWUIYO3/YufUDz73AVI+xHebfMDIXDfuELN+
	MzZR4O41nF6jLDVWhvR/a5kau/yHMoI9lXLzCG2NLBvIYRVpx+DPQodWfZ1eQRSZ1yLAkbh1fRt
	0ALjPycFEJKptk8DEs9K0zz7iSEstTHw08N9bRnhXm1X2PQVvE2jTWqAa3JUM//isl3qICBoori
	IHQiv/rZC2Hf0RyEryDK+fcDVHcmlrvcbe173pmixDe8iBlpT7MdUe3Ny5WlUwCvHkl/bomqcJ8
	t1+oULa8f2D9lginSnjHbHtSunexxu9NDeLTTW4d4f+U8pvwsIvM/1PZTQIcpvB8hXnVumRZIDr
	WcqLO81Ai/VLqXml+0qh1KEKU4pImoh3XjeFGDBV/rX3/X2mm7A0zWDD8aRBHscy7PNUeRXLiJ5
	ufHdzh9rC8gEAauq2osSgbNnqe7K2vkDyNzo=
X-Received: by 2002:a05:7022:e88a:b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b85aa4fb76mr3451680c88.31.1797437155818;
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] vhost-scsi: reject T10 PI segments that split a tuple
Date: Wed, 16 Dec 2026 13:05:32 -0300
Message-ID: <20261216160533.26497-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment that splits a tuple, either through
its length or by crossing a page boundary, and make the host read or
write past the end of a scatterlist entry, or spin forever in the block
layer if the LUN sits on a disk with PI support.

Reject PI entries whose length is not a multiple of the tuple size. The
offset is not checked, so a guest that packs the PI right after the
request header with VIRTIO_F_ANY_LAYOUT keeps working as long as no
tuple crosses a page.

Unlike data, PI has no bounce buffer fallback, and returning -EINVAL
from vhost_scsi_mapal() makes vhost_scsi_handle_vq() drop the request
without completing the descriptor. Return -EIO instead, so the command
completes with VIRTIO_SCSI_S_BAD_TARGET.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
v2: Check only the length of each PI entry, so layouts allowed by
VIRTIO_F_ANY_LAYOUT that keep every tuple whole still work, and return
-EIO so the guest gets a response. Both points came from Sashiko's
review of v1. New subject, since the check is no longer about alignment.

Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport to 6.18.y and 7.3.y needs
only that rename. Build tested that way on 6.18.68 and 7.3.9. On 6.12.y
both hunks need their context adjusted by hand.

 drivers/vhost/scsi.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7..fdf932389a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,12 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject entries that split one.
+		 */
+		if (is_prot && (n & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
@@ -1070,7 +1077,11 @@ vhost_scsi_mapal(struct vhost_scsi *vs, struct vhost_scsi_cmd *cmd,
 			sg_free_table_chained(&cmd->prot_table,
 					      vs->inline_sg_cnt);
 			cmd->tvc_prot_sgl_count = 0;
-			return ret;
+			/*
+			 * PI has no bounce buffer fallback, so fail the command
+			 * with a response instead of dropping it.
+			 */
+			return ret == -EINVAL ? -EIO : ret;
 		}
 	}
 	sgl_count = vhost_scsi_calc_sgls(data_iter, data_bytes,
