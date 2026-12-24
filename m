Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076528;
	b=ax6q3o/6fbPRNoKwt0e1CELYeRU/utOIx/Xog8YvAtJAwGF+Y0XyDzRFi3fyNxzGLNcO
	 xQL/hGcqJUj6EnpYTcdnNh9vSps5ocw/ex6vVCaRskYpxe/PKgQgwDV6Shx/JoPh6aIey
	 f6prrgTEKINcWVeHRoLmDyqKyBjNtInaDqo6SGDMLBv484qz0IQEhvduR0hcuephR2Rtt
	 mkgVMZFc9sg+TNgybBLaC2nVJxyT2hqPceJ0IOwOFHm4Ot0LdpaEXH9kT8Nb4b5/Ajs8A
	 V/KGZHHooT8gayM0z6Hwpjg5gU7ZmW3skZB7Kd9j8PvbYG0lnUObS+reEECMqVlz1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
	b=MhcLxZD59Sb/hcQF+J1zi2DTzlbgzCEzWmW0BQAwx2ChwCf0LAON402KtsLWbc7tMvXQ
	 3DHHiZ548NZUND5R7aiAYnJAQSrVRq46ZTYuAyfLTQt17UzZi9JNeO0BHbQ36ERQihHjd
	 WN0A3wwdAVwbGk3YtOyWo/c5GgLQOOTgIq1v5XVk8k6ZBtAji7PiMyUXWtP4VmhKYgbbv
	 yOXUAlTRSBiM4RaRg31Q9D/c7w067ydXmOGPNxb8TV8l0fWY3rhQrRXU3gC3scnhyUn+/
	 FX/bRSkWrmA4D+1/Jaz/jo32ak0kZ4oCwmcqCwVoomBZUut/Hqgv2xPyJ4fncADIAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTcnGOHD;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA89606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTcnGOHD
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b6202bd026so801797c88.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 17:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076527; x=1798681327; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
        b=cTcnGOHDs4TMjfhbkDGk1icOrYrzLNoTDIdj/ocWaRpdPYZ/QvVn16PsE7TL0jRYZU
         s79wFcAuSgaI0570yBGlTcRtuIQgQOc8haAbozKwBCitiIl7Nv9ViAbEPmLix/YzE9CA
         sJbkRkt/xirFkrTT3qlgyCpdvQknYGz5GY7XdCP6LpyJuZRxVJNCWlRGginDGRuTkTsY
         4r9aJlUfFiHBmbv8ZWVxnE5yMaLD5vBHgaf8Co1j63iO/qMmbd2Di2f0emq84O0G6bpL
         dguCgxZ6r+igB/YD2STenThM9XARIEpXu1OMzw86H6EXl6ils002j9l8/h+o4Y2l6puC
         Zi2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076527; x=1798681327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1qwUAZxWUtRPVVjVuPq6chTA3dkU0JStn1K86dvgIE=;
        b=bRIbCmeWYPqoTRsDRzygNhwMR65/2RUoqWcTwXkIQL0SbotWqMSnQKtB4X0b141+79
         /2seicb4KOXUPw/W0KwAvdKsD4HzEkHfeq0lUNJ0occMs8gbonK82YpjOswOJ2UkS6yl
         xkPNl2523+lQ1RQ8U6QqqOqfeOzYZ1a/LXiKwdHde79/TJMS4CIKwfWfAWSTr4hnCt2v
         IpgBY0WBGhEonMRisi9Iv/JS/BHt+dS+lweobSUJrntA+IL0O4fX44ISomufFQGDbCeS
         mzmmSjla8PuUmYQh6OaH4JZkHCdvKwcvBPTIDmDcIpuJs3zQiyurWG0ydQv5hvt7NSsK
         qzbQ==
X-Gm-Message-State: AB4q+uFBfOOrwqic1RMmmUMVuVnIokvQtZBebsk/JKq2rvCQ0hqUejsZ
	E/Y+3gwORTJjkllGqwe/XaZjNxbfGxrIe04BnyDbEyz5aNpUOK++kDsb
X-Gm-Gg: AZFdTZeXsBe1gczVdEzfkqveJ4/PFZ1/DfscYWPhezMqv21e9FpE9tGmZqbbL85k8j3
	dFwwEweWN8Q7nscyiPkus7slbRegJp5jJtWYMHKsxYp7xpVq52OLZ6lycX8WOomJyy+a+dATjB3
	3hq80bib8J0lPHLI7M2F3tVhBxgW+sy8jX8wfHlBfk10xf01+dkvs2OX9K8vU1eGIACN8Ec60K1
	oG1HVnipR6GjLofIpLUDZroUl2d9pgIcl0FSy099/DV9vQjlnxdfsolzRdmTgQLn+ePVFzinJQ4
	pBwBGTiuO6XgkUNZJUjA3gw2AcT5c4FUobDQuCc4JMb5s3SBvl6CsCAlKA/JjeumcBt84S2rlKz
	uafjs1CxrX1te93Rz10DHJgZTyvrAGsGXZdRdN4uOf3d93f+Lim2ODE+WPNKAfjckILO8E398c1
	2Yc/rBVxqjfCGpRRmm2Zm6nDEisW/EzDzuH475dv+eeWAR1aLqswM44w6jSAi9P2pGzRYnY7O/z
	wHEQtteef3cQeOIkSo3DoxXEIS+7KSmslMOuKaOjtZpdzZoP+o9nLyGhLcduumX+W259Y1rwJA/
	nO9L7lWbwLZOjIem7CKHxk5lJSwY5YEtyRYLx4Cuz/8w6F3RPC1IzCxPzLF/U0o6rEypERaImxm
	BWqtksXDaw0NQPAOhk5hNwDJ4A/7IBnkHM9i5rUww
