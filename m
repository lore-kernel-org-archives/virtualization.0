Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524604;
	b=JtrmNh56LJamhBGCeHAPAoGHagugGdSnswQt985beQn70QWUEnGkM0ruOovrpb5PTkM1
	 IbwRW1D0qm9C0uQUeyjRuDFxZ9kqM8L47zG1xGZm0zjSKEPebNPF8/XKbZGnLpKB5eKNd
	 DxKteaGsvv2e54D0vejxugi39zJP6cbUbw3MRe/wzWRUYToC2gr+SzrvBrV+MCdW0XYP/
	 64UjmjlimH8vR9k4crdy3YZ88jjSVOv0+gJM28scky59OGjKe0sR8U8sF1WaYKFm+ZUIv
	 k3PrSSRCJ1Z3NzUvgBRZmda+OsBTgAwe8a3iVjywGYMR/yivtIHLq9F4A1XOyLkd8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=wfFOBAUrUsesKkZ7XOSvtSPoH//BMKWvsGWWlHDkWpc=;
	b=g8vjpwkKGqEo8P8emdLQSIo7gmdSWtOc4OJWn3ZY1hXTTCDz3F3kPK8lpjoPcQX7HFjA
	 Fyz1E7G/A2I80QbWGm+S7Vygo9onuNdDKOO2+VOKcMvpy9Pne0aaJ955fV2xDXg6K7CcK
	 egXfkzYuLBVKecJyO104WX06NhM2TqTEUo6QmkoENFl9n8Dyc787RR7M04fRtxjMd54OU
	 bFFGI/BiCH+boiknOW/p+ls6Ea+/+lS94Az2gBClOMiP9Czi+s7DEo4Gd2Jwfz3ip1pf6
	 /OJJDr/oeNt1Nl+skuIanWiMC6bBBg/77FjPzCi490sU1jtRZuUCGFk6+GIr0FoAsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=hG5NEXeS;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B43D606A331
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B43D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=hG5NEXeS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524604; x=1829060604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wfFOBAUrUsesKkZ7XOSvtSPoH//BMKWvsGWWlHDkWpc=;
  b=hG5NEXeSq6WP1HBrRXQt7oGFOaKf+ntq1K+T+oqq6ilDN95x8gZeUfvy
   JeTB3l0Q18oM2T/+JGIlsBqhWudAKP9Vyz4kIB3M8Imsgap7AIY/m9UOu
   LE5liDmPgu6gq4NuQF2K32Q3jS+ME1ieGze/hRpOzDTYRLFKudqkkdtoz
   jRnJcNNKH3SK00gGcT3JSAl5qDwDwY+C+hMJpUo88xBOy8e90fGWarRt9
   QiV6b7Ywr2v9FYFkOi3unrftL3MZho2YMaVVerw6cyRfobNs2N3Dl08YO
   CPAy1g553dVNR6WtTc8b+OrWhn89kAK3dIl/1Tv2nsNDBDGHROUSaA0/5
   A==;
X-CSE-ConnectionGUID: M9o5MkzPQe6aLruv1h6HIQ==
X-CSE-MsgGUID: RajX7e8WS+ylkpt2DUyS3g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37249241"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:23:22 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:10468]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 5dc10d55-7614-4332-96d9-db07c4eea6db; Thu, 17 Dec 2026 16:23:21 +0000 (UTC)
X-Farcaster-Flow-ID: 5dc10d55-7614-4332-96d9-db07c4eea6db
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:23:20 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:23:19 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, Halil Pasic <pasic@linux.ibm.com>,
	<virtualization@lists.linux.dev>, Alexander Graf <graf@amazon.com>,
	<nh-open-source@amazon.com>, Stefan Hajnoczi <stefanha@redhat.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 05/14] virtio_ring: return -ENOMEM when a packed ring mapping fails
Date: Thu, 17 Dec 2026 16:19:15 +0000
Message-ID: <20261217161924.1174113-6-jaspwise@amazon.co.uk>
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

Commit f7728002c1c7 ("virtio_ring: fix return code on DMA mapping
fails") moved virtqueue_add_split() and virtqueue_add_indirect_packed()
to -ENOMEM, because virtio_queue_rq() maps -EIO to BLK_STS_IOERR and
the request fails. We still return -EIO from virtqueue_add_packed(),
and virtqueue_add_packed_in_order() copied that when it was added later.

Guests that bounce their I/O through swiotlb (SEV-SNP, TDX, s390 secure
execution) run the pool out with enough I/O in flight. On a split ring
virtio_queue_rq() reports BLK_STS_RESOURCE and the block layer requeues
the request. On a packed ring virtio_queue_rq() reports BLK_STS_IOERR
instead and the error reaches the filesystem.

Return -ENOMEM from the packed unmap_release paths too. Both are reached
from a single goto on a failed mapping, which is where
vring_map_one_sg() already produces -ENOMEM.

That way every ring layout reports the same errno, and the block layer
requeues the request instead of failing it.

Fixes: f7728002c1c7 ("virtio_ring: fix return code on DMA mapping fails")
Fixes: f6a15d854986 ("virtio_ring: add in order support")
Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/virtio/virtio_ring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 4b1757900c57..887936f706ac 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -1834,7 +1834,7 @@ static inline int virtqueue_add_packed(struct vring_virtqueue *vq,
 	}
 
 	END_USE(vq);
-	return -EIO;
+	return -ENOMEM;
 }
 
 static inline int virtqueue_add_packed_in_order(struct vring_virtqueue *vq,
@@ -2005,7 +2005,7 @@ static inline int virtqueue_add_packed_in_order(struct vring_virtqueue *vq,
 	}
 
 	END_USE(vq);
-	return -EIO;
+	return -ENOMEM;
 }
 
 static bool virtqueue_kick_prepare_packed(struct vring_virtqueue *vq)
-- 
2.50.1

