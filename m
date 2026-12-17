Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524579;
	b=ovcKNaUIjoO3/WHYaiA1e8CBAR+e5XYBMFswmQNfSbJM+h9mubnV0yOSiZWCTRgoPQmo
	 to9tejTpiTZ8R15f0R5Qj+ML20SxxYBdcvhBZqQljZxrA5Gm3rF3oUR/5x3us1+sj6Ygo
	 KveAj4Q2v3vPxe9NkfsK1+9v2A+zcdcvDVw7a/YaUhjianHhGSGQe0hGrQc5nSHCs4qxY
	 +dUW7vby8FlwEbqQEqFI+XyJBy6KY1SJZjLL6x9zeL3mPKplOGMq3cRPq8UYsVTwsu5Un
	 A/z6IzLcjGoStw/vaDhMuOob89xVIG26zg1wA/NHAQndhMuM36hJflQQeVbOkSncV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524579;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=yJkb8zzkV2avxuyXcv+q293SqYyYTtD835FDsHGcTdY=;
	b=p+AFlRhN4qjPnr1Jxqm3rVTV/t62gnCBAYhL0DE3b9l5qpJtQVPOTonWqrSxkLekE7/2
	 wie3IW1B78bvCoO7HruiU5t02TKRaBjs+ql8vSW8Vqd9mxX4kHiAwIC4Xj+zOmriusjYe
	 3KyKIZ56nFkv8qAGIkMl1ZAwJyINqk+albUGa6eHkYHtEnnJrb11IGGbKerUMn50Qe198
	 7YI3mphfY5Q/tvxb5WJKWcbGAi6q59AciQ7V6CIzpQCbCAYAn9K7Ny3duuYVEwUwT7Nww
	 05wG5knSOkR8u8SqHvdTJqM8PGjtULCgUx6KeEtRdjOpVr6vftpd0mh/KxvFuSGSDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=bLMTDfv7;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23054606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23054606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=bLMTDfv7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524579; x=1829060579;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yJkb8zzkV2avxuyXcv+q293SqYyYTtD835FDsHGcTdY=;
  b=bLMTDfv7vjaX+s8iFFJu2G4vp7kBI3upLZDcD2U090QGAb2l94eQZ9Ub
   KzD6SzC3kbNepUk857bN97gmcBRD65ZEox1bx8KKS+4mXNh+PIp0CJ6FR
   nkUVDOuOXvyFNo846BXniPwZ/MWqRWnYdcEIaL/dSx12wLcAZ9J3uifjg
   VXWO9+ESKRq7+n1VX9yGpiDKMi2TwaTrNPl0FOjyqw7U0xS/ROWc/ojFf
   n8m+VgEvyTMzRQxrheBN7GycdmfYvPUrS/j6sWiQrRJZpbxWE3SEN55D5
   itNVygkvRfaPBLs5Y9pcOGdN+eSIhjcKyIOHZUF7eZb6W+IIaw0Y8Mq+T
   g==;
X-CSE-ConnectionGUID: PUnV4ZkMTUihNpkgBB2VRA==
X-CSE-MsgGUID: 5tbXRdHlQsSznq25w2wdAg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37348453"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:22:56 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:7759]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id b4e5ecb6-7069-47ea-82b6-b41432fcec1d; Thu, 17 Dec 2026 16:22:56 +0000 (UTC)
X-Farcaster-Flow-ID: b4e5ecb6-7069-47ea-82b6-b41432fcec1d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:56 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:54 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 04/14] vdpa: drop the VIRTIO_DEVICE_F_MASK example value
Date: Thu, 17 Dec 2026 16:19:14 +0000
Message-ID: <20261217161924.1174113-5-jaspwise@amazon.co.uk>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

The comment above VIRTIO_DEVICE_F_MASK spells the mask out by hand as
0xfffffc000fffffff, which was correct while VIRTIO_TRANSPORT_F_END was
41. The bound is 42 now, so the macro expands to 0xfffff8000fffffff and
whoever reads the comment to check a feature mask against it gets the
wrong boundary between transport and per-device bits.

Correcting the number would leave a comment that has to be updated by
hand every time the bound moves, and we already missed it once. Drop the
expansion instead. The macro derives its value from the bound and needs
no change.

Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/vdpa/vdpa.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/vdpa/vdpa.c b/drivers/vdpa/vdpa.c
index 6455f837dd26..c8649ccfa05b 100644
--- a/drivers/vdpa/vdpa.c
+++ b/drivers/vdpa/vdpa.c
@@ -548,10 +548,9 @@ vdpa_nl_cmd_mgmtdev_get_dumpit(struct sk_buff *msg, struct netlink_callback *cb)
 
 /*
  * Bitmask for all per-device features: feature bits VIRTIO_TRANSPORT_F_START
- * through VIRTIO_TRANSPORT_F_END are unset, i.e. 0xfffffc000fffffff for
- * all 64bit features. If the features are extended beyond 64 bits, or new
- * "holes" are reserved for other type of features than per-device, this
- * macro would have to be updated.
+ * through VIRTIO_TRANSPORT_F_END are unset. If the features are extended
+ * beyond 64 bits, or new "holes" are reserved for other type of features
+ * than per-device, this macro would have to be updated.
  */
 #define VIRTIO_DEVICE_F_MASK (~0ULL << (VIRTIO_TRANSPORT_F_END + 1) | \
 			      ((1ULL << VIRTIO_TRANSPORT_F_START) - 1))
-- 
2.50.1

