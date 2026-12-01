Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122742;
	b=HWiie/pEmk7XnwEXEzg3PFBoIUFnJOdUfofXLLaKr+nTEltN/ybLv6fQVzaOkgRfj4hz
	 BAQGkeAdi1aVcW3PjZ88IFVJIkkj/2QyB8eywsaS45xQTh4WHxNgL+inEJLX0hNseQKaP
	 YaTFSdPLKnRt3AGAJnEQVdWC9hifM6Teke1TQnQZuJB17EGtfanU8uOd73PLIqUKvnVwH
	 Li9Kh/WJuKsOBY/KBCnUzYsf+yFgNkKqkkA4tPHqyOCwL0f8EwsaNsrP6XjwJQvAAJUUa
	 EiwYcYZlMl+AcsVOPD+4G8rQhnCohw/L8LSXLQ5CewY5n8iflKMgumXzVox7zDjlIxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122742;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
	b=AVR1AfQH/HLAVK0L8bxfmerivsQKoDdrk4zSdSqpeJyPggFlnAXSk+UMlxtQm2a0XotJ
	 oPNea4g0EYkMgg1+GVj/7DMn+NFZZQFCDqgf786LTB1mtb6vEh6GHMXmnN0AeYFEwxitC
	 8IE6AtpD5opr4gwcHwoIUajM3JmPVLUNeprEM4d9oM/+cfT795jKAC0MPe9AJbtDplFse
	 ha5rNvbQAl/I6ZoiG+Q4zRAnLkO7qPm9VshZX0+7ewFv+DDUPxF8NvahybaXQYCYqMnef
	 K53xOj++0hq1bumOZ/QH2+uFULwYKYbO1xtpOK6zrcBhrKnQEs4aplFI9WQO82MEbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ij+zbwYR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95176606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 10:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ij+zbwYR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796122741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
	b=Ij+zbwYRm707z+zLepNcOxPYRYdIJ5NegRhXiv+N6taoXA3yoE9aqOhsRz5kXRAHkByWQP
	8CUaS2pkFxMh8sEb4tUTQM4xdpR+Aiu0S2wIg4zyjSnQ0WAsNEdXwm36BLTkM9RNm0CP2n
	Sgjd0N1yaKsmKAFBfN76/fOi1XTn3uM=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-206-r4C-uupNPTaMVYLFrkcQlQ-1; Tue, 1 Dec 2026 10:58:58 +0000
X-MC-Unique: r4C-uupNPTaMVYLFrkcQlQ-1
X-Mimecast-MFC-AGG-ID: r4C-uupNPTaMVYLFrkcQlQ_1796122738
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so7345076f8f.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 02:58:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122737; x=1796727537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
        b=wNUZwvl3tkDJBe5HFh1kyhvXgVYX+ItGqOsWgjXYctqoxhEGTbFmb4XufKdRrB64wr
         tIAve19SbZWVcleToAxuKQGvUzXBqYJUzVRAAu7VpGWp1DB0rVhY5sE8EwCgrqIJGhnN
         y9e2QkD6DpS2OwnPrdVRSuunELWC4KiMcFhEr+bcEb87FG1wrF64WFCASj9xC+yrLfsM
         4jPurOz7LcIOpNRNzsnj2FLUFvFui3nyBMcrYsgQktuqPp7EQxIs8IMKokhhoOvaPhPy
         MdCksmF2Dz5JZorvZ+JPMl2NEFvOtFFf3rpDhQ2993vrA0KSET1pO3FefzatFQLpkXJb
         vMXA==
X-Forwarded-Encrypted: i=1; AL+hErEuW3ostz6i17mmBqK4xJOUQO1vZgi6ybPIWfR/l7wg0/+WKvvt6kc1ejDOMGMRcawX37luNq7Aac1VXEa/xw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9KBgg2XgFMHsrkr93Gztw90yssoSiJ36CRePLbQBKEd7LWyBKz
	1aJXvcjIfIuFFgyEVU2C0RgSqg+cUifbs98XRadGrgMrjUpJoOcYap4mx+MkxkOLchGPPQ63iv1
	orNvo2zZstbkKyOfxvibSSS2C1Co9XUP1N5/yUaA4OP0ud8hw0KKFw2NWVtSDXB0FJqJh
X-Gm-Gg: AZFdTZdlwH5e7DckCCTMBYnzg85nKwEkZvFBZWOP4KqKRPdgjMnacQX2ernlNPmJzQC
	Rkkmb2TxMu9qv6TTRcZjcl8zy/j2aq88E83dfWxjeS2TtuumVlSlGCbcYVv4EOKzOfRULOa7hmo
	XDMkyOpkbQh/3HmqpTNJozW7IyU0SU4IkfRWFkxmLbHTnk23dwnnkbPwFcL8A9kDrp3t9Xghfnk
	JbwD+ibdYjrQW0wIsoTSMEtES+ahTAZ0NRciHgP4V5RhlGBb5uJYMazDC3lQd5KiJjNemtGT+Lq
	0y2RnynmEKh0kJDo32rJJkqXDI2D5QUPtLogccNlGmsZtT21hSB9D0IaTL362c57+KnATHPnUAf
	ezKv1QEOhzFVyKR8NkJbbepuBmJGWhVOeA3SzUiLDuLqWUBTJL5JW+Lw3cm6FwHOeWK5VdqCZL9
	8HPa3ij9TnAPeiFTieL9WRL4vPVu+ozDlmPv2SF7sr
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57941428f8f.38.1796122737540;
        Tue, 01 Dec 2026 02:58:57 -0800 (PST)
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57941405f8f.38.1796122737155;
        Tue, 01 Dec 2026 02:58:57 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72464829f8f.20.2026.12.01.02.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:58:56 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v3 1/5] virtiofs: fix DAX range leak on unmount
Date: Tue,  1 Dec 2026 11:58:49 +0100
Message-ID: <20261201105855.430993-1-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8Fhye7vQbBWfLuXmCjqRixJdqtowerbxlLJ2zt-mf5M_1796122738
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
for every remaining inode.  The DAX ranges owned by those inodes stay on
fc->vdax->busy_ranges instead of being returned to the free pool, and
fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
warns about it: fuse_free_inode() kfree()s fi->vdax without checking
that the interval tree is empty.

Call fuse_vdax_inode_cleanup() regardless of SB_ACTIVE.  That is what
virtio_fs_conn_destroy() has always assumed ("Soon evict_inodes() will
be called which will free all memory ranges belonging to all inodes").
Unlike the FORGET in the same block, which is pointless once DESTROY has
been sent, the DAX cleanup is the only thing there that owns memory.

On a full unmount virtio_fs_conn_destroy() has already run by the time
evict_inodes() is called, so the FUSE_REMOVEMAPPING requests sent by
fuse_vdax_inode_cleanup() fail with -ENOTCONN, which
inode_reclaim_dmap_range() ignores.  On a submount unmount the
connection is still alive and those requests are both valid and needed.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Cc: <stable@vger.kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b38f8c0-5e4a-4c21-87a6-4f96cc3cf147
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 20fbc99f3590..344fcb55a64b 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -150,11 +150,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_VDAX(inode))
-			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
-- 
2.56.1

