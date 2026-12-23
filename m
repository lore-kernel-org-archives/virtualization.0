Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014957;
	b=xHeu3P2TaEilYTPFsANMpXmU9N+JWTJbIOSVFtZZBOhaACE/6Qyfi2HbR4KuxZogDsDG
	 PyL+3XcoipFgmPB5ELe8YogxDOMAFs/P1WR/PqjrgkCAtMIW4vOkBqCyZjHcp4/qpAR2X
	 MDapa6QanBmu51SMzcuwuXc/akmGuUuV5xJUVqvzlg6PLVjvxosnFxJA13HJi30nxOfB0
	 gjwAYyWvdbEMatPn8WcOwIXHxFxuG7PyNWXfTCMHg2WEANSMWs8ilBmsgOZ6L46Q2asgi
	 yRYynSHYn8uPutrxbyBqT2FVkMAOEjygrWg459LF2+utKCyONtq7KaH+k7NfSVXvRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
	b=3twBTHIQ70CsJvLw6yy3duIcsrUUVk6wMchUBWQeu7VZMIdkkQVanCdu0i7QbjriaCGT
	 bC/JHg64LrrIN85Rg9wXQz0qlURjoXT1nRHBA/VoZkFebyChOR+zZb62qW9rPIQG8CdCP
	 NzhDgXECNzFBNC4KReOp2lUHXydYDuC90FopCZUqCK3UMl3308AFuV9KZWRuvOCLrMrik
	 VIf73hIZOpqd31So3TjQp9eWDWe1sVzlxkNd0gD9bkA/MruxVGYzMt32/x+EVAWbJU/xl
	 eSJBk5Tccuy8SKZ+PFhRUfakhjRnFzWzgu99WM69/ePs+UC/cL/uW3Nem3nGOJJQMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NheZQhi/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD226606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 08:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD226606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheZQhi/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so1866579eec.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 00:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014956; x=1798619756; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
        b=NheZQhi/3gvOQPbf59KRY7PZUzyyMapdP4gEaenWJQiIqqyKMSVDqqEQ289VxcI+F2
         5Orve3yujfE2lVu+lfu2LQu+Z4PmFForogt0N+2SPIvHdslqd5gDPgP9bft8Pzgt9gUP
         eN++NsduVOO4oSoXo2+arZE6YYwDJCLxv1ByLkXCLx1fz65byel8eiVh8kj1cVyCpeYP
         ArU47Uw6ORZuRzZMqWWLESnd4mlb71qGwa5jQQicC1PGVucSyaRIpdT1hYP/HJ2x9g5o
         egYLJVvAQliHLkwGYgqNl2KSWw+QaUCNB367z5EUNn6H8OLABA7V8PFcA67KHnVf8pOF
         yXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014956; x=1798619756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
        b=z2dBRx0xEvAejURcJ8Yd0/yxcioi3AK0DadPfWD8rlZP+I+GoV8+7c0xaSo7C30S7A
         O7sjtETB3vD5C0y/noO03dAU7zGHIvR0ZjPDIXLAuAJ957rTFj8p+0URB/s41ou1Fw5V
         XB5hTSoHCB1ZPYhno6qEfjQbkUTpATxDz7410Mfo16N+Zv0stM7/ajgUr6el5L+EVzYN
         RxvLsz90HcdYOvEf79vrsgieAo8XyQGwm9NrQygE2weDXWqsU5Ba9PVxydJQj2H3O7ZB
         Ih64iUZBvKNefq8a9sL4GGsX6nR6P6uDiweFIKfjELJ8oNWQoMSMMfZeI5bMbi2dv71X
         PW/w==
X-Forwarded-Encrypted: i=1; AL+hErF8e/IMZFXeZK8VX+gUapS7W3w8WiXDvYYG1cgz1+PBojpryGaC8Wf7O2cCDpYbCXb1WTne4USV31rL4WHRgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvRSQiE2OLExa9Ahite/Rs6vatP+WOuJ6txHA+UJzUCXMhLaok
	kY8gesd3po4ndB40bYxYolIhGUGL2A55OEeymjO38dW21FzZUw26s+Rr
X-Gm-Gg: AZFdTZe4Sj2KSSwx2Hhrjj7sy1UYhGIzD9tgDPV8MdLE9wp+qFTGhk6698C9azOAbVD
	xFmxB6iXo6hKbck2+ykg2jYw5gfUGp9Ve205AK6Uk3icfPC0VTSaBR64b3J30a0IOawfUmXv7oB
	ClYvudi8b5+6LPgq8okUCsABgm36A7WNxRX2H1HwMwIIgZq+o0D2w42fMyF3L6z0B7wtQUVBUQZ
	v9fem0DQVwcbSXUvdxvoj8yFekQZz7HzYlft/fWYzI9pHtxJxwH3/XL4XcoyLRECbVc+o24L7WP
	FFMwtbhrWGRzMx2s0eGsF/y9rWRIN5zumTiHArC8qs9FmGcHNzEnG9/Dg6/BEtZK5+wup8TN7ak
	uik401AtztsQ7sELpnAB6GeIDkKBZbONQ5/Q+JCv8j6WUa+nvNb2xlTAmDT7zcwg8R655DhlN1v
	DiHCOi5nK6T6gb7z8JD+L81MUmJB+uW4T9Ej8Ir5SNwPPmIQHF/F6WXViHC2cxGOUiTaD2m6+hC
	QDGQUMulxTOyIt90TDOnxCcOTjW2p0YEcmKD38N8mCI9pb9CFe8EE/QUuzRhIZuGYWtYycYdxit
	HLED0h5kkwia+hwYnR4v3jTzp8jYs6HXGH3pbu+2K6ny/uMcvm49VFykmhktzdYMnm9hWs5Ltv3
	x54xuZ3kC
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr7363647eec.1.1798014955752;
        Wed, 23 Dec 2026 00:35:55 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm41987128eec.19.2026.12.23.00.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:35:55 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] virtio_net: validate device-stats reply record stride
