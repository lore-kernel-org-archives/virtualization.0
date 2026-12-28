Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469658;
	b=YKT3Bhw1Ul4Czny7q4u2S3IGgubAuuetFw/qNr+fTyAksnd9gTr2Nb0ER/7OZ5BZRK0F
	 2w+HIe/cGWIvpU/V9yKb/HKfZ3zJbmcyElnxMLfdhTvcK7bNhqCsKKhPKdtXn7t2LTjMN
	 a/eIJJ24GBAsghPHiZFnezFBtQvp57R00cNM9Z4HPk89ASDvWYyZHOuzH9MCO0rGxodXE
	 9I2WMu1Jhml/UaQZYCZ0yiL0tVyXo++qpBl7E+66oTt59dQGoy3majG1OfU/RBED3h1cJ
	 /S13Axl2HasuTPYei7RZJISUIOvwUrbY+nUidUWYHYE9Armg5k+MmMcHjB7yUF9GfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
	b=tFK04H4+C0X0M6sFwyschnZWVwHr2LQtVKiEjpwy941aZlT/KcVlFoVpw3eSYPE2tFKl
	 PYGo49ise+P4T/FGPfUfXL4D5H94O/DQXTbcIWgLH1owI5YRycPyZ9HGoSPv3S1gPRIJN
	 yN74CRO7InFkGbODyoFs5mNL+xzGrOlPsBz8Oj6yPJDDnACJbBROL2HNGiw3syYEK6AVQ
	 Uq9JxoqxwngPa7E8xWDCNE2CFF1TaMqh2zu0ziQQcznF1c+23mF3n50fuulqcsVLHHiSI
	 wZ6oLxZk7nZmHrhuG0CvfKv1WilLSqqabACGKgxornlW5X52H9Sk/jiyUJyQMsTUvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKSt078k;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821C6606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 14:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKSt078k
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so37597495e9.2
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469656; x=1799074456; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=EKSt078kmn//mB1b9wD3x+ZctrBgxMprISJSRhQquUpqfOOKDs1ZS/4SlJfI3t0MLA
         XSuX8VlnLdqoHTzlwbYiWH8zbPwqd59fOv0JQVDD6oz/kjR6naIA1sWPSqaLwIPwz71z
         DFhRg6aI0vO7GU5p3xpsOpi1LfIH1+IKgY/kMOHCa8x9ePqMYvCKWZTQv2cHiFOOBCH9
         N3+H9BYPw0uVzP7GvIeNRS32bSgx3gjzoyzgPcXFN33ITvg87EceAh0BtPiB6nbqYJvF
         mp0C5pwiJbzjY/rVJLQEI9fXkogoo2hZP4teImYGBhV2MhYSGrB3ZH4ZC9uxyfqQ/Err
         2Igw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469656; x=1799074456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=OsQneScdlwBwsQWSkXZNiSHGS9oTp78SZT4q1G7hlLAonXkh18P8/qC+SQ/33IClYs
         p+RLawjtMMqwGzZdMyN2pYWBjbghQtVOJnW4lLP6K+rxf4Pqv68o8kLpGe/teiWipCl5
         Z9Pb0lso+E4NWqNLGqo45DdzpEAdgAIE6lqx1BsNMlAwgkhw7c/3eerw93gwYN7GY0G/
         B2GSMMsWfVtV/8dwu8ALFPkuuhLsMy1GcAHMu1Dx9DgySklN36JbWVz269cVGhldQtxv
         F/RO68N8Zp5T5m/iuyOdqolJgpUXmwK3mjDdM0Nh8uNdEPnbpOlR8vc6NsS2vFGRUZFO
         GscA==
X-Forwarded-Encrypted: i=1; AL+hErHJAUPVytfcV3OQEllbfhTgsqb2/rvUiFtRkeKKaPnHjVVwAWf//XPYO3FQ3qjmuuhGQs2W31fyb2gijqFUhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFPG3JYg8f8gioRc7Zz5aocnKBrETP8fo1jYJAJMCNZ4c0yy5Pq
	SL1Rh4nqusZbyVAsV15jUCsr4Lv9nlp12HE9QVcXHzrCoBdH71hj55eg
X-Gm-Gg: AZFdTZdP3DyXnetW5A6CIHoxeep2kIhPs6VCYC3B/BYF4qhdGlnCBNrG/bWiVcBINlk
	OJRb09sNMjyBWnWHxnxK8rrd/hSX15GWCBKTgMdN+Cwvy/4EwYEyjnCulnLJD+ZQ23rneZsBWuh
	di9i2TG20X1kgwf93Vepmclr2O664nw/RPWL+ZZckx3qo9w64cy269ojtnqg8TSofv6UZwcvKvD
	c3sI6xBzmyIECpp/fmLb6wsbeQ2gi2mHbqYnwKW8L5mb6DNQBS8euFYA5zuoKht25zEI3f8IDff
	J0cUPfozxlVUM4twBEbOSmvgVKMEGP40BASKAcu1GwqUwbu3+U+8grsswH5f7TsPytzoHNoI+px
	jea5ZSWQTIoppW6Nfpy5XFQ5XP83OyT/rzMM8hehBw6gFzk8OdkD7YssmlZDp/QvSd+Id4+KcCr
	BFHu6e85ZKv+SoRh1YvTiUFh5TFuu4EmW63Sj6YrSAmYYvvZMpxK2JQ+P7ALpPtXvkLN+gXDmGf
	MNmBk1QwNa4SSaRM5fJWqvnNTGFZzEJUb51WcW8uXmKjuyr8LORDjtwD1Fztyzt3Lvl2Rx2b+zt
	7HV1vUxFIxR7DHiWUGn4I+KOCs63JvLWaeiOHwCPyVP2VyFX4bsBbVQU46q3hU1fOyQVNyg=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr322090185e9.24.1798469655858;
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm706914785e9.11.2026.12.28.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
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
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Dust Li <dust.li@linux.alibaba.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix out-of-bounds send queue index for XDP
Date: Mon, 28 Dec 2026 17:25:29 +0300
Message-ID: <20261228145343.299794-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue
pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
__free_old_xmit() without this patch. With it, XDP_TX works and KASAN
is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2b58b7e4f059..ac87a87574ef 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	return 0;
 }
 
-/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
+/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
  * the current cpu, so it does not need to be locked.
  *
  * Here we use marco instead of inline functions because we have to deal with
@@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 	unsigned int qp;                                                \
 									\
-	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
+	if (v->xdp_queue_pairs) {                                       \
 		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
 		qp += cpu;                                              \
 		txq = netdev_get_tx_queue(v->dev, qp);                  \
@@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 									\
 	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
-	if (v->curr_queue_pairs > nr_cpu_ids)                           \
+	if (v->xdp_queue_pairs)                                         \
 		__netif_tx_release(txq);                                \
 	else                                                            \
 		__netif_tx_unlock(txq);                                 \
-- 
2.43.0

