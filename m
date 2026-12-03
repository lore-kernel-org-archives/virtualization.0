Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323769;
	b=2Q4B+GlFiq2zbNmWs9pyWy7GC2hws5wilbleGYhl54p4Y94diIM3pH4hSS9rvAAsYrA/
	 0dreiSb9ESHAF1QOPYIGCEZ0OxMroZXYv2hqj+ynPY88Ph7QEy7gpaIhc3rtkhGJgF1dN
	 pAfY+CgjuJkNFZU4Db8Zsgza9rXbHxdSLyGpKNFqkwrpkJdRS1BhpWAemsfZ9bhv+ICzl
	 b4/EaUZePirQdmeTHvkRy4LwoV021/hhP8jAmR1WwM4Q04ib1L6X4WDpokJdpKtwmGfI6
	 wLmqMPKJE/ZTbFho0r0oQjbEUGqkAiulLJ4inktrnoNPbPefK2ZdRoRL4WFz3GfG5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
	b=Jg14Z78bhdHhVc2Zhc00B2kGLaXtFEJ8EzIsN89kjOlw+ZfMeY62sG+8YUQJ8ohKG5oR
	 XF89Yb/j3D968H46MdBLH64p72keqEn4Jz5NpRIc100hWZzCEDs7DzeCy2hvOe72UzTQn
	 wl8JtrAqqBYRXM9qf0GYt0NcMQLcHKwBB+n5aWyopfoD0//E0zqBrG8XG9Q3q3PibqjpJ
	 B4u33AL30S7+zi4gl/d9rU68Qop9AYAT9i25fdjvep7Gn8gU7o1rjZS1EQMXBgSbLSWFW
	 37eHTImfegd9NjYrNKysB+iEkD8ooRwjLbG1vus/LNECuE5M5Sjs7HsCmfSYKFqRE5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ShU+Klq7;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC5E606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 18:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC5E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ShU+Klq7
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94999a08973so5569785a.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 10:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796323767; x=1796928567; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=ShU+Klq7LJU59Afp9M+ZIn9GRQRkDCF9nZrik8wG2zD7+JR0efXojMvhTmNYLT+JsY
         L8wvonEbv/buq0O+IuY8FXIibTHCCby+QXlrOaqPxHCtadKl9iaDQ8ltWg66PTFefM2T
         djATOi8BBujqy8aTvLxg2PiWOa+fFKAJ2z9YMATKlDvsdjw3ksm7o1a0HxN+v6Vb6fSS
         /IbayV5rz/anwqpmcdGE5SObb1rJHSLVH/ofruuA3d1NJCuqNtVu+tfKtyLJh2HJg+5J
         Oz8Sr3NNMaOWg/95nrHj/AzI8RrJfaql1FC10iarJSlxtI4GvUXFRu68DIK6OVGz63fV
         +Yjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323767; x=1796928567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=OoMOXk+zrQ32UoQhRacSu8YDZNWEttsEg4yZVZ4GJS4kGpZNCSVVOIsU8qfrSiJ5rl
         j2gaKA51OViYsiEfP0q/CGs/M/hQh6TzY15aQnPx9SQX/X5H8PNqtkqBbRBPtBjG40q/
         VhoV2ynT5UfIyyg7zQUFGXl7dTbQGzOqZXiPrI4nFob183ux150fMRsjYKSQv5aCv0e5
         fdMNdh7HjylqNvPYKqftJdHQfP+Fs8Fsshs984YwkaGppAQYpNiU6YcqbaZABSqnD2hy
         SnKv04Bt89mNCDz+0OOhrcp+jFM/SuhlZNHhHzIiVL9j19N2kc2oC/Dy6vN5yXvnAX9S
         q2+w==
