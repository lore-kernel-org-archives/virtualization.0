Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218100;
	b=vbWC1LOUxFvrCgLQ30HuwT/lNuxtpGjKuwZImzObxuAhHHBIJPTjOPnBT8JL1FNXE+IG
	 N8ThC2Bkygyi1rVGjkHcXbnNSoxie22GgdIA+8TsOGfuXr11bxK7JBPjaNrkYzTQ6h0Ve
	 roEm/ELgVOyZFZq4WQyL6FtjtzDbQCmSSOjD/+iGkByQVcK7G6c9KoV/E5TlB7LwRnkZz
	 wxmsd9T3321owfrkiW1YqrqN7GZ6fMAwHdm49z8DvhKiydtlt/9RWr8OT66KWZG4xpz3t
	 YKVV/sBgM8bIr5dTqPCPgCRWUakyf6lsQkJnaJY5gwAmPpRm5Jt6UXiu/LjLsERUZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
	b=1N3QAWll585PZdDKrt/uOmDfO+oE9O4M8XCzPPWA3wZUjkHY7r08WMm90S+do9RykkFB
	 pvYV/Zqwcsd2W2g7l+lmTM2iX2RZh2jwV+jI4dNtuQXdMIO/v66LvHYlf8cZeT8VyGeb9
	 NIajDlNkQ9nlFqjPlTjgU3SHXNNHkHEA59P1JgRupYX8C/umI8SvwsdeObvZIAPXQE9Yh
	 gYlbHnh0w4YH/QSYwfcS9RcBvQ+Rqsco+yt4tfb3nkYKTl2y+UzQ5gEkCucxaWaazQ/co
	 sgqNBRffSpPS9UP0BkA3MqDxydMpNbIDY8PHSG1n/9qTlSSEES/LoBVDsGHvgT63lgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hsOfwX3Z;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089F8606A33A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089F8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hsOfwX3Z
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56026665960so54416031cf.2
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218099; x=1798822899; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
        b=hsOfwX3Zh3jvQ2InjV1+/3rKeRqeNjZQaSswMSDApbDj53w/VcPGNe2TSuoxyCrzWp
         RePX0vhDDVa+S6U4oZ1S6RaOnWef2R6FA6P4AegxCqJWolL07dt8dDC8CFTJ0VOI0VGZ
         1BbAcqtcpmR0FdWDlyJR5MmrImgHvBF5dT6b8i/GsYv25xbPyB5t3UlEaG6DBpl84DlU
         d/iQswp8DznolzSP0bjTeLEeR2LP/6FFWC5EjKvlkVQFABf/sW1la6rivI79Dl+jgEdH
         dvsdCJCVSe++Cke5YOazuMFjjxWV/SarlyHvmVjezaflw807HeBIJhm5Kl11nkrbg/eN
         OE4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218099; x=1798822899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZ1vjincZHRHPsaVphSA6Fg/7ZNkFsPpp+JKjzHLVb8=;
        b=elZw+iBySoeJMlGfeoMzuGUw/SY/aFsSnoS34Wt9u1mxLGsuE8M97sNIS2u97432jZ
         NkWwLLZOdXiXMBfzmdECF3zFJQxnfPs4MIkaWA7RxLAFJYNL8ZOfURNbtKDyrZzmBDh+
         5WzKXc6XiSBRovUK8mLLrGqy2deNlvhTRntGFbz6/phj4Nlu0+hhO6zMAJZNhYMCHCZK
         HdwOfWmO7Tn2TMzUMV/r/1IMAenEuwT8m7HlpGdufziwwwFKbekh9Ic0sM1UWSmvjajK
         ShjSqrqXzQ7wtoW7EacNn6AIuDwiYMEcEHddJQLkTfPEPRlwpdmumcnm5i/AGVdnOC0Y
         Zxgg==
X-Forwarded-Encrypted: i=1; AL+hErGUc0HkaWoc2ul9uIirtT7epCxu+RmtvoQUZe6N5pGPgFgYE6Ij6CSau9Rl/32FMAAKlcJVLrxX+1WVKGp8pA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFupwW5BMKnOLkJCrjp+qoc8ukTQIvzEjIx2RpMtd3+YTnA1h7b
	HPOIirpZq8FP13GKhWhDwNh/7juuu1/7c88c+PpHm5qqkUK31byAM4+PwxfcxgGs2As=
