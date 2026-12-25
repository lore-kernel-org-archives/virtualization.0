Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218096;
	b=08MknlbCWELBRyk+Xz1z2u6O9UrWc97S9aJZlK1o3xxDJByHYbKLbkuj4B0rfyO8fWQP
	 cwOQiFNR+DqTwqvjiHsdYWfy+/6IqZl5CCtekJ04N08Xwz1LiCX9djxeN1tcYuYugShJT
	 sMQ6CJTNARuyQiOb+59f+6OMsJtJl1qCnmALk5aU59/my0wet+3JE8HyIC+BBQgndCNti
	 ADbqAv3BpF6pAqs64rtvUzB1szIFvoLvGIiEFiHGSadq3MTCKm0C4D7aP2j/qxBBZdf1O
	 iBoOWIPISPuDm1tMHmlFddTqk+SAiqRs2XEFb//HSZ0i4YZ4eBgD4t+0vH8rkMabU4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
	b=bcDSBGX5Bnjg0O2CpvBJceq6RX8V6MwmjBxOKgTssmVyJ5xdQjYFZpuVLKvS3x9vCMOj
	 sVVWPlb84+Nw/d+6WOvD9nXJo29tjWOo5/QlQJh79SZZV2XT3fc9GSyZ18/xI6l/h/mLr
	 wZoA+P1es8bmsiuzzmq7jbBgErMej5HQLYE4YFHsEetWdgVkctXrm7Z8wK7aNyljUZ/Di
	 xqjdWSnzfalrD2dOymmakr/n8zeyQv1bi1aainlVHlbkjl/V+8E9bG4h2jYaTI4kDzN1y
	 UgD267yI3501BXj93XoMRUzc6KC7HMoc16MQB1DVS6EJFdEjd+y81u5+KUv2t98hbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ooD3ig7s;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE14606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ooD3ig7s
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92651848f35so16918856d6.0
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 09:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1798218095; x=1798822895; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=ooD3ig7ss7apzYbzopONvZGGyzGzMKMuyIQv5UmCDXKHfcGc2oRoqHvnVww9cN5yfT
         F8McClZ2hOQY48mum9YkZjtJPhJWynHOLcJOiWHoJEQgSIN7BARilkxWHQs+tykav7iO
         BcL/frjDoDdySUtRYPSzA4UTI6oP9sZdCyp8cFg8bdHHJSBY2IbDqkRxugbiDZdrL4F7
         xK/ZMjsjcvdEl6+htBsgLxFSkHCCayoMi27zZBfKxnHCnUvfw5WmiBd1VtA/EHMfC24x
         4hsCJM2KGDIOd/RKPOX5SRJnE7w/96AMwF3VSwLXoGQFE8xnI1K8D59LxYYj8xwo73DK
         NJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218095; x=1798822895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPAUMrLSd5eewHoSv6NEzMBQlVJvlyq2yT6Az06QpCE=;
        b=SGDqaLn/up7l2esi8Z6wcCjCd0A/6NeM0m7/RjjFm+hCvKDBzDhVzeVxL8QUIAX2Sz
         GqCxyAXLaJPF+yaTxTXWbmgK5QtjYc4KAQuoadk3lF8yW26UjD6H/Voqt5XDofdcS6kY
         VwcbI7gF8mFly7FmRHtAe3vdNLFFWryK/m0XUSesMoYppFvtxWgwwT5mSkNHEfrRs4c9
         h4U8K4jGVj4hHL2NcaMxkaxASuoba5kC9mP9GmjS2j8yXKeqdXjKGuD2NBfFTdPhyJXb
         Qxmm56frcJsMaTxZMjAGFTPharhoN8/mJmV8A61XH8tYN1MRmFWScUs5Id+Y4FP39qCI
         SBlA==
X-Forwarded-Encrypted: i=1; AL+hErHvmgdRuxx8uUNqY80fjkP2yYCCzKsBleJm+MokPMCNKGjSVN8NBbNWHSZ25h8Wf/MOmC302XMFXX2HrkncwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG25KEWDaMI7f30h4a8szhwUvJDM5U5sJigQJqvdQovDJPvbxY4
	b2P82vuZoQN3WKZmLYj6PO0TmeP6sVHojPiDqmfeGdLXsIHmgA0u/Qwn1jbdKRdSCEE=
X-Gm-Gg: AZFdTZdecC3nv0u/I2TBqbeRR3CTJyOIy+FYvf2IXANvO6IyKhRHKr3U3ZYLoxK6PBS
	sTL+7W2RVLeOSXGOXHxzU1jUkS8uGAQGrnJcBuKjEr+BYHIn7kUosilvfbrmaAStyr4Y1HGgrhW
	/Xd6GqfUAJVuUILVQs7BbcpVHrEKyaIHjQRxkmBUOaHZ+3Aud3s3ywAnAB1ny64GbIJaN0/CIsO
	q6GxjJCQYBUHm8iUBl3shQK8tez6Iy5YPGgyX7D4BOAaTMHI2oi2RqunBYFZg6i+1Um4t5GwGzo
	IlCjenPeCaY055JXjbn8Uw23AtjQARQoTWidNuq9gvBz0qR7pvjmd4BEJWO1jCaNkpVnIkHm6C6
	0q0JUXxQw93MzeWcvck/jl0iIF5OQ7U6AhBPZl1vueIjZ4GUmLR6NsjpsLgMGvgqKBe9M6MfX0E
	zMSWV/1Axi0oPfezNZcmCgr1pduUH4V3IKBqZS3YzvCPgKqirbCRxXTjqJeuoMVT5CCX+sVL8mT
	CyuI6MzabXuaS4YRuMbchPOm4laGaeOpzEpt0BToG4l3pHlP9SHzKg0hDcJcgdUS8XMJIKuMu41
	7Rgq4oFdyKMvCT8Q7tWVToUxY+/Xx3ybOEjV5i+/JX+O/eLejU+6aHn9v7fxQvjlWjMBbW8aiNf
	sQxpNzTcbctV+wbeONBxVBxhGhKenw/bh7iVYHrwU9p1R
X-Received: by 2002:a05:6214:2b8b:b0:924:6ef2:3358 with SMTP id 6a1803df08f44-9249fe87ce7mr215311856d6.52.1798218095305;
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm157105446d6.9.2026.12.25.09.01.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:01:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] vhost: reject NEXT on indirect descriptors
Date: Fri, 25 Dec 2026 12:01:33 -0500
Message-ID: <20261225170133.6282-1-bugs@stellman-greene.com>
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

vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
can chain up to vq->num indirect tables with a large len, and
get_indirect() translates each whole table.  Fail the chain if a
descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
32768-descriptor INDIRECT|NEXT chain completed before and failed after.

A reproducer is available on request.

v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0

