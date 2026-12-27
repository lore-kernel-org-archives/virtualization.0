Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402204;
	b=TiYY9FRRpNwdgq0L75jQYqRmrAh6rXsM47WCDgAh501mvX+X+wkmwn7DkIlWTl52Z63H
	 lVdxho+Zl4KpLjIQwUGgBxXqohRMJckyy15W8N+Vva5E/FyyeSguYRaEnjs4Ge8kt1Brc
	 cLueh3yQtUH2WLTBRMv9itriMRopaY8sqTlDBBCi949fplakkFd4rl2Zs5P/X9Mp1dmr3
	 P0t+0qj6ZEija6eyMjzKHu90VE+KnO3FosGvxH0exkYo4Gstit0MAC0Y8+gwqIOzQtdkA
	 wNwy7kCKJiNOEp4v2/dtNmJxU3iNGBeLnTwphQdxXuhS+pCluLHMdtp9JHEOZocObew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
	b=3UDVEMRn3TAADfJk+HnGXnfHdokxIJ5o504V8a4hxJkEARQ9X0reM78RPPxS5C0XiyCK
	 PcFSYoJlDamSVHoBgnq+YSh3DaB/FD7jPdtTakOzcSIELpi7FzIiE4IyGV7sxRovVvgx5
	 FoBe0jww/sajv1WhaqJKDjLlomwYlAnvuE09+Vid4DG/hMDDQUYjsR2LGtAyusubd1Mc4
	 Bp8QIcaBk5awCdK/udov+7Lm2DW5Rw65/RUEOi1rIZvmSYI2RUEAVE3R2EkdDFiKfAR8x
	 Q+0JaGciceyC4ha2HAXgo+qbNs13Fr4nInK6Nl1AToRVpFHAyqU0MGiOojZoW2uxDoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=e9c7mGKr;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A3E606A336
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 20:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=e9c7mGKr
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9248b332c86so46123816d6.2
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 12:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402202; x=1799007002; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=e9c7mGKrJFweLMBSaZ95r3OpM+8j7V7nNHCpsUJeeKfuPJ0QdDkXHT/t675qdB0/cz
         R7yOHxhiLJpjpT47es7DBTbBK6hezFN0VvFECx1S3crD7SEg+H19jz2Caj5mi8Pkdtw9
         seT9GWsl7fXxV4+1Uf2qBj9Kat7iZnW1DAaIPyH4u2BS8yDeBiOkiWbcQBg6kyBbtwKK
         00NGPn7ioFd7in4j9FLSdqHmW9YmRjdW8EVPdG4uMqIPDZ7z6fv0eqmDKOQXnWB1QqgC
         2VU352FbaG2umhy328Zm8s4j2qHKceVfrxZStoKUCIu+XM/I3ZGZ7TzI/EaafpcGlkVC
         i3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402202; x=1799007002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=0/IPwRHHG3A8EY9n3PwFvpuSJx5ukch+68V6mejl/ZzA+031HWknxTSItFT10OQTGu
         P+cXdw0JStL4yblEZ+xX/bRnZ41KGVpsEv9Vy81ZFcjCM7ZXwFgkIabpN3VDYDlINZaU
         ebXju3RZMISaderXnjmifBw2dT6jNQBaoeFeozdBPmx1qAVGyAPApbETBQ2+7UWwAIID
         78lGTmi+8A4F23OW9YOBVZQRcHLCnJIVHVqugJuFWA7f7DH78V6sbFGbcGU5DpnrumgW
         Aq8tKdmYdAOl5gYlHOpMwVpLQP+KXqkpRN5kqZLLLOZDqybbidjMcMa+EVG3T8uh6/jF
         fiFQ==
X-Forwarded-Encrypted: i=1; AL+hErHaMQPm+iO5cBiwxdJkcQwmV30zhMfmmZw9167q8zxsYPReS+CyoCTPxre2PNjFs5Iqp5DzZdvADYAIXxn9+g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHW4MRPkCQRZD+3JhgUeeTxsLiQX9HJaO4C5bvioK8L/I55pWGM
	llEMnlmqzvvrDtxJgdUu2dZtIJf1CxOJ2pTW5+jLFIZ3cB6FByHjjVyWKw494rZ9huM=
