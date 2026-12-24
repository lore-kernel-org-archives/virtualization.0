Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100387;
	b=rI7Y4RskzZjOB+mzfBHEnuVuNnryFcCTHnsRyDyyNVJJRkryEaP5qXBQc5KwhYi/x8h8
	 L92UQHX+BP0oUtmFoZZ/uC8KojUeAhNMilWO0xr7v3cVAHCm3Gp1vhon2Ct0LMCYVRcJw
	 YWx/zTPOJea7SoG+Ujn3RScuAq0xf+fEs5gQAmtCnElb6zNloAs19vhfni2WtViJhIzde
	 HDMYsphOEKIVV9WwyCFgmnrWm19O1qqdMi0Lc8+ygCM0xB7yP/6do/5UIaZWyq4evrG1v
	 Gun175MMUyMFMoyirOcH42Edsecel1riUB1+ZD2pgMuAxRu7buz2+eN+YglVdw6sqVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100387;
	h=Received:DKIM-Signature:Received:Subject:From:To:Cc:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=5vuO+x/LyUNPTz0t5v2hvXz0V5094BYnJYxIT8otrHU=;
	b=DEPCZOVomcL6Zb6VDmQuKMZ8696kWrJJd6AQlZGZ+1BQVHAoQcG2sgHLGzJ70P/KaFUW
	 S3ifma5QI/d7OVX4BEggvMp0BpwEAyZ66j/OOxYdOb3NQr02PHZQlREK/BzGD8+vyMwR/
	 /0kUa3ulSc8IHyDlhJqS7pIG+UEwb9kEhb9cSNSatbwGWv78V6r81Pzhmb4ixBmZcZPD/
	 KsTnT5qaeN5PxgnSdVmCGOz4TBO3UBOIeqNeuhJZPk6GUjnVWUlAM2SRXrDDk7d5rMkN5
	 RFPNyMflC1xGuXwl66Xab9uzEVy4fKXCbnEYB5EvvWhY3S/xZrCfrO6svUlxLoinDNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzGGXORf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883E9606A31A;
	Thu, 24 Dec 2026 08:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzGGXORf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798100387;
	b=y9pkk0Q08O2XIUqiHbnLMdSspYly3WdH44egTTmAXCV8smuVYbnHKPQ8KAJdnlyOUGI6
	 Aq8OeydBTwcpI6ySEM/s7UuP8g6aYuliGp6vLYr3UFgmMbz9HFcZTS1gCQNct/wvBDrI7
	 jD+y3V8/z0P8IndKPZ1fRGb4U6eC3cv09YCC0nzVj4BCHxfusCWwObM4C7b6M8zVjXThP
	 6QjQqlFkeiqVhjvaffapzmz36hZuUyGHEyCdZblE1hqkopsqhb9vmffRGfecM4YxXOagd
	 5q2ONYJaDZ69PusMJO+l+428E4uJLSjgsz983nDFQ5XFM91jZ0NJQufiIdGIqr9lfDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798100387;
	h=DKIM-Signature:Received:Subject:From:To:Cc:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=5vuO+x/LyUNPTz0t5v2hvXz0V5094BYnJYxIT8otrHU=;
	b=dyDQlnCwcmB7a/ppzlOcAd+ngCxFDtYWHF2uHZYJWh+ouCbin71BUfbTtzFsCSLajKFY
	 A9wh2lodl4G6mqM0w7iHYr8td4TRRJOwGx3uI8SZpiNiUsxu6HEGsBOf4KEVUZ3blm+iV
	 spXfwpEzV0vVgowfUqMfDargWg0+CUx0Ev4LP2DU4yxGVo98RWtGDBptZaKCriXRmrV6r
	 AZswQld01CRmIP++O9WSeGMhC1CblvKTmsxEDlFZNcpMErRUVqYaC/mOXxif7WwLoomMy
	 b5sY2RuZSy01UlryF2XbQ8+c6uLDRQE9YYEOiuMckuLR29MdGWH0W9DmJohJloSL0SA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 900111F000D9;
	Thu, 24 Dec 2026 08:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100387;
	bh=5vuO+x/LyUNPTz0t5v2hvXz0V5094BYnJYxIT8otrHU=;
	h=Subject:From:To:Cc:Date:Reply-To;
	b=YzGGXORfTsfnT9q5CfUvbZFIRtBqFy8VvIE3Q8jp2nHDfcTpFxwGmh7aeaAOGGnOi
	 aYb4+g+QJmlnaR39bEPMeKRXB0o97sMXQxOTfZUBB7Jks5TK58XqKg1y1y1IS97izK
	 druqnPXQJGbiZXxvSzTZvUNFfqCM16MjDdcZY4Y3hX7SQekCuy8F5A5i/OYpe/myAH
	 g3htVr4P2TAgO4AwRCGy4GO5KGHDh/6iFNFcu5mMPBwgHjnbbncctptwpMSy09LUyI
	 CVQ6ZBEq9wWKjTakc+7hhJ9cNbLHd9BhN+pude70v0oOzOad/kAFsUzg/mcPxrvk5e
	 Vv+S7+xw6Cg2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E05C157419;
	Thu, 24 Dec 2026 08:19:45 +0000 (UTC)
