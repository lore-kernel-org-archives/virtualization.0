Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524630;
	b=QiY9czG80vn/XZfXSA3tYv/nmhDgrt3373k+aHltQ7j4zCvccomuFFEksEznhVmctdeO
	 HpBjx8/4QMDjtmqV0LaepyALoJTrlX+nE0tXxJV571I+CcwbfJPKXtYNFu4/ByBfxVL05
	 c9h68H9HhrxIQ8+rZreejC3PlGvEJustNMFMcTJdHfN/mCZALshEtDcH8oVX80wJHMEyJ
	 dyWv3hLTOWWQLSuU4f98EiO3BtCvLc5Dw7xuUEeyZ0xQ7qFZY3Ig9hA6m/OXZN8inLTUK
	 qw8oZN2p/BMKk/fYptskJLMCXA0/M4iHGcSX9G8qBAsrO6MXxJfq7BjLhyNZAKZRLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524630;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QPPBfc8SzzerTws+5QiUP7RDAvmljeY1lAKHOvh5G90=;
	b=pvCMtjvUuqwG+REm4ChvxmZe3EivXhDyDe4oODXqnfyDuzr0UP/f6LRFKKDZlCAmkT6U
	 rHZOUT9KHWbuABeZ+cdMrMD97u/jk+e3xHKrceg8zWlpwRKEkQ1wCNR+Sx8mFbJmVFDVg
	 PYySLxmytPvoSEVi5E+T8nULSsNxuMTk84or9grTeng8AM51y3iSSEfvUCHDje4IzdsZA
	 UL2KHlzwS3h08tez5oU9iGPpXEcPZWDtuVdHBKG30+I1d4S/aztJdSX5ttf4MwD6fsnOM
	 RgiztuAZDm9FJXCq8k2zWdiLdpTLhg/qBFDJlS6DlZk21mhYlXjKeXyQI6DEJmrtg/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=H1dFhasm;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2657F606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2657F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=H1dFhasm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524630; x=1829060630;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QPPBfc8SzzerTws+5QiUP7RDAvmljeY1lAKHOvh5G90=;
  b=H1dFhasmipXrAPB/M/uD53aDByD0+IXhj+VS/2Ra8NhdIWH5kQr2Bx/L
   +UVYmzjgne7+iagEp7GCFTEo1L6EJeE7ycYDUYhN9yKgAv7HTJT7eSnTs
   WfXDVRh0XX8QAHWqIMYKgrJJhmUJQw4al0mBrlcHcMtDti+La0lOv8VQH
   YE2mjTOaLLmQiBBswE4KJj8sBSKM9BFwmM/6S5s7uqWwbPD5EXGUQm1Mh
   b40Ebl7XVcMJiG5QUzz1Er2ddEeMA1+TcayPcq25FAfjTgyGeMx2xFAlP
   WHf4+N32WzuWsrSN0+5ZfiCEE/B6W9dGeXu5L6PHqUYh8khTK9ZEFH4ex
   Q==;
X-CSE-ConnectionGUID: L81gv5t1Qj24RbmO616HWg==
X-CSE-MsgGUID: 7Tf9vhigRSSfUevXC7Z9Hg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37098403"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:23:47 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:8466]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 470ac196-2a7d-47d2-9737-c1a1bc985cdc; Thu, 17 Dec 2026 16:23:47 +0000 (UTC)
X-Farcaster-Flow-ID: 470ac196-2a7d-47d2-9737-c1a1bc985cdc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:23:46 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:23:44 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 06/14] virtio: add the VIRTIO_F_DMB feature bit
Date: Thu, 17 Dec 2026 16:19:16 +0000
Message-ID: <20261217161924.1174113-7-jaspwise@amazon.co.uk>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

In preparation to support VIRTIO_F_DMB, define the feature bit. A device
that negotiates it holds its virtqueues, the buffers they reference and
all memory a request refers to in a Device Memory Buffer, a shared memory
region the device owns. The data DMA of such a device is routed through a
per-device transparent IOMMU that maps each bus address from 16 up to the
length of the region to that position in it and maps nothing else, so the
device can reach nothing the driver has not published there. An address a
device type uses as a message about guest memory, rather than as a pointer
to data the device moves, keeps the meaning that device type gives it, and
the mapping does not apply to it.

Define VIRTIO_F_DMB as 44 and raise VIRTIO_TRANSPORT_F_END to 45, so
virtio_dev_probe() preserves the bit into finalize_features() where a
transport can act on it. VIRTIO_DEVICE_F_MASK derives from the same bound
and moves with it. vdpa reads the bound as VIRTIO_TRANSPORT_F_END + 1
while vring_transport_features() stops below it, so the mask drops bits
43 to 45 from the device_features vdpa reports over netlink, one bit
beyond the last bit a transport can act on.

Define VIRTIO_DMB_MEM_TYPE_COHERENT too. A device reports the memory
type of its region, and this is the one type that says a write by either
side becomes visible to the other with no cache maintenance by the
driver. Every transport reports the same type, so the name belongs here
beside the feature bit and not in the header of one of them.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwise@amazon.co.uk/
Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 include/uapi/linux/virtio_config.h | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/virtio_config.h b/include/uapi/linux/virtio_config.h
index 2445f365bce7..ea6b81aaa9b8 100644
--- a/include/uapi/linux/virtio_config.h
+++ b/include/uapi/linux/virtio_config.h
@@ -52,7 +52,7 @@
  * rest are per-device feature bits.
  */
 #define VIRTIO_TRANSPORT_F_START	28
-#define VIRTIO_TRANSPORT_F_END		42
+#define VIRTIO_TRANSPORT_F_END		45
 
 #ifndef VIRTIO_CONFIG_NO_LEGACY
 /* Do we get callbacks when the ring is completely used, even if we've
@@ -120,4 +120,29 @@
  */
 #define VIRTIO_F_ADMIN_VQ		41
 
+/*
+ * This feature indicates that the device offers a Device Memory Buffer: a
+ * shared memory region, owned by the device, that holds the virtqueues, the
+ * buffers they reference and all memory a request refers to, such as the
+ * backing pages a driver attaches to a resource.  When this feature is
+ * negotiated, the data DMA of the device is routed through a per-device
+ * transparent IOMMU that maps each bus address from 16 up to the length of
+ * the region to that position in it and maps nothing else, so the device can
+ * reach nothing the driver has not published there.  An address a device type
+ * uses as a message about guest memory, rather than as a pointer to data the
+ * device moves, keeps the meaning that device type gives it, and the mapping
+ * does not apply to it.  Notifications are unaffected.
+ */
+#define VIRTIO_F_DMB			44
+
+/*
+ * The memory type of a Device Memory Buffer region, as the device reports it.
+ * VIRTIO_DMB_MEM_TYPE_COHERENT means a write by either side becomes visible to
+ * the other with no cache maintenance by the driver.  Every other value is
+ * reserved.  A device reports the type from the moment it offers
+ * VIRTIO_F_DMB, and a driver must not accept the feature unless the type is
+ * one it supports.
+ */
+#define VIRTIO_DMB_MEM_TYPE_COHERENT	0
+
 #endif /* _UAPI_LINUX_VIRTIO_CONFIG_H */
-- 
2.50.1