X-Received: by 2002:a05:7022:b14e:20b0:1c4:8fe5:2f1e with SMTP id a92af1059eb24-1c9ba53fb8amr6752449c88.6.1798076527083;
        Wed, 23 Dec 2026 17:42:07 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm43914338c88.9.2026.12.23.17.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:06 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: [PATCH net 1/2] virtio_net: validate the device-stats reply before parsing it
Date: Thu, 24 Dec 2026 08:41:59 +0700
Message-Id: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223083546.248970-1-quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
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

The reply to VIRTIO_NET_CTRL_STATS_GET comes straight from the virtio
backend (QEMU, a vhost-user application, a VDUSE daemon, ...): a
malicious or compromised device controls every byte of the reply
buffer, and __virtnet_get_hw_stats() walks it without any validation:

	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
		hdr = p;
		qid = le16_to_cpu(hdr->vq_index);
		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
	}

hdr->size is used as the loop stride. A backend returning a record with
size == 0 makes p never advance, so an unprivileged user running
"ethtool -S" spins the CPU inside this loop forever (soft lockup).

The parsing also reads past the reply buffer. A stride smaller than the
record header desynchronizes the walk and later iterations interpret
arbitrary reply bytes as a record header, possibly past the end of the
buffer. A record can also declare a type whose stats fields are read at
fixed offsets from the record start while hdr->size covers fewer bytes,
which reads past the end of the reply buffer when the record sits at
its end.

The reply buffer itself is kmalloc()ed and the device can leave part of
it unwritten: the parse then consumes uninitialized kernel heap bytes
and hands them to userspace through the ethtool stats output (info
leak).

Validate every record before it is used: the header must fit inside the
reply buffer, the stride must cover at least the header, the record
must end inside the reply buffer, and a record whose type is known must
cover the size of that stats struct, which is the size the driver
itself allocates for the record in virtnet_get_hw_stats(). Any
violation ends the parse: the statistics are simply incomplete, which
is how a short reply is already treated elsewhere. Allocate the reply
buffer with kzalloc() so records can never expose uninitialized memory.

This fixes the DoS, the out-of-bounds reads and the info leak. The
out-of-bounds WRITE reachable through an unvalidated vq_index is
addressed by the next patch.

Cc: stable@vger.kernel.org
Fixes: 941168f8b40e ("virtio_net: support device stats")
Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 53 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9..b2bf34a 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -4993,6 +4993,32 @@ drv_stats:
 	}
 }
 
+static size_t virtnet_stats_reply_size(u8 type)
+{
+	switch (type) {
+	case VIRTIO_NET_STATS_TYPE_REPLY_CVQ:
+		return sizeof(struct virtio_net_stats_cvq);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_BASIC:
+		return sizeof(struct virtio_net_stats_rx_basic);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_CSUM:
+		return sizeof(struct virtio_net_stats_rx_csum);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_GSO:
+		return sizeof(struct virtio_net_stats_rx_gso);
+	case VIRTIO_NET_STATS_TYPE_REPLY_RX_SPEED:
+		return sizeof(struct virtio_net_stats_rx_speed);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_BASIC:
+		return sizeof(struct virtio_net_stats_tx_basic);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_CSUM:
+		return sizeof(struct virtio_net_stats_tx_csum);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_GSO:
+		return sizeof(struct virtio_net_stats_tx_gso);
+	case VIRTIO_NET_STATS_TYPE_REPLY_TX_SPEED:
+		return sizeof(struct virtio_net_stats_tx_speed);
+	default:
+		return 0;
+	}
+}
+
 static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 				  struct virtnet_stats_ctx *ctx,
 				  struct virtio_net_ctrl_queue_stats *req,
@@ -5015,7 +5041,32 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 		return ok;
 
 	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
+		unsigned int size;
+
 		hdr = p;
+
+		/* The reply records come straight from the (untrusted) device.
+		 * A record must contain at least the header and must end inside
+		 * the reply buffer: hdr->size is the loop stride, so a stride
+		 * of zero (or a truncated header) never advances p and spins
+		 * the loop forever.
+		 */
+		if ((size_t)(res_size - (p - reply)) < sizeof(*hdr))
+			break;
+
+		size = le16_to_cpu(hdr->size);
+		if (size < sizeof(*hdr) ||
+		    (size_t)(p - reply) + size > (size_t)res_size)
+			break;
+
+		/* The stats fields of a record are read at fixed offsets from
+		 * the record start, so the record must cover the size of the
+		 * stats struct its type refers to, or the reads go past the
+		 * end of the reply buffer.
+		 */
+		if (virtnet_stats_reply_size(hdr->type) > size)
+			break;
+
 		qid = le16_to_cpu(hdr->vq_index);
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
@@ -5083,7 +5134,7 @@ static int virtnet_get_hw_stats(struct virtnet_info *vi,
 	if (!req)
 		return -ENOMEM;
 
-	reply = kmalloc(res_size, GFP_KERNEL);
+	reply = kzalloc(res_size, GFP_KERNEL);
 	if (!reply) {
 		kfree(req);
 		return -ENOMEM;
-- 
2.47.3