X-Gm-Gg: AZFdTZen/gwz7vyPm2K8E8VonNm97rnOuCxOrRM13rZyzUx1oM9XNnbuoe/j/qssjXo
	PK5hZakVbHBci3eRhF3UDh9364Hmgxrl3J18s0Bz2hN5hMkUQxpePYCODZkfo4tf6/Ky3uoaIsa
	kOyGGhCpq90pMAMuD2Zlg3jb8oyAgxvESUTg54pRaySS8eLyMxgdWY/4uqfD8Wy0DMAKBt5Of4p
	vw6bW8X+LhYYafytzBkMdEIJjs6pVVQhIbHQi1jwN+HXjnHjGgaEh5/q3XW8jPq/qNrC299Xdwh
	x+9iZRdxN4XT+dTEtzhyZQqVhZU+68TWUwQ7v7WVdRRRHCJQC9jwEmM2Q0uiTm6NoXd0eZOA3Ot
	UGAYLlrkXz2udJ1s3hDTrDt6D8NxKSDLfQyRUWqXNxdNIXEL7vgekPUkWdiA07hcENrst+30/+X
	TBlCTREIT7RTVMRZ4t3i+YSPJU4jLkSStEUjhScEbuZqXAP3Plwi1/S5rKseApWkY4sV2Kiix0r
	oPRVQ0BvrJYJBLc21a36t8GiIm+Ru8+/FRq7MlD3n/WCwQ+4Y37wshBxMQQ+jEjlcqOPWtRUZkK
	+Jdq+THd1GjcDf7gjv5JgJIvMc7hqnB8BnPPauHHG15NGRK6+NSPxDnW3FqiuhrQuPM2Tn71Bu4
	9A5Txbg4Pt8WzW5ZPpgLIGrA=
X-Received: by 2002:ac8:5f46:0:b0:560:7ba8:6c9 with SMTP id d75a77b69052e-5608f4e848bmr213817671cf.43.1798218098948;
        Fri, 25 Dec 2026 09:01:38 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm28309261cf.1.2026.12.25.09.01.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:38 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vringh: bound indirect descriptors walked per request
Date: Fri, 25 Dec 2026 12:01:37 -0500
Message-ID: <20261225170137.6331-1-bugs@stellman-greene.com>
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

__vringh_iov() walks an indirect table up to the length its descriptor
claims. With vdpa_sim_net, a self-looping table claiming 300000 entries
grows the iovec array past KMALLOC_MAX_SIZE and
___kmalloc_large_node() warns:

[   36.609438] ------------[ cut here ]------------
[   36.609443] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
[   36.609470] Modules linked in:
[   36.609475] CPU: 7 UID: 0 PID: 398 Comm: vDPA sim worker Not tainted 7.4.0 #1 PREEMPT(full)
[   36.609478] Hardware name: linux,dummy-virt (DT)
[   36.609479] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   36.609482] pc : ___kmalloc_large_node+0x120/0x140
[   36.609485] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
[   36.609490] sp : ffff8000828a77a0
[   36.609491] x29: ffff8000828a77a0 x28: ffffbc93850aa110 x27: 0000000000000000
[   36.609495] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
[   36.609498] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
[   36.609501] x20: 0000000000000820 x19: ffff0000e9800000 x18: ffff0000e5f80990
[   36.609504] x17: ffffbc93850aeebc x16: ffffbc93850aadf4 x15: 0000ffbbee4e0400
[   36.609507] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000828a76e8
[   36.609509] x11: 1ffff00010514f3d x10: 0000000000080000 x9 : ffff0000e5f809e0
[   36.609512] x8 : 1fffe0001cbf0139 x7 : 0000000010000800 x6 : 0000000000000000
[   36.609515] x5 : 0000000000000000 x4 : ffff0000ca37a200 x3 : ffffbc93850aadf4
[   36.609518] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffbc93895e2000
[   36.609521] Call trace:
[   36.609524]  ___kmalloc_large_node+0x120/0x140 (P)
[   36.609537]  __kmalloc_node_track_caller_noprof+0x348/0x458
[   36.609540]  krealloc_node_align_noprof+0x19c/0x360
[   36.609544]  __vringh_iov+0x854/0xb84
[   36.609559]  vringh_getdesc_iotlb+0x394/0x778
[   36.609562]  vdpasim_net_work+0x36c/0xd94
[   36.609572]  vdpasim_work_fn+0x78/0x170
[   36.609575]  kthread_worker_fn+0x21c/0x438
[   36.609587]  kthread+0x36c/0x41c
[   36.609590]  ret_from_fork+0x10/0x20
[   36.609596] ---[ end trace 0000000000000000 ]---

Reject tables over 65536 entries in move_to_indirect(), and stop a
request after 65536 indirect entries in total. Both cases return
-E2BIG.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Sonnet 5.6; I reviewed
both of them.

Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com
v2: add the size check in move_to_indirect(), check for a loop before
the total, and correct Fixes, as Sashiko's review raised.

Tested on mainline a3e4404bbb72 in arm64 QEMU with KASAN and vdpa_sim_net:
the 300000-entry loop warned before and was rejected with no warning after.

A reproducer is available on request.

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

