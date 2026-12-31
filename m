Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746878;
	b=Xj4SX2/NWQalCBIARrvPlCvGV+U5woSqTYXt5FlhZi7ou1uvpQPxJYeMgHGnwHsw0xnK
	 uwP6S7kTQ+5cDDAgAXr4g6UWLFXtZTxXkAUBWrDOyqe12neTS1/dZ1opK3bLcsmWY5owt
	 5b35ypOAeJS2nW97XpqTtnjeqevLDxKmwoQjz7gsM4TPs10+IKC7gMcl4nVaI8FfnbT4p
	 ZhKSVVszXxRstL6WDPGn2pMXoEbcmm61WVXosXo6KFmHVLcjVddE4XRRpfj8AykJL9Cya
	 ZNifRzcQS51/tzOdcJQ4pwY23YT5LAuj2PMPdjjnh6SYNj1f7TGnii2J8moXGFaJRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
	b=qHPmAWUxaRVt1cSNGk+jsBA9oMYUF7wOuS39TqJN60+uzgi37Yml/c1a/81bWXcvZluh
	 4FmDSiG+OYVbRjFDKRs8bkU/0sAClOqyJ9uPu7R+RNIYSDtzmQluc/2HepLX/TNzX2cJ4
	 4CTn15ik/tPm1sbFzBVy0QV3pYfK5ILExiP76FLkOu8vlnbuIc0kyhlFSnOQ5hzuiWnvd
	 ijsZ7VQmbfYO+2W3rbh4phjszpJsXV4WVRnwRMOrYsbpKIlwM2/nMzTDytPcR5qo3zmpn
	 MS2MFhegfTeWkPqwWCyt9opxsDQT0yC0eHevT3t7mqgpH13JwxQwIt8sSxHK5uEfhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw1bE48K;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E980A606A685
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 19:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E980A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw1bE48K
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4954154f8f.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746876; x=1799351676; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=bw1bE48Kxoj+ST4CxFWxkgyv6iWKHAtbvEWVmh3DBWB5QxNQJzAqZjaTO0rL2TW72o
         jhV3dKJdsDrpwOxxNamqoCtUhrAzuDuEOwdL2GSsg9RiAtCTeEtfKAIYWj1niPIq2eTe
         5tNLmzZPalx+ioM1QosH5I10GevTM1DKCrKX9+F+LWOc/c1oiLyplUnpIkd/c8UM8Z6n
         AJAnHq9uvXh09oBl5zO7VEK5O04yar9sOlocg1iSa7ROdebThMmK0ZVlIrXEhjV/n6hm
         yC5SuKnYHTNcoqd4/xi9HskfN4jDdu0qkv2LtZnmhEgdxafWIOZp9jAqbcxjlcpZhb+b
         LFow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746876; x=1799351676;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anGDTak+PgNqsx48XK13LOtFXqVvIgfxXsde9Gf8Z0g=;
        b=yqHn8fs0C3cOTjrdcn7xVBOGH5klCpND1L2/9xbRlbFr7rIBoHwUMhQlbkZgc19azK
         e33oIAUBv6kMNEUWunq56YXls5zMqzcqFt+rOEsVeoXTbxQxLyeBnfFNPami4PseWXGU
         2ovAYiyXJHBd3yil6CLmDGh13gR+XmNpyTlILx6PDWKbboYgRjcukrCAAz/gv1wCX62Z
         HQa3teo69r2sJ8kl4haxEsmF9r/uqvtj2T5CtrJ4er7AXgOz9slVo/E0IfCHK8iYEphJ
         oYZ4MDp37AhRyHdSju1PXLOJrFlnyb6EMfnFpoQqk6vRuj07ouLAX5Tk2SNflKFlRWtr
         bIcQ==
X-Forwarded-Encrypted: i=1; AL+hErEteg9dG8sLj35K2qkarG71wmIIHpT4VgvB4ZkEZBjjGVjeJSWi76rUwGgbr+vU6Cu7QtwH5UygJIbh4/ZzIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5FrvgWnnig6fJ4r+sSQU8TRRMErIWZmRlta1Hnmpx2shbJlPF
	N9hNM6Uk9jNAAcjm877uT9RCbLfgy535fXwLtCqvg6evPiEcMBK0AzDC
X-Gm-Gg: AZFdTZc82FUJsSn8UIrJ00TuCy/v1wVV3SoIpSOQSmEKxnEXVtovf4QgDAYKZn2JeL4
	3VG/NI+D2TgFTdEt5dNuDiJFf+cZDUuYNkRTtCSRMUgk/nKXlkNucX7tfUAfdI81yMnDM3yBmKG
	N+kmanL7d6OdD9iBV4o+PhEd9d6C6jGc7ntpX4r78Kk2klr/9w92C0I08WvMLRERBUw/3q0nn+r
	Ji7JbTy4wO2v2ByXf4WqL1wDVhenxoaUlKSv7Lu1HcS05v+dkuHfh+eNZTwbSvXCHbZhDnzsRRf
	8AMbLxGxuHcjVEuqKRGts9OU6mwIfHH9uH89kh7bLMv/pcJhz/zmdi4f+2zWzzH8WbD4mejZc14
	tiHiV0cLCGoueSYMJ07O26cliXd/Ps5W4UjbVBQaH6wMxpKIT9DG7NoWMGiJ/uiKec7+EDvO43x
	ZZycvNFOyXeVEEOXIJ5/7lkrsxVffEhBOnFGNhk0lOF/GIsj762VO58BunC8Qv8/gxKjRRQQc06
	aVNhuROIJq6N34QMvND/JOA97hoO+deQ+HPLOac/l9xu3gT7hC6pKrBnowBlFbkDK3LCu5S9hR6
	kG433BkkekzFSbOPQvDbAIjmGfHKppLLIJap3BUY4FCjhk6m
X-Received: by 2002:a05:6000:288c:b0:4f1:5aa3:fa82 with SMTP id ffacd0b85a97d-4f15aa3fc28mr31952423f8f.7.1798746876021;
        Thu, 31 Dec 2026 11:54:36 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:35 -0800 (PST)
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
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 2/3] virtio_net: release the XDP queues on suspend
Date: Thu, 31 Dec 2026 22:51:53 +0300
Message-ID: <20261231195354.463712-3-omermetekaya0@gmail.com>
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

virtnet_freeze() drops the XDP programs but keeps xdp_queue_pairs,
xdp_enabled and the XDP queues in curr_queue_pairs. After resume, ethtool
can set the number of queues again because no program is loaded, and
xdp_queue_pairs then covers regular send queues. They are not cleaned from
NAPI and stall. When XDP is attached again, the next patch would also make
it use them without the tx lock.

Give the XDP queues back together with the programs.

Found by Sashiko. Tested in QEMU with 2 CPUs: attach XDP, suspend with
pm_test=devices, resume, "ethtool -L eth0 combined 2", attach XDP again
and send traffic. The netdev watchdog fires without this patch and stays
quiet with it.

Fixes: 672aafd5d88a ("virtio_net: add dedicated XDP transmit queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v3.

 drivers/net/virtio_net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cca422128a..c7341a817c 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -7315,6 +7315,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);
 
+	/* The XDP programs are gone, so give their queues back */
+	rtnl_lock();
+	vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+	vi->xdp_queue_pairs = 0;
+	vi->xdp_enabled = false;
+	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
+	rtnl_unlock();
+
 	return 0;
 }
 
-- 
2.43.0

