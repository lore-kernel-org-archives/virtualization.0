Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999124;
	b=Ht+qTijRQWqCN8iKUmy2Pqn9dcwvVYEXkRftgk1a8a8/TBm0+lZB8uAYYBu6E3qCN1hz
	 XSIxuZD8d49tx472S/lXET24IKhHJ6bxPVJp6SqzLtwlWoEZl7V9LgMULeixkHMzSPqjC
	 LWFcVSjkmRBYE5TuuvmT4fgLIuHH9TsaUlNBg6OCwjfSbe8KD8S/9vqaARO7IzvJyqcpV
	 VkLEd+DUxKTi0rGZ0Q5KfecD7fP9UQRmtgN8ZXrWvaLlGk+v93z0LY2zQNrW3ywR9Mf+m
	 1LMZM2zH09PE/dxpUe2mKX7P/nlA/gYp5C9Tmm9BjDWkMulNyWCoZsI34CCkddRDtjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
	b=AXbn2KnzVB8kNgL7+bCHW71Q7kYdPuG6pFsSSBV5YYasGE5QUBMXEdWtdsyXBQGjczEA
	 IYKNGv0bzqUagCVUXgm/bAkuiw6JgEUP1LZLcExaEJQ8LdsCgOwueHgdV6+1Iw6kZTgA5
	 zCPv6kSBb8OQ2pcmV/h9VK/4bcOxEUD9mA0o/gseqLa+fEI4tTrjsU5kIYsAn8zwaObEI
	 1jJ+igxlK7J0h6OZ7uAzOgGpieB5rAuK0mmRHKNrvhpcZQKJ9QBIqpuGCdNPpXsIFL8jJ
	 0jocCb+3IVmy89qkhye2AA3YwAMu8+re92QLLoPQGbCBQYFo4YseznUjvf3qWyMg4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IJl9s00V;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD286606A699
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD286606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IJl9s00V
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so59828185a.1
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 06:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999123; x=1797603923; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
        b=IJl9s00VSSZkYGs0a9s4QSB56+Sj4aUXyH5wd+4PNazExTNVroCdC9gYL1r1xsU7+Q
         +2+1Ph9Jd6wEBFW96zPMMwjp5SSKwVU9VVvxwrX51fpEqr4zAo0qCWpAIUD2u9G2M2R9
         KX9oEuGMyNAIbnAsmgJiV11Zpuzod0xdKWCEAuR3JzFLwh7z4dz0dUA2z/l6fP701la0
         xEOfPcl+vpctrfTf+CiAhpW7zCtbFr/q50ei9J9Kjva6sxkcd32sRiI3vlrEeSg7rGkm
         Ltp6dzyvO+PVCFfEAywPI9r/lij9pyHHj+yoP5nBUzk5yTBUzNuEpShQhTj81VEAQLno
         dI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999123; x=1797603923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Za+vXBr0Woxjokg98r+++bxFEacAwUUxwAHmqTdSbgg=;
        b=Zcg9/didFE03CaMcIrQKLXSZbUz3bolw1QdwQbjpFTbWQDMKx9uqoLxkGPXpVTqRbO
         JWouEaMDq7JPk4Bdg+2m5ViOLavQgPFgaWZHjBMOX44gnKaFZVk45SHMOcVP+fQqLT0Z
         1oQcDcXWwpHVs9NuWWc8hw1sngHEZS4QJiU1UPebg8Bm9LgYdS4Rwc6NDoRxdN+AA/By
         za4Q5rCBOiPr+zfYwbKTjKgxZG6dIkeFozZJUUyk9X26byrknCHrweF4qvqArb2KEubp
         Hq7z6btAM+iPRFgzYxkBsllzIOo7LhIEkrDHLJxZwR9Hf7reSpmoCv8dUq98RXqnTrrn
         91Dg==
X-Forwarded-Encrypted: i=1; AL+hErEnMpoFeFRdeOIWPraddAJr4pbAT3vbA435aADZc9AzGOvfCYy4pyibyidYUW1geBr6cnv2oL1LtiV/EtosFg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+knI//XNP9hnlf0FO1L2GFEvO6tYL84IczHXVDw+W2ynxobxEd
	2e4AL93Ttr5TXr5LV0pATgC6J4LiYy9ebPaXtEdq1kHTnrVy220lymVQZB/oE1YV5yageoEKT7N
	uOM0wUdw=
