Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257016;
	b=FQWhdt5Y+pxDGy4uaoN+jNOjwIGRr/Y3RYQrYcbDCJUvrNo/DZJaTUy8Zi63xPLDL4X9
	 YxPS1KqC9Tja9GDb9e+AC5feTGur7GB+Z2VcMYeeDiP1HXede+ptSw+eAl3gYx3Xtea/2
	 s+KpKO8DIQVrYc205Ar8zAlSVCuZcf+92AAlucsAXXnq18GOnl8MpwqQ1wCXLvuW6n4s1
	 U8hw0s+qnmvPjQGnwCNBCn/KVzgut8tTOAjnO0AHu7mbj/dupL6zuGcpN+MvC6wu2XFMf
	 wlxgpC7yeDREXqpH4jiZ6746OkgHZLj8hdqrqhiSxOQoAgof5UhRZBCLb4Wzfm2+mmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257016;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=BgshBlCSBGHz2s11lBhEk6xe/schQSL+Btj/Clv12lCz8q+i2+FqbPnIQTTVQs3FBaHS
	 /mXLwmgvi868Fc5tylxs4QnHzm+qDqkupZ51Tx1xnFtMl/PagmFeRNWU9HAk+g/RUdgjc
	 aCa+QFmqOTNaQIl5lkrCww2jc4vtzTLQ2qSZCFTxPaFsduyx5IufDStpm6NPmIusp5ylj
	 SVFjRteSuY7hlrjI7XW8PENplbduJXqKasP7hEP+2fT0Uo3lx0zr61YA1tbRuX7vDVzkM
	 fBAuJG9DNtCNaKU7FSkCqm2mbowldeTvUe+Cc3bV7mhRCnK2G+ZYcD0uk68cocnX1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bh5bcI7P;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36270606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36270606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bh5bcI7P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257015;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
	b=bh5bcI7P17mzuPY0KEyBQl8b3bY4ZubjWAyDDlnkirdAe+wV5TvhvQYffrS61PIkl+V4SK
	T0sWJvuh1kBJE/21WSmBwpHNLpPsz6ek2NjZa2giGQTNDfzqybbfwu8KXuDkvMSGq+uBNN
	UkBSaOrIXdJr7wkkXp51SwDLdjQpmks=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-4GrJGoU7PaGd-NywIPRXBg-1; Mon, 14 Dec 2026 14:03:33 +0000
X-MC-Unique: 4GrJGoU7PaGd-NywIPRXBg-1
X-Mimecast-MFC-AGG-ID: 4GrJGoU7PaGd-NywIPRXBg_1797257012
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so6625975e9.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:03:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257012; x=1797861812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne8ZES+MNOjqKHAlnjC0japbqSJ/MZLXlRPay98h8F0=;
        b=SHSqqP/xc0xSeJaukI51nnbMsPAu2LXQcdMCMV8QFr2FBiGd/dus/irXFkoxZF7NVb
         4igfdMl2KEP+PPnnJAKH9oXcbboyLQDYijKoIbyX2FCOVt82fW2CaUjRbGJAfFvp5w9r
         RF9NgaCmJoAJhJ5D5CGaEDf4rwCOxe2zp+qZhbJmg9J3KeOlHZfB/zOiIZCLn982O8o6
         asSE2SL14ofqhEFx0fmPrNI0PvbLVSqSOdgUhDCaK8ZngfFLq5xM0YWdGcauhIQLukRa
         LkvizlaeulAJUxdT0eSCF8vBgu0+13unKtmDgK7D1vuMyScXT+w3kH9E5iEfz5jK4x6I
         ikDw==
X-Forwarded-Encrypted: i=1; AL+hErHB9j31axdmUYUVbSdgfDiyZ2C65ws9fSi0BsJ68Mh/VfEugSXlYLx67uQxsmBd+pS4OTUfl/UhTah494VnUA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8vmHBUANrSIY0AFHGicU2e0GJUQIuNBmOTOpyX02MUFXqVmXnI
	+OIHQArlMmK1oyilYYgdKenXn2U1i97H8AgeREjDOVbZdaBo/AoGtSX3ECZijN6oR1HBAKZk5a9
	G2540M9tUp+f2R1hDdBA0SRwcBpr7hJrouUTVoZ5yjcYL5QEYt1Eu3LHf/u8QmwTgfV33
X-Gm-Gg: AZFdTZdm3osESJmZ+FV/nJCh70usEWo9mnzjkPR3eTnvDiPT9nghYlsOE0o/iWPc6rd
	z5kCCWbManX+g3SKakdfv+U6ryfHOJyLwKD6z8Pg1dbTzCy+J1+Xc7kpvODDjvLh8Cb1RIMiwl/
	pThLAd7AOC+stlymIZx0XGXYyBt4euB3MPM6i753R/0JaIwBTbBTM4lueGXRHPkbH8grqQb8lOT
	mVodpITtF1Dv9HL78/+7mujMVOa9Y3hVqpdmxO/Ei6M5ugHPFtZiXZbZ4kwAiKD4ydgsif/hRWX
	qEE2GiMwq2RgHeIWwqm3KR5uvlTQE/6e0jd1eg8JB91VlN682fQLph6y7k8ek8m2u2sTxzuy9nT
	PavOthFrMdPjMXZqWayaB6Lvbixgdxkv/sDtNg7TuQQ==
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123821935e9.35.1797257011606;
        Mon, 14 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr123820895e9.35.1797257010687;
        Mon, 14 Dec 2026 06:03:30 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm1274695e9.4.2026.12.14.06.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:27 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:24 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [PATCH v12 10/11] virtio_balloon: add DEVICE_INIT_REPORTED feature
