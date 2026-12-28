Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467149;
	b=VurZYQp5k+alvqkJkWB/oxlc9HGuLYVsiq45++PrmWXldXUvTduMoniwntcgH+Ak+k49
	 tPv/niBzumBGqCmPJfCTR2aBmORdvUvSgD9ObahRK2BNSWGAhfLRcfPkBsicobg6H+tB2
	 qBesRZy335XoJ1gieofspyeoYZeYTt7NFC0i2fFavmjLRcyVdYXqz5EUazCRWRMB8AtmG
	 /2HuFEaFaoVm/ryCfabqUGrdFo84cgEMmedJNakLZscSPxNYffYqLQ+IR5/Enxnfg01Ko
	 hZwT8sPT4HudavLS9BejPy0RQSFsacMSmumfhRarwijDCcmvm35E/kDw0UJXeY3YUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
	b=ReJkqRCTtmuL/Mp6PmtxH9CyLHvyvEN+hgZXovoQnQq7Gd2VrVygwGtAeuzJvu7cNjjX
	 NCA2uB/L+w+KCVzXGC8okT0wgoN6nSF05U2VV2junfCkLq9l4kgXxd/nHhs5cO3ZfkA+X
	 U9PE0IsjjEDUHr9xOaYb6+GCm9hK4AFkLeatzvf/nAv6WSkx+Pwk2CkG2jpvNUPo4Fdeh
	 0Xe78yzHMj9LPNnfwnpuseOX7O3Ljl4BExIf85bcC5SS+wrzF/PaPWHGkxQ+i+M3wn2g3
	 J2yxicw+Fk2JQJ6VWGx9Pvb8Nfmj9Ni/GMxhCrsbd4ZdRf/DaO3g2EbtmNLwD1s0dOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvQiKCJG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A49F606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 14:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A49F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvQiKCJG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so39276215e9.2
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467147; x=1799071947; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=XvQiKCJGEYIBoDuPa1BHs0VATnhOoRFb0PqEwLi7EVb03A3lWeCjsnxJmvCwsoVGyF
         mAxOEkifxIrrst8AuXHYY7loT7k9nTFW16oRZYgL8nXtRTpchgxSu//uWliC9V4WQeNP
         fr6/VJMdBHcj12pWkcdCPDpsyUn3aeSF74JgJ8Ik45r3fKPDutlf8Ga/p53EN35nXzZl
         b67+Wymw5r/qhr7wEyxFuHhc0XCNbmPWUdOAVWnFzl+qMGh/ItIjPvg4VYlYyuLbxh1x
         fQgW4kVgpkW5izjc0xGTqwLjrnnDrOTASF+M/ke2ycBqYC1frphFw6LW8a26/TKO7+Uw
         VVqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467147; x=1799071947;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=vU91NjW5dEDRf9xvPA5kqo2gktdsr3FONuiKeYARkJQCJp9STIRtXTE9gqzsI8zqtj
         SbO9rUwVhXMi9vo4iuL59G/pAwelYoxo5ksuR8k/yeLY3ex9Y/HcWfmI1K5ZrqM2eN85
         bYkGA8h0JDn7gf9VW5ES/0FFqO8Wm5eE5zZaFy7t58jtJwzlZuvadM53r9nk3cNF9p4H
         U/OH0GtsAuZt7pojfYkk8in0+SdDEEd2wGX0vboSXPWwy+PsRjYnf9+uA5/wcgQHzsOY
         tAjWuFo4HVPgE6dIKSsQKt4RnQFXopH7f8jbJV54FdE/o5Nq9IQnoFX0UZ4bOcj8LjnZ
         pKzQ==
X-Forwarded-Encrypted: i=1; AL+hErEaYF/ixVb9kYX3dPjgIxhz7fqRrU1FIEU3ktc5vZGYC/ffji4wLy0qb8QMqoVdpEZSjp/qhIb3T3kLJTSbfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGW3uLYxtwXA9ElCsNqQ3sMti9dyKaSiUSZxjuLYAxmSYhNggrT
	eLUMNo1hyQ73UJfFA1V3DoTGavaSPGku67Hbuh++1EYH9SLXoRTJJ34i
X-Gm-Gg: AZFdTZdCGdY/TECnaE32U9iWZYR0XvzJTtzbJujy+EOKiFm5OT889R7VYQ/bBAGaMOG
	p5UPdgtdv15mJ1OUi3RwHIxnW+Z0t9iXfsbzk/OzwdXmjLShNKB2C6xSx5ZXtTy/68JjcwZuolt
	Rsq/EWUmqnSllawN35A1v4M5veMOvRvwAQGcQcw36M2Nhsl1m6wS68a3eCSEVMn6OrKQo1Oxg/P
	b/wMqXIMIfXzFO+0r6G658SWCWTL9M3bRZZhuOy9yQnz+10DLOoVzZfm+UhYkjjA4yX/rJURuk4
	rNw/S2cK5LZlSqAJtHaP6JuhlveENw9IRH16Ih1utg7GO3DspxDiZUrhtEy15X/rW1WaSlXiBiX
	VYA3LE+r6x8fTtvHsK0xEQSlewDKwAPrHMzDZD+d1lcXilereoiWm81PpK4P5qv2oSQtsUlLjPv
	12mAaTF0KWK06QsECdUzShkaXXlImyljl0uS/ITjcDb3rbU72kHjMAJkGQv3Bv9rcanLr31uypQ
	+oPhYRjlK86QAHEvxyyqADTJSN3sJuyYOHF/KQhw/EigS9Rp9OULypnmVfzpPBSdgn6N+gm6rAl
	72gNNQj8aTQZLlBwhQ/K0ckADMXgvaDwk9fqtO3Lvai16fdj
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr279049565e9.3.1798467146899;
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm35195793f8f.39.2026.12.28.06.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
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
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
Date: Mon, 28 Dec 2026 17:08:17 +0300
Message-ID: <20261228141159.295215-1-omermetekaya0@gmail.com>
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

receive_small_xdp() passes the full buffer length as frame_sz, but
data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
the packet into the skb_shared_info area and build_skb() then panics in
skb_over_panic().

Subtract the offset from frame_sz.

Found by Sashiko. Reproduced in QEMU with a program
that grows the tail: the guest panics without this patch and passes
traffic with it.

Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..2b58b7e4f059 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
 		page = xdp_page;
 	}
 
-	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
+	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
+		      &rq->xdp_rxq);
 	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
 			 xdp_headroom, len, true);
 
-- 
2.43.0

