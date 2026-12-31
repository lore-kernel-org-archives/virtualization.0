Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746867;
	b=k1bfOmEAqd8GKQ8H2wQbzMNIzJP74U9au4Sbd+VrYqRm6a0idKwKS/kxlzkrjVdYLNym
	 ibXU950oVD+ue15r2pZdhE2FmwrGxQM2ZfXIM9X8YLB33pyQ6WJcJ2LABW6yD6isMLozQ
	 gvMWAllCNPpAhoCHOIZHaWeqvBerHLtLTMqtlUPphFJwnwdfMwFGZZ64V5OsS4zv/oBy0
	 0AJ0AvD9n2NIniO8pswB2fTMqT2Rd2lbdYrgnPVOtNYt95u7Ukht4dZopLaENC7J3/CYA
	 lTdeh968+iwvClnHR/Q0GTD9pNWMvJqsj++T/h8doTTQ2ha7ymSyOplXSr7siP8Wpqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
	b=0zl9WgC1X59F5nGYaRi/gz7BKZw4a1xR6M4Ur5Yff3pfja4q1k644A9zqlAwCBedOlof
	 Z3wd+Et3XHidWff41IE+kyus50A8J9liYFirlkLdj7ZBZ0NjqOJjOO38F9u+ZqoMlbbCN
	 CX8IEwJOPNqCaw9qIdKdce5ZVeYCpTieS8S3rV7TWyCYyQkHz6KOe6tnM7fECloxhbAMl
	 PdMDjVZ8pKCmtSbAxa8eqF+DXFSP2ZPPAagQrg9tVocjm2WEx8+UQ9GHUxunJRhU0gKnQ
	 Hm/Ffzi9xbcxtAaEfOz59u3JACFvxQJQEjrO5moG1ruiKw02J+ITarYQIIkNLmIhUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOibFnu6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D1D606A684
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 19:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D1D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOibFnu6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2759684f8f.2
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746866; x=1799351666; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=yOibFnu6rEL/3S4M7AT0j4t/CaK8i5ClSp9CcCTAu/Y9ftM8o83wWctMFTt7eD5uQi
         AdxXhAEGCnviAY43EeeljnJHLJewOh9Mkdv7zLeX1nEd7m6/BEfxEooVBwTqaVH+QCHm
         K1X/BES84WG7DV9G7HzJKrRBRmlGn2/9/jsHBFFfQKp4jCDK/onSKYY21ecLpmp24up1
         oUjA1AooOf2uvk0MgjLCdyakJ0++LFvaH09MIYvj45TIk1fn+2cTcRqfRwFmvQBtqYNF
         W1X5ulRc3t1h3AJEycKXqEQ3a6bP8A7ulrMhSGOmTDYqb1g6Osl36AhzoScr9c6LlSyn
         nRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746866; x=1799351666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=tXy30OeJtiRKghUk6aSk6hMN/VlmexuT4xmDqpiEniMlEuITXxYo5o23K4v50+oTRK
         Vz4q4ZKKblgWM97M6LDPuf+Ora9xx3f5sHGQl2ER7VC5/8ezhceZLWJDkMjUuuAEbx04
         He+vAjd8j4dqbBpzRmRXmuWlSLs9bQBHOMaoG9dWcvtDJPeFvzMTJCoZIJC6ho6JT7gV
         Q5X2RqiLLUSW8QtPxBpKyqJ4JpzaHjmLyIqAJsQCB5Dw/6TxG5DzLutGQ7VubawGo0N4
         gKiHDEogE7yOmUrVrmrCn3ETMFIFsVZWpU2BLB4NCgmseqRBCArqrYh6aCqu8JFvOTuN
         kn0A==
X-Forwarded-Encrypted: i=1; AL+hErG/XkylfWtMJgvO5IwBEdvHeZXMHRYCrsKoA9L6tjYh7s7EDtptxWGSPOCTWrBSNiT7wOQfya2pK997rH7QIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGzh32xNdVcLG3Y4R0NkzWgZ1k51Yc7ZMl374zTyRTZwGVIZcsi
	vfEdig0Wiqt4f4CAfcrXVffJFo7Z5w4S0Om7rQ795Jv7jTfFxyzC/AfV
X-Gm-Gg: AZFdTZd5g3VdU6cRajyhmUM8s5/IZpOBF1TsHC/eCiIwZVWGzEEgoDR8kZC9CzZvU+v
	/+lSbBNioa2sNSQ4LGZT+sJAGbqOgI5xgiD4yN6DMx+Hi/RanKVfRPWBKq5wpx50b8M/wFj8Pm9
	zQ819KL2A9jBuFGSp8jr+ppIqBALAUxbigaQDVSREvVxTSlLuFLJ3KdomENAm4XqKdBNA3+7JLb
	pBNaGo/304pfWpv9jSjmmlKdqP8JXGAzNGKrZhnQsYEwlCZC4St/1jv2gUK4NreBCcQkTDeDxtE
	dWn7erfeZR+GwDhqFT+ZlYHND40St8LCV76qJgdUeCy4xLPtIlAjwlce8OvnF7/W0cW5A74xl0s
	cX/q86w4BOrayK+GVrrK8TAAI9eW/gRQF/k55rb5ZCbDzFtKD+LxeaSDt8buJmHTYC+OmHEpVot
	pWzRax2tiASJez7lNN34jYl1CjzkAkU6Cx7NOXRDhFA5xxHxr3+wN1k/Ge5PZIxulWAYKINA6Yp
	3gN9tOr9erCTy3MDmWmSedHL7aPAlbzrSoXZ3FM3uNnYKHQo9EcL+uM37y8AdhaW1wxseEJuRCj
	rf/+i5GMfOZXNTgUj1/uiQHa7A5xWXTFzp+bIWGcyUEn2HG3