Message-ID: <c5be31e888c7ddf1269e08f78d742bac969cdfd2.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vGwJ0BP1EtUe84B1fGWMnuspfhrhLymx1lsKw14YZPM_1797257012
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Add VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED (bit 6) to indicate that the
host initializes reported pages to zero before returning them to the
guest. Advertise that guarantee to page reporting and verify that every
completed buffer was consumed in full.

DEVICE_INIT_REPORTED depends on REPORTING. It can replace PAGE_POISON for
preserving initialized contents when init_on_free is enabled, since the
poison value is then zero. Nonzero page poisoning still requires
PAGE_POISON. Do not negotiate DEVICE_INIT_REPORTED for encrypted guests,
and clear it whenever REPORTING is unavailable.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 drivers/virtio/virtio_balloon.c     | 27 ++++++++++++++++++++++-----
 include/uapi/linux/virtio_balloon.h |  1 +
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9d93cb5..142f11394b6fc 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -19,6 +19,7 @@
 #include <linux/wait.h>
 #include <linux/mm.h>
 #include <linux/page_reporting.h>
+#include <linux/cc_platform.h>
 
 /*
  * Balloon device works in 4K page units.  So each page is pointed to by
@@ -205,7 +206,8 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int i, err = 0;
+	struct scatterlist *completed;
+	unsigned int i, len, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
 	for (i = 0; i < nents; i++) {
@@ -228,8 +230,6 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	}
 
 	if (nents) {
-		unsigned int unused;
-
 		virtqueue_kick(vq);
 
 		/* When host has read buffer, this completes via balloon_ack. */
@@ -237,8 +237,12 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 		wait_event(vb->acked, ({
 			for (;;) {
 				virtqueue_disable_cb(vq);
-				while (virtqueue_get_buf(vq, &unused))
+				while ((completed = virtqueue_get_buf(vq, &len))) {
 					i++;
+					if (pr_dev_info->host_zeroes_pages &&
+					    len != completed->length)
+						err = -EIO;
+				}
 
 				/* Stop waiting if device used all that we added. */
 				if (i >= nents)
@@ -1088,6 +1092,9 @@ static int virtballoon_probe(struct virtio_device *vdev)
 #if defined(CONFIG_ARM64) && defined(CONFIG_ARM64_64K_PAGES)
 		vb->pr_dev_info.order = 5;
 #endif
+		if (virtio_has_feature(vb->vdev,
+				      VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
+			vb->pr_dev_info.host_zeroes_pages = true;
 
 		vb->pr_dev_info.capacity = capacity;
 		err = page_reporting_register(&vb->pr_dev_info);
@@ -1221,6 +1228,11 @@ static int virtballoon_restore(struct virtio_device *vdev)
 
 static int virtballoon_validate(struct virtio_device *vdev)
 {
+	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT) ||
+	    (page_poisoning_enabled_static() && !want_init_on_free()))
+		__virtio_clear_bit(vdev,
+				   VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Inform the hypervisor that our pages are poisoned or
 	 * initialized. If we cannot do that then we should disable
@@ -1229,9 +1241,13 @@ static int virtballoon_validate(struct virtio_device *vdev)
 	 */
 	if (!want_init_on_free() && !page_poisoning_enabled_static())
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_PAGE_POISON);
-	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON))
+	else if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_PAGE_POISON) &&
+		 !virtio_has_feature(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED))
 		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_REPORTING);
 
+	if (!virtio_has_feature(vdev, VIRTIO_BALLOON_F_REPORTING))
+		__virtio_clear_bit(vdev, VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED);
+
 	/*
 	 * Disable indirect descriptors to avoid memory allocation in
 	 * virtqueue_add during page reporting.
@@ -1248,6 +1264,7 @@ static unsigned int features[] = {
 	VIRTIO_BALLOON_F_FREE_PAGE_HINT,
 	VIRTIO_BALLOON_F_PAGE_POISON,
 	VIRTIO_BALLOON_F_REPORTING,
+	VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED,
 };
 
 static struct virtio_driver virtio_balloon_driver = {
diff --git a/include/uapi/linux/virtio_balloon.h b/include/uapi/linux/virtio_balloon.h
index ee35a372805d4..17de46c629c2e 100644
--- a/include/uapi/linux/virtio_balloon.h
+++ b/include/uapi/linux/virtio_balloon.h
@@ -37,6 +37,7 @@
 #define VIRTIO_BALLOON_F_FREE_PAGE_HINT	3 /* VQ to report free pages */
 #define VIRTIO_BALLOON_F_PAGE_POISON	4 /* Guest is using page poisoning */
 #define VIRTIO_BALLOON_F_REPORTING	5 /* Page reporting virtqueue */
+#define VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED	6 /* Host zeroes reported pages */
 
 /* Size of a PFN in the balloon interface. */
 #define VIRTIO_BALLOON_PFN_SHIFT 12
-- 
MST

