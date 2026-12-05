Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498135;
	b=o6+Gkzox9+VF+TQOfWhQUVl7sBN05DYS/GJnrOCT6Qoof3dVDfv0QyxJ78sFhMlr0Eno
	 Oyp92jFEs4T78pJaGYQn4MGnsqTJCDYf859nm+8Y65rcK9bPBDnfBmzsdg1zi9Yu50ya0
	 U51hZG+Mb1iOgZ17JjNuHCiUD1u6RoP5dBE+afJlZbOJCI6J+grVOVImhho5xgxyWvwIl
	 f4cngBWjnIlmrC61UaxGyKMF8j7Ryl860ClMKVS+2rxUIOesPqruDFRTSOsiYMZ7/pXxP
	 SDYMoGSG2DaOc3mlKzEdjUkR6Bhh3DHR1URM8MhACx0NUbj7t7wr3Ao1PsNtao+9XdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
	b=0maY/wFT9srU5Gkd2RlDWbU2OX+Hb/I8FeTxR1JQ/NEgw43/vCr9P6EYaX75xtPhmpFN
	 DLttx15Kku7RHlT9vPaarhbOFDGzcrpxMAByz/rDCFz8B2NCu0x+dtqbC7+LaDgZlr94t
	 0os6uq2HSWUo/EIctwYxu5jsS5nYnpeTZWKOAgueuzbN3zbpi8mIiQgJs5euB7Vi4aGun
	 sBdr6QQSUQp5otm6L3AvqWKIm1cV3yqyeiwfqkCDOS3GBmvLLO/avIXn7L+lQb7LECnjJ
	 WMzi0GGaUZA0SK/z18v6g+lZKdx2m+33hN34kTXWUzATMk/yZRRPjXktEyKvI5UAmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p4obgIh8;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F02606A32F
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 19:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p4obgIh8
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9213f004a14so31050616d6.3
        for <virtualization@lists.linux.dev>; Sat, 05 Dec 2026 11:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796498134; x=1797102934; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=p4obgIh8NLisqlAVwBlHzX+yyyUL0wC1lARXgCYFpc5HYi3vdJkMYn2ZEW46znZQpN
         oSb4ZfNVDsJ9tPOJJRsbigtuuRZADULRZ5UnICwwhWRgx+HEnCcDDCHy7DN+pPi4kb2g
         MV/ZQNyiFFDn4W5utZ0UXLfS9SJyunGHFGyuqZPukr3bXYnOpzkjYF8ShQeEc5JjqY9y
         ZWl0GtLaI8q9aaQs0wezWp3enG9vqGunIexZLGJNpOjPBPQ5jrEl6Brv4F5k97eGnf1u
         D3lB2OHZvBO2b0uvbpnd9IFHISXz8rxcszFRXKvBB1XZNS9/QW2j85FvgCGW5TQSH7nZ
         aPzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498134; x=1797102934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=UqMVLLlgH3J+aYmO2fNdBG7DINM3aCt7hiL91FqubloExg4bCZkMnXXWNoGaduv7O1
         jR0uSwnAdCMoXtsZvGW8E6JiAJiq2+OIuex/3AvX6phRJoxKlqJo3cEKNYOTsyyd5TIi
         +RgwmG98C/2WkiN7YFKkf5rM7EfoJpdNe/OnTtu4gvzh8QHzDIknRtUfZNqTK0EwOKYZ
         Skurxa4CwgCApUO1dzkxAyVJEbYr185KLPDtb7NSN4Z2EE7dDACAbkws6c0unBNoVmxS
         4rF/5eGMpOrF8mtku9SQlE3I3GzqpZVf7af21NVAb4MGcbmnHjNRlX6ij3pvVf8lk4Rh
         kkVg==
X-Forwarded-Encrypted: i=1; AL+hErG5ZaeLkChgfpX84aezYfXxqOjmh2qf/3a+gZL3VYbGHo1rMGmqwlvVy/kgnH4EE37haoqRn4goUmtEWfZmdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEjgXR+05mt4AP5rFS4c/4xkBR25K9X5XU5/bfIsZPDdx7PjsLo
	1NNaFzM3FT60w8MQE+RmafJ+iF0qoAQuwMnDOqhHt0hbDvD4iykhLAxGfjm+iO6pYdw=