X-Received: by 2002:a05:6000:4201:b0:4ef:6649:4c97 with SMTP id ffacd0b85a97d-4effbcba0d4mr44971437f8f.10.1798746865856;
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 1/3] virtio_net: set the number of queues without VIRTIO_NET_F_MQ
Date: Thu, 31 Dec 2026 22:51:52 +0300
Message-ID: <20261231195354.463712-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A device can offer VIRTIO_NET_F_RSS and several queue pairs without
VIRTIO_NET_F_MQ. virtnet_set_queues() then does nothing but returns 0, and
its callers go on as if the number of queues had changed:

- "ethtool -L eth0 combined 8" succeeds, but only 2 queue pairs are used
- attaching XDP takes regular send queues for XDP queues. They are not
  cleaned from the RX NAPI and stall, and the netdev watchdog fires. The
  last patch of this series selects the XDP send queue by xdp_queue_pairs
  and would then also skip the tx lock or index sq[] out of bounds.

The RSS command sets the number of queues too, through max_tx_vq. Use it
if VIRTIO_NET_F_MQ is missing, also when the user has configured the
indirection table, which is kept. Return an error if neither feature can
change the number of queues, and let XDP share the regular queues then.

This also sends the RSS configuration again after resume, which was lost
without VIRTIO_NET_F_MQ.

Found by Sashiko. Tested in QEMU with mq=off,rss=on, 8 queue pairs and 2
CPUs: ethtool -L takes effect with the default and with a user configured
indirection table, and XDP gets its own queues. The watchdog stays quiet
under XDP_TX, XDP_REDIRECT and regular TX load. mq=on with rss=on and
rss=off, and a single queue pair, still work.

Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
Cc: stable@vger.kernel.org
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Fix virtnet_set_queues() instead of only virtnet_xdp_set(), so that
  ethtool -L works as well
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..21c977bbe0 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3777,6 +3777,12 @@ static void virtnet_rss_update_by_qpairs(struct virtnet_info *vi, u16 queue_pair
 	vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
 }
 
+static bool virtnet_can_set_queues(struct virtnet_info *vi)
+{
+	return vi->has_cvq &&
+	       (virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) || vi->has_rss);
+}
+
 static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 {
 	struct virtio_net_ctrl_mq *mq __free(kfree) = NULL;
@@ -3785,8 +3791,8 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 	struct net_device *dev = vi->dev;
 	struct scatterlist sg;
 
-	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
-		return 0;
+	if (!virtnet_can_set_queues(vi))
+		return queue_pairs == vi->curr_queue_pairs ? 0 : -EOPNOTSUPP;
 
 	/* Firstly check if we need update rss. Do updating if both (1) rss enabled and
 	 * (2) no user configuration.
@@ -3821,6 +3827,19 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 		goto succ;
 	}
 
+	/* Only max_tx_vq changes, the indirection table is set by the user */
+	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ)) {
+		old_rss_trailer = vi->rss_trailer;
+		vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
+		if (!virtnet_commit_rss_command(vi)) {
+			vi->rss_trailer = old_rss_trailer;
+			dev_warn(&dev->dev, "Fail to set num of queue pairs to %d, because committing RSS failed\n",
+				 queue_pairs);
+			return -EINVAL;
+		}
+		goto succ;
+	}
+
 	mq = kzalloc_obj(*mq);
 	if (!mq)
 		return -ENOMEM;
@@ -6110,7 +6129,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
 	struct virtnet_info *vi = netdev_priv(dev);
 	struct bpf_prog *old_prog;
-	u16 xdp_qp = 0, curr_qp;
+	u16 xdp_qp = 0, curr_qp, max_qp;
 	int i, err;
 
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
@@ -6140,10 +6159,12 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	if (prog)
 		xdp_qp = nr_cpu_ids;
 
+	max_qp = virtnet_can_set_queues(vi) ? vi->max_queue_pairs : curr_qp;
+
 	/* XDP requires extra queues for XDP_TX */
-	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
+	if (curr_qp + xdp_qp > max_qp) {
 		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
-				 curr_qp + xdp_qp, vi->max_queue_pairs);
+				 curr_qp + xdp_qp, max_qp);
 		xdp_qp = 0;
 	}
 
-- 
2.43.0