X-Gm-Gg: AZFdTZdndwJtB42JNOJDCjxQDFNlgIdEsN8yDquZrahU3fi8/Kq9IGTQncOCJ0qFNLE
	hR17s+65l7F67YGVozsr8U5lnxTLQ73ZWLCQKshMgCW7VQOW4nB92PWFeNuRtS7hIwx06XooN7X
	bJRlZ0g0+QFF10felECLrrDXpY79FEw5yYr9q7Mu/hraGUJlyj6WE/vnolf6KXBh08Sh7ne27I/
	JPyZP8yLrW8+T8x2LsxFEQptuuSOle16VvRNjbD307j5pV2guoUpnsNFZZ53eFUvSvp7EzbQiu6
	sSNt1iltSsYDY1q1ird//XS/BVCN9kZZaozhcTCwMyNOtI2fHj0tvqJgKlY37yHb75bPEMAOiqS
	LBqRTF5w46ZmblOKJpHCJOCL+uKRDPupMcw2VA8tlPyqnkQ9ljPmYr8MEWwXPP2I6Vwmvk6jqpr
	seL8jJ6RG3xqlHDXBWlTPRL21OjixbZ1i349vbUfbqCsAtdVSdxA2XwRI+vuIfxN4gSE01YJwYB
	G1EaJrkNfURjGlmZFsKKTT/vOL+hV4q2avovM0uMqT2BJrhzow91RiwzwbRYonidEfof+/6KhoF
	+IKg49mD/z/nFoJpV9fCNKfVqj5pRYnrTk8lqA4QpgXpe/LAV7Sz9PBkMMZzH8bJ/6Q6Q9ZO
X-Received: by 2002:a05:620a:4445:b0:93c:b10:7243 with SMTP id af79cd13be357-94ae6a80271mr442907785a.5.1796999122580;
        Fri, 11 Dec 2026 06:25:22 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm245311485a.43.2026.12.11.06.25.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vringh: bound indirect descriptors walked per request
Date: Fri, 11 Dec 2026 09:25:21 -0500
Message-ID: <20261211142521.94281-1-bugs@stellman-greene.com>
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

__vringh_iov() bounds a walk through an indirect table only by the
length its descriptor claims. A guest can set NEXT in entry 0 to point
back at itself, so each step adds the same entry to the iovec until the
claimed count is reached. With vdpa_sim_net, a control queue request
claiming 300000 entries grew the iovec array past KMALLOC_MAX_SIZE and
___kmalloc_large_node() warned, on mainline 7.4.0-rc6 with no test
changes:

[  170.203838] ------------[ cut here ]------------
[  170.203843] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/338
[  170.203857] Modules linked in:
[  170.203863] CPU: 7 UID: 0 PID: 338 Comm: vDPA sim worker Not tainted 7.4.0-rc6 #1 PREEMPT(full) 
[  170.203866] Hardware name: linux,dummy-virt (DT)
[  170.203868] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[  170.203871] pc : ___kmalloc_large_node+0x120/0x140
[  170.203874] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
[  170.203877] sp : ffff8000826177a0
[  170.203878] x29: ffff8000826177a0 x28: ffffc3519ec98bd0 x27: 0000000000000000
[  170.203882] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
[  170.203885] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
[  170.203888] x20: 0000000000000820 x19: ffff0000eec00000 x18: ffff0000e0a92190
[  170.203891] x17: ffffc3519ec9d97c x16: ffffc3519ec998b4 x15: 0000ff85cdd5a400
[  170.203894] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000826176e8
[  170.203897] x11: 1ffff000104c2f3d x10: 0000000000080000 x9 : ffff0000e0a921e0
[  170.203900] x8 : 1fffe0001c152439 x7 : 0000000010000800 x6 : 0000000000000000
[  170.203903] x5 : 0000000000000000 x4 : ffff0000e2978000 x3 : ffffc3519ec998b4
[  170.203906] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffc351a31f2000
[  170.203909] Call trace:
[  170.203912]  ___kmalloc_large_node+0x120/0x140 (P)
[  170.203920]  __kmalloc_node_track_caller_noprof+0x348/0x458
[  170.203923]  krealloc_node_align_noprof+0x19c/0x360
[  170.203927]  __vringh_iov+0x854/0xb84
[  170.203930]  vringh_getdesc_iotlb+0x394/0x778
[  170.203932]  vdpasim_net_work+0x36c/0xd94
[  170.203935]  vdpasim_work_fn+0x78/0x170
[  170.203939]  kthread_worker_fn+0x21c/0x438
[  170.203944]  kthread+0x36c/0x41c
[  170.203947]  ret_from_fork+0x10/0x20
[  170.203951] ---[ end trace 0000000000000000 ]---

Return -E2BIG once a request has walked more than 65536 indirect
entries.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: f87d0fbb5798 ("vringh: host-side implementation of virtio rings.")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4fe2f2be3cb718095483d46330808 in arm64
QEMU/HVF with KASAN and vdpa_sim_net: the 300000-entry request produced
the warning above before the fix and "Too many indirect descriptors"
with no warning after, and a normal two-descriptor request completed in
both.

A reproducer is available on request.

 drivers/vhost/vringh.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..3b600f1b9915 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -303,6 +303,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -334,10 +335,16 @@ __vringh_iov(struct vringh *vrh, u16 i,
 		if (unlikely(err))
 			goto fail;
 
-		if (up_next == -1)
+		if (up_next == -1) {
 			count++;
-		else
+		} else {
 			indirect_count++;
+			if (unlikely(++indirect_total > USHRT_MAX + 1)) {
+				vringh_bad("Too many indirect descriptors in %p", descs);
+				err = -E2BIG;
+				goto fail;
+			}
+		}
 
 		if (count > vrh->vring.num || indirect_count > desc_max) {
 			vringh_bad("Descriptor loop in %p", descs);
-- 
2.53.0