X-Gm-Gg: AZFdTZcVzki9gf265Ns5qX0OPO35BpBqXp9pulosjCnm3NjcJMbQQvur+PIQS/s0in/
	sUnFDVuTQI4YRPa3MHdRt3d+x/1Og3ObkAGkd4D9eQrc3lrvZTWSCXUH1S6kulNW4CKRcr/BUcL
	VCe7FBParVnkgYiYeAOh1iDkL5966BjEifU6kmO5XkVlckwM9FuEJK7lZ2OPbKzdRxilJSalHAy
	mh+d+LQwSagxZbCrXCTU/687s7eXUZf13+OgRAFmjWsvuVhtoYHgEEFxByUGBZ6uJdqfxAXQ9Xb
	ddDvpaqldhj+MUObvlvjEcwULXMcAPYGmXRd5HrmD4dckQO0/GTpaeN6QI8gvZxpS47h720eRwV
	cbDiXUeIz/9QadChGiRiNkF1dC7LuQ7pbFY7LG4Ypor9247m3EhBhrejMhtMycuO1EPQ81K+p9D
	CCWdPQY7sZD+jL7VVysChM+jT3XcNBd44ZMv/3LBEgTSIHFuu9sc6g+VCSO+VmHgLcwccNuSOgw
	HVxr7YIyZnIFFd8keIO8XNlHehvSx9oEWAcux0W0AjjWOL91dNST9PJe9hQJq4FNN0FDAi+acGG
	mS+N3zwoqoD6jbBhyaDPr/Zc9kdiYSszbqp0v2z4e/dgZxG0RkHHGB6r0yLvDOQuxykdYQktZmj
	d4g==
X-Received: by 2002:a05:6214:3384:b0:921:5577:a429 with SMTP id 6a1803df08f44-921e23bb82amr86255136d6.6.1796498133884;
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:89b9:99c1:9dee:bcf1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627e3sm50250686d6.8.2026.12.05.11.15.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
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
Subject: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET readable
Date: Sat,  5 Dec 2026 14:15:32 -0500
Message-ID: <20261205191532.24016-1-bugs@stellman-greene.com>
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

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() checks the number
of queued bytes, so poll and epoll report the socket readable before the
packet carrying EOM has arrived, while a nonblocking recv still fails
with -EAGAIN. vsock_data_ready() also compares queued bytes with
SO_RCVLOWAT, so a complete message shorter than SO_RCVLOWAT does not
wake blocked poll or epoll waiters. Check for a complete message in
notify_poll_in() for SEQPACKET, and apply SO_RCVLOWAT in
vsock_data_ready() only to SOCK_STREAM, so SO_RCVLOWAT no longer affects
SEQPACKET readiness and each SEQPACKET packet carrying data still
triggers a data-ready callback.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Keep a data-ready callback for each packet carrying data, since v2
broke BPF sockmap verdicts on a two-fragment message, and use Bobby
Eshleman's form for the threshold.
v2: https://lore.kernel.org/all/20261203184926.10262-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f in arm64 QEMU with KASAN and vsock
loopback: with a test-only delay before EOM, poll/epoll reported
readable while recv returned -EAGAIN on plain net but not on v3; a
26-byte message under SO_RCVLOWAT=4096 woke poll/epoll only on v3; a
BPF sockmap verdict saw both fragments on plain net and v3 but one on
v2; vsock_test passed.

A reproducer is available on request.
 net/vmw_vsock/af_vsock.c                | 6 +++++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..8f3daee52d45 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 void vsock_data_ready(struct sock *sk)
 {
 	struct vsock_sock *vsk = vsock_sk(sk);
+	int target = 1;
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (sk->sk_type == SOCK_STREAM)
+		target = sk->sk_rcvlowat;
+
+	if (vsock_stream_has_data(vsk) >= target ||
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