X-Gm-Gg: AZFdTZeBvsbdwkwuaIEoSshpFEbQTKNhalZuN3MwB3jW2CcVgZt1ix4W3hD+US0Qd+w
	nIMUs9aLdjQjY4YIdnBRVExbx2BNKxJF4w0GJn+I+DseP0GNkuLzgqwBC7CVj9LUO1cH+CEJnNi
	bdZ0h2P2by8/asah49xgDscGgv3D6cRq7Bf433d85K1b3UEAY5ominuXtu0AXTEwakEtq5S7kDW
	xYR3KpdI6gbFZJFcSE1nr24/UeSPqq6uqSgpO9MsV+J4KPECXTiFWOc2e11nglhyzyEDRwUbA7J
	kVlj0frXdU92XSxmUjEY1V6sk3c2x44CgOnFezGbIQykAoqoHFwzrV4SGw/J3BXB8Z93sf6y+Vj
	VicvT69vICx4uDmCsgmiLSotRGhXwqDBSZDaXNypMxv7Jp+5IFNlMG/jXV0nJIXUhtpv0av6Q9r
	nEUffyYgHFVVxCZ757b3Qqwnads2ZrfwAzfcWsbc6Mx+l+28xpG1BBhxFqy4fBbLL/m6D2G1SKC
	jg6UFXaNK+ZhrgxLCsLtPrMNwaCw0kH5TPxcHOXUcjj5d8dsmpGtlOxP3c7JzyEYdiYr7JVSCul
	1oZq0WRZWtBLBM6hUj34tlmKyw7FWby83aJykqjxJIhQG7xVZX2hxfSHzPdkdbxTWFoZpZHVauI
	2nklon7vz/0sm2wrXOfmdUg==
X-Received: by 2002:ad4:5dc2:0:b0:926:52aa:4b1b with SMTP id 6a1803df08f44-92652aa4bdcmr252109216d6.15.1798402202631;
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm195304316d6.16.2026.12.27.12.10.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vringh: bound indirect descriptors walked per request
Date: Sun, 27 Dec 2026 15:10:01 -0500
Message-ID: <20261227201001.8912-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

__vringh_iov() walks an indirect table and adds each buffer to an iovec
array, which doubles in size whenever it fills up. The walk stops with
-ELOOP after as many descriptors as the table claims to have, and the
guest sets that number.

A guest can queue one request with an indirect table that claims to be
huge, and set NEXT with next = 0 on the table's first descriptor so it
points back to itself. __vringh_iov() then adds that buffer again and
again. Each iovec is 16 bytes, so an array of 262144 is 4MB, which is
KMALLOC_MAX_SIZE with 4K pages. The next doubling asks for 8MB, so the
allocation fails with a warning. With panic_on_warn=1, the host panics.

I used a table that claims 300000 descriptors, but any number over 262144
reaches the doubling that fails. I ran it with vdpa_sim_net. The loop is
in __vringh_iov(), so other users of vringh go through it too. mlx5_vdpa
reads its control virtqueue with the same vringh_getdesc_iotlb() call,
but I haven't tested it.

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
  Call trace:
   ___kmalloc_large_node+0x120/0x140 (P)
   __kmalloc_node_track_caller_noprof+0x348/0x458
   krealloc_node_align_noprof+0x19c/0x360
   __vringh_iov+0x854/0xb84
   vringh_getdesc_iotlb+0x394/0x778
   vdpasim_net_work+0x36c/0xd94
   vdpasim_work_fn+0x78/0x170
   kthread_worker_fn+0x21c/0x438
   kthread+0x36c/0x41c
   ret_from_fork+0x10/0x20

Return -E2BIG for a table that claims more than 65536 descriptors, and
for a request that walks more than 65536 indirect descriptors in total.
The next field is 16 bits, so a chain can't reach more than 65536
different descriptors in one table, and vhost's get_indirect() already
rejects longer tables for that reason. The total is needed because a
descriptor with both INDIRECT and NEXT set lets one request use several
tables, which together could still grow the array past 4MB.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2: add the size check in move_to_indirect(), check for a loop before the
total, and correct Fixes, as Sashiko's review raised.

Tested on mainline a3e4404bbb72 in arm64 QEMU with vdpa_sim_net: with
panic_on_warn=1, the 300000-entry loop panicked before and didn't after.

A reproducer is available on request.

v2: https://lore.kernel.org/r/20261225170137.6331-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com

 drivers/vhost/vringh.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..aaf9d48a9582 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
 		vringh_bad("Invalid indirect len %u", desc->len);
 		return -EINVAL;
 	}
+	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
+		vringh_bad("Indirect buffer length too big: %u", len);
+		return -E2BIG;
+	}
 
 	/* We will check this when we follow it! */
 	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
@@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			err = -ELOOP;
 			goto fail;
 		}
+		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
+			vringh_bad("Too many indirect descriptors in %p", descs);
+			err = -E2BIG;
+			goto fail;
+		}
 
 		if (unlikely(desc.flags &
 			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
-- 
2.53.0