Subject: [PATCH] vdpa_sim: serialize vdpasim_set_vq_cb() with dataplane
 worker
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, virtualization@lists.linux.dev, 
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:19:41 +0000
Message-Id: <20261224081941.162708-1-luob87709@gmail.com>
X-Mailer: b4 0.16.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798100381; l=1723;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=AZ4ezoEE8xTeUihhasQz1RbgYiZMcx5j6YNpg8Xocqc=;
 b=MhOxjC/+7RksBwukl7rZ4cFihVP2pfDZHrA7Tm05aHtJqS7uFGJr23mS5eSMOfKQNVqI4+bMu
 dUgFkYZwO/9CCulrWjUrEcw9tr3Q80JDfp/ChBiIZwI9YOyld79OJ/y
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

vdpasim_set_vq_cb() updates vq->cb and vq->private without holding
vdpasim->mutex, while the dataplane workers (vdpasim_blk_work(),
vdpasim_net_work(), and vdpasim_handle_cvq()) read and invoke them
under vdpasim->mutex.

When vhost-vdpa handles VHOST_SET_VRING_CALL while traffic is running,
it clears the callback via ops->set_vq_cb() before dropping the old
eventfd_ctx in vhost_vring_ioctl(), and later installs the new callback.
Without taking vdpasim->mutex in vdpasim_set_vq_cb(), the worker can
observe a non-NULL vq->cb paired with a NULL vq->private (causing a NULL
pointer dereference in vhost_vdpa_virtqueue_cb()) or continue executing
an in-flight callback after vhost_vring_ioctl() frees the old
eventfd_ctx.

Protect vq->cb and vq->private updates in vdpasim_set_vq_cb() with
vdpasim->mutex so callback teardown waits for any in-progress worker
callback and updates are atomic with respect to the dataplane.

Fixes: 2c53d0f64c06 ("vdpasim: vDPA device simulator")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/vdpa/vdpa_sim/vdpa_sim.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim.c b/drivers/vdpa/vdpa_sim/vdpa_sim.c
index 97d437d..06359e7 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim.c
@@ -349,8 +349,10 @@ static void vdpasim_set_vq_cb(struct vdpa_device *vdpa, u16 idx,
 	struct vdpasim *vdpasim = vdpa_to_sim(vdpa);
 	struct vdpasim_virtqueue *vq = &vdpasim->vqs[idx];
 
+	mutex_lock(&vdpasim->mutex);
 	vq->cb = cb->callback;
 	vq->private = cb->private;
+	mutex_unlock(&vdpasim->mutex);
 }
 
 static void vdpasim_set_vq_ready(struct vdpa_device *vdpa, u16 idx, bool ready)