Date: Wed, 23 Dec 2026 15:35:46 +0700
Message-Id: <20261223083546.248970-1-quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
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

The device-stats reply records come straight from the virtio backend
(QEMU, a vhost-user application, a VDUSE daemon, ...): a malicious or
compromised device controls every byte of the reply buffer, and the
driver parses it without any validation:

	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
		hdr = p;
		qid = le16_to_cpu(hdr->vq_index);
		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
	}

hdr->size is used as the loop stride. A backend returning a record with
size == 0 makes p never advance, so an unprivileged user running
`ethtool -S` (or reading queue stats) spins the CPU inside this loop
forever (soft lockup; no lock is held, the damage is one burned CPU per
call). A stride smaller than the record header desynchronizes the
parse: later iterations then misinterpret arbitrary reply bytes as a
record header, and the header fields themselves can be read past the
end of the reply buffer (p may sit anywhere in
[reply, reply + res_size)).

Validate every record before it is used: the header must fit inside the
reply buffer, the stride must cover at least the header, and the record
must end inside the reply buffer. Any violation ends the parse - the
statistics are simply incomplete, which is how a short reply is already
treated elsewhere.

This patch fixes the DoS and the out-of-bounds read. The out-of-bounds
WRITE reached through an unvalidated vq_index is fixed by the next
patch.

Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9..322d7fa 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5015,7 +5015,27 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 		return ok;
 
 	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
+		unsigned int size;
+
 		hdr = p;
+
+		/* The reply records come straight from the (untrusted)
+		 * device. A record must contain at least the header and
+		 * must end inside the reply buffer: hdr->size is the loop
+		 * stride, so a stride of zero (or a truncated header)
+		 * never advances p and spins the loop forever, and a
+		 * desynchronized stride makes later iterations read a
+		 * record header from arbitrary reply bytes, possibly past
+		 * the end of the buffer.
+		 */
+		if ((size_t)(res_size - (p - reply)) < sizeof(*hdr))
+			break;
+
+		size = le16_to_cpu(hdr->size);
+		if (size < sizeof(*hdr) ||
+		    (size_t)(p - reply) + size > (size_t)res_size)
+			break;
+
 		qid = le16_to_cpu(hdr->vq_index);
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
-- 
2.47.3


From d3bd5e4e6809d64e28a5d59fdbe4aedf7e7d8d81 Mon Sep 17 00:00:00 2001
From: Quynh Anh <quynhanhhh75@gmail.com>
Date: Wed, 23 Dec 2026 07:22:00 +0000
Subject: [PATCH 2/2] virtio_net: whitelist the vq index in device-stats reply
 records

hdr->vq_index of a device-stats reply record is not checked against the
set of vqs the driver asked statistics for. vq_type() maps every even
qid to an RX queue and every odd qid to a TX queue, without any bound by
curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
queue slot in the output buffer:

	offset += num_cq + num_rx * vi->curr_queue_pairs +
		  num_tx * (qid / 2);
	...
	ctx->data[offset + i] = le64_to_cpu(*v);

The output buffer is sized from the requested statistics
(get_sset_count()), so a backend returning a record with a large
vq_index makes the driver write the 64-bit values read back from the
reply far past the end of the ethtool stats buffer. With all device
stat classes negotiated and curr_queue_pairs = 2, the first write lands
up to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index
up to 0xffff) and the value are fully device-controlled. An
unprivileged guest user triggers it with `ethtool -S`.

Only accept records for vqs the driver actually requested: 0 ..
2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
when control-queue statistics were requested. Records for anything else
end the parse, the same way a malformed record is handled by the
previous patch.

Since the introduction of VIRTIO_NET_F_DEVICE_STATS support (v6.10) the
device reply has been parsed without cross-checking it against the
request, while the same driver carefully validates other device
supplied data (rx buffer length, num_buffers, ...).

Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 322d7fa..065359d 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5037,6 +5037,21 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 			break;
 
 		qid = le16_to_cpu(hdr->vq_index);
+
+		/* Ignore records for vqs we did not ask statistics for.
+		 * vq_type() maps every even qid to an RX queue and every
+		 * odd qid to a TX queue without any bound by
+		 * curr_queue_pairs, and virtnet_fill_stats() then uses
+		 * qid / 2 as the queue slot, so an unvalidated vq_index
+		 * writes device-controlled values past the end of the
+		 * output buffer (which is sized from the requested
+		 * statistics).
+		 */
+		if (qid >= vi->curr_queue_pairs * 2 &&
+		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
+		      qid == vi->max_queue_pairs * 2))
+			break;
+
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
 
-- 
2.47.3

