Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097770;
	b=NwSmqRys1Hj9L2/Gt1lb6U39Ier+b040Sfg/cUY6m1WHJSj3uyCDuDRxnE8Wa+d22J+4
	 kMFiXevO0ncn1X7WeLnMPsW3i4Rp44TNxwanPwzHZgmQdrXvm8Jsr/R+ht3SQYOjFeuIo
	 445B+gO/zY3BoXcv+VqvJyQ8vLip5TDfhFa9OPF86bkAL0LDASBqDk22T0by0NzIEkwi9
	 gKiSn3ZsCnwjprPbHg/ZdvqxUpPorZ7w/V0WnQj9biA6jDFvlSh1JiFhhFwkdDNHS6iYQ
	 R7Buc76xjxOBdYG7LBBpQUHSxyBzId0UkmVUpZf9VwJ4k7G+eLIMPuudiz3TYINS0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097770;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=epGaH7Vg/2hhRgwzUo680J805XzTWdU3VUrwQNH3p9A=;
	b=wmI3v6FxuUN6x27dj9zcnSCW7ofsU3mALkSAnUXDyLDYjX6A1haOH+cMW3002rJlfsVJ
	 Dun0pDgL82K5DKdcxEHl50r8OJ3lxAPt9RPEkTFjL1IpM4XC1YV2h5dAS6HWYMjZHtrcx
	 bJU7SeDjrwLzRHyQaB1u9mzlGn/PaoVuI6sxencvHUeVc8vQGbOQ/NFu395PVnN+U9v6c
	 NGLL6UeHXf+aQ9eRYzLjHb0gawyhpTLpK/kqxJyNe0MBBpXjWpRyzz6vLkPk7/pwEG++y
	 fDyib7AXepWm1c2Fl0xwMEpUL2jkrAFxNx79wV9G6/ZO2Q+hGJen2dI/xlLzdkrqvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iKicOTo5;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E0C606A333
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E0C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iKicOTo5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ep
	GaH7Vg/2hhRgwzUo680J805XzTWdU3VUrwQNH3p9A=; b=iKicOTo5ZUnvZPMvkV
	l+2ZwmPfiLV1/6eeK3QDqgyWAo4IIErZaMc3K7R31CBPIA7eKfElF4+KeME6QVsh
	m3ipsNo0pIiXIOVovBmblVi76b2kpVgJoUv35mbzAcZ215MZmqCyGiizKdBsfSr9
	W/PkTUtQYTMYtTVeS0aUqvAdU=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBn46Jbyyxrc8t1Ng--.19453S2;
	Thu, 24 Dec 2026 15:35:56 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev,
	linux-spi@vger.kernel.org
Subject: [PATCH] spi: virtio: reject short successful responses
Date: Thu, 24 Dec 2026 07:35:55 +0000
Message-Id: <20261224073555.1581786-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:QCgvCgBn46Jbyyxrc8t1Ng--.19453S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFyxXr4DKr1ktFWUur17ZFb_yoW8tw4xpF
	WUW3yYkrs5JF42yFW3JF40qasxuw1kAFy7Gr1jg3s09F1rKF1DXFy8KFyjvFy7JF97Wayf
	tr40qFn8GF1kuw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5AwxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Rzv-Wssy1wUdgAA3N

virtio_spi_msg_done() discards the used length returned by the virtqueue. A
short response can leave the zero-initialized result status as TRANS_OK, so
the SPI core accounts an RX transfer as complete although the device did not
supply all requested data. A spidev read can then return stale bytes from its
RX buffer to userspace.

Record the requested RX length and convert a short successful response to a
transfer error. Keep an explicit device error status unchanged.

A QEMU fake-device test exercised short successful and error responses with
the driver and SPI core. The driver and full x86_64 kernel build passed.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU fake-backend test with baseline and patched driver; test module and full x86_64 builds; checkpatch; git apply --check.
Verification summary: https://gist.github.com/shaos26/828b33e0dc1871ab8e62d7e81e9ba174

drivers/spi/spi-virtio.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 76d73d4a696eb..cc4694208a2b6 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -29,6 +29,7 @@
 struct virtio_spi_req {
 	struct completion completion;
 	struct spi_transfer_head transfer_head;
+	unsigned int rx_len;
 
 	__dma_from_device_group_begin();
 	struct spi_transfer_result result;
@@ -45,8 +46,15 @@ static void virtio_spi_msg_done(struct virtqueue *vq)
 	struct virtio_spi_req *req;
 	unsigned int len;
 
-	while ((req = virtqueue_get_buf(vq, &len)))
+	while ((req = virtqueue_get_buf(vq, &len))) {
+		/* A short response must not be mistaken for TRANS_OK. */
+		if (req->result.result == VIRTIO_SPI_TRANS_OK &&
+		    (len < sizeof(req->result) ||
+		     len - sizeof(req->result) < req->rx_len))
+			req->result.result = VIRTIO_SPI_TRANS_ERR;
+
 		complete(&req->completion);
+	}
 }
 
 /*
@@ -214,6 +222,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
+	spi_req->rx_len = xfer->rx_buf ? xfer->len : 0;
 
 	sg_init_one(&sg_out_head, th, sizeof(*th));
 	sgs[outcnt] = &sg_out_head;