X-Forwarded-Encrypted: i=1; AL+hErEH6CQKXjYH0pmm1Ult6heur/aI99AZIO7t5Q8T1vFNjvsJQDTzHXUOLcLPjC7rm+H6ttFN+ge9bc2Re0Mjug==@lists.linux.dev
X-Gm-Message-State: APuU4Z87Yp0F3cww7S0ttIiZDYWcUU2zkE1WcaiKBXUgHa/dPoEWO1Yy
	Nm8slA0P0C5PGJfGlXZ8Pq6YSB0Poc9frAkyjB1NuwH/XKHgiw4q0uyQDcadvFn7hNw=
X-Gm-Gg: AZFdTZeSqbzMM3w8gTzwyZj5vm+WdyA2GU/tV4QSs02zAb5BdtwbU3FMZCV4/iXoLUi
	neccIM2ZnGBGrEr8uywA2oLtblqXLMfTjUaeRNuhRVX9+ZDva83WwW7nbfKBD9Sb4MvCTs7LTlz
	/8f6IGGq1wGPPGFdDt31hl3XGo/O0O87vGXdq1NUJEUt6V5drcORKipQSW6MvdoslxQ77RlcQz3
	SV+DfPWTRhuiV8NfeBG/LlQQKma9Kp/142053i4CpzysHIRJZMMk+VsYX4ppUbv2DT6EhANs1jB
	nxcHpn+/b/8E+TAxEiZ5dcVLAXlCNxXZsuUtIb/JcJ7JfUYMHj8sJiyko5JMagh3y9fNZN7EF0g
	1ofdyRYf2fwnUHqra8MMJPr7xUVwBbpMDALvgIPdvz+m2oLOBATcavlZSO+yt1tHbFPqAG0V+5Q
	cYfw9ob05Zwl+1L2+Xz5IXireXJZ9/kBoqLo1SN7mRCP1J1HAxrT4gSVglsY/GP7mNkQ64+ZdDF
	kb12ypJD2qpZiihYtzV7IPB5vfafSz8j9SqGkmaAOlVvzqIdCeEi2HkB0E660w+GI5dqsiHc/Ih
	EoNN45SPuq19NbcLdx6sIVemtXZBPoGicQ28Zzhgz5TgfBo/yprkQZk5jIxFSyQgCgAptdYe5YZ
	hrA==
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id af79cd13be357-949ba9acb3fmr7928399585a.42.1796323767516;
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f52f3sm11266385a.32.2026.12.03.10.49.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] vsock: wait for EOM before reporting SEQPACKET readable
Date: Thu,  3 Dec 2026 13:49:26 -0500
Message-ID: <20261203184926.10262-1-bugs@stellman-greene.com>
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

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() and
vsock_data_ready() check the number of queued bytes, so poll reports
the socket readable and blocked poll and epoll waiters are woken before
the packet carrying EOM has arrived, while a nonblocking recv still
fails with -EAGAIN. Check for a complete message instead in both
places. SO_RCVLOWAT then no longer affects SEQPACKET poll results or
data-ready wakeups.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Also skip the data-ready wakeup for an incomplete SEQPACKET
message, as Bobby Eshleman suggested, and drop the comment from v1.
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f (7.4.0-rc4) in an arm64 QEMU guest with KASAN
and vsock loopback: with a test-only three-second gap before EOM, poll
and epoll reported readable while recv failed with EAGAIN in 12/12
samples on plain net and 0/12 with the patch; with SO_RCVLOWAT=4096,
a blocked poll or epoll woke for a complete 26-byte message with the
patch and stayed blocked until the test's timeout on plain net; and
vsock_test ran IDs 0-43 on both local peers, with both exiting 0.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/af_vsock.c                | 3 ++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..d403d3226ef8 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1117,9 +1117,10 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 
 void vsock_data_ready(struct sock *sk)
 {
+	int target = sk->sk_type == SOCK_SEQPACKET ? 1 : sk->sk_rcvlowat;
 	struct vsock_sock *vsk = vsock_sk(sk);
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (vsock_connectible_has_data(vsk) >= target ||
 	    sock_flag(sk, SOCK_DONE))
 		sk->sk_data_ready(sk);
 }
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..7baab79d5808 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,10 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

