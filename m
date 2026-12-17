Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524816;
	b=RoAAiXgPLUojjHRw5llTuxpGAImU/qRRbQpsv6cwJYMRL7wgEPWeQLXM0yxohzZFA9bS
	 2zpdiqUrVJSwD1f+jzoD5tI1bSlFUjNun6NsxhlvCB7ZtuUAOrsVNE0qVxDAZ5iNIv7H2
	 BTzEbiY2SrvKezQW04NPn7ljnLtAXX/VMyaGtcx+ZeIRLGiQllMMZ6Rk4+MbhXV8Z/GpJ
	 +MWg8mHwsJgY0aDR4pnQB3N4LwR6LKVRWb8wbAHbYMB8QQ1XX/F3Ajo11an5zohVCw2Rj
	 oguCJmU0y6Qsv/UDpjB/2fDrsMC6AKtHCWxi8fQTGzpIMEFloW22cgw1RXm1NzCPT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aGU0XJ6cJjzDrdKrOJ6aV98oVFaQX42LXFSND7Ex8y8=;
	b=EJQwoaygdfJhzjKUN9yx8FC7r8vtz3Q/+26nKQCljNe60Gr5do/iIR69Xiqr8JTpv0Za
	 OViLO0fuCa2QiojvlyVsMW1PsAGK7O2JVJ+1ewyOSmFCsNM+NDz3ffZL4mgvz+0MkQPOw
	 3irT0X+DGMsBFX8+FU1e2iKcIRpGjv9rchWFKVqB9vWj58KQM4u7Ja+D9vRiYbuxV35Ti
	 nfMiols4PaHzhihl2UHlFHhTZTXvWZk7BX2MC3+Srld4aoSMU+ROIP4A+PvcHimysq4p6
	 09aiK21AmLivJjY/mCGb8bulIDWj4tiYAAmJ6SzxQZ5tSCpd2DyKI+ojXUQzzvGD5Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=siloEVLK;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CC5606A32C
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CC5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=siloEVLK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524816; x=1829060816;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aGU0XJ6cJjzDrdKrOJ6aV98oVFaQX42LXFSND7Ex8y8=;
  b=siloEVLKBHfJdqBnaLPVhKXW2zS+Nhlwr42U0vHY7nhCWISzP2NFEugy
   +aZw1h8kNraj9b5IjmR+wVNjfoYI9smISbSAM6jurmnzPZ+9WQ4FtbEAt
   wZkpt1GpCO2tfb9Oj6fTZKBYS73Os4cHiUA07O6J1P5LdNliVhNRqBiLf
   ovngXXJKnITvAGLutI0lSFRGkTeXBvnjcTUNa4Oou5uHK58ZnJY7/NtBZ
   zdv+CP9SPZceuB62PCkLP9oJiAzHLzsSfcggwsIRa5NkJfKCQO/os4YaL
   lvOpgDBwE6k8NfnITa1KOjGpGXxCcR+4Bb0owxgYDQqulIMMuFAo1W6yB
   w==;
X-CSE-ConnectionGUID: MULwhRDoQcOvb90yPGNIMQ==
X-CSE-MsgGUID: 23DfF072R4GeUs+TLwhsVw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37348814"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:26:56 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:21371]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id bf7cbc93-22ac-4eb1-ac8f-dc667ed99484; Thu, 17 Dec 2026 16:26:55 +0000 (UTC)
X-Farcaster-Flow-ID: bf7cbc93-22ac-4eb1-ac8f-dc667ed99484
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:26:55 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:26:53 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 12/14] virtio: do not apply the DMA quirk to a VIRTIO_F_DMB device
Date: Thu, 17 Dec 2026 16:19:22 +0000
Message-ID: <20261217161924.1174113-13-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

In preparation to support VIRTIO_F_DMB, read the platform DMA bypass
quirk from either feature. The data DMA of a device that negotiates DMB
is routed through the IOMMU in front of the region it owns, so every
address its driver publishes for the device to read or write has to come
from virtio_map_ops.
VIRTIO_F_ACCESS_PLATFORM asks a driver to map as well, through the
platform's own topology rather than into a region, and
virtio_has_dma_quirk() looks only at it. What that quirk records is a
device that bypasses mapping altogether, which neither feature describes.

virtio_features_ok() demands VIRTIO_F_ACCESS_PLATFORM of a device under
restricted memory access, so accept VIRTIO_F_DMB there too.

The two features remain independent: neither implies the other, a device
may offer both, and it may require either or at least one of them. This
reads one predicate from both where they agree, and makes neither stand
for the other.

Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---

  - Say what the DMA quirk records rather than equating the features

---
 drivers/virtio/virtio.c       | 10 ++++++++--
 include/linux/virtio_config.h | 13 ++++++++++++-
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index 021e842ceac1..e87f2de2ff47 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -216,9 +216,15 @@ static int virtio_features_ok(struct virtio_device *dev)
 			return -ENODEV;
 		}
 
-		if (!virtio_has_feature(dev, VIRTIO_F_ACCESS_PLATFORM)) {
+		/*
+		 * VIRTIO_F_ACCESS_PLATFORM and VIRTIO_F_DMB both ensure that
+		 * the device does not access guest memory directly, bypassing
+		 * the platform DMA topology.
+		 */
+		if (!virtio_has_feature(dev, VIRTIO_F_ACCESS_PLATFORM) &&
+		    !virtio_has_feature(dev, VIRTIO_F_DMB)) {
 			dev_warn(&dev->dev,
-				 "device must provide VIRTIO_F_ACCESS_PLATFORM\n");
+				 "device must provide VIRTIO_F_ACCESS_PLATFORM or VIRTIO_F_DMB\n");
 			return -ENODEV;
 		}
 	}
diff --git a/include/linux/virtio_config.h b/include/linux/virtio_config.h
index 9b6198fdd3f8..ab0aa9a391b5 100644
--- a/include/linux/virtio_config.h
+++ b/include/linux/virtio_config.h
@@ -273,8 +273,19 @@ static inline bool virtio_has_dma_quirk(const struct virtio_device *vdev)
 	/*
 	 * Note the reverse polarity of the quirk feature (compared to most
 	 * other features), this is for compatibility with legacy systems.
+	 *
+	 * VIRTIO_F_ACCESS_PLATFORM says that the device is subject to the
+	 * platform DMA topology and the driver maps every address it
+	 * publishes through that topology.  The device performs no direct
+	 * guest memory access, so the quirk does not apply.
+	 *
+	 * VIRTIO_F_DMB says that the device holds the virtqueues and the
+	 * buffers they reference in a region it owns, and routes its data
+	 * DMA through the IOMMU in front of that region.  The driver maps
+	 * through that IOMMU, so the quirk does not apply either.
 	 */
-	return !virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM);
+	return !(virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM) ||
+		 virtio_has_feature(vdev, VIRTIO_F_DMB));
 }
 
 static inline
-- 
2.50.1

