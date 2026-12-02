Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235191;
	b=KCSbFXI6cb6VNtVfyyf3qFNO3np6+GCZgvfWD3KmXEbVNFwrc9KdRNFKvl93llxZGZBM
	 tiCst2ghT6OAU0EN7KucvBs2Tm45dJFvcCwSsVEov0QmY54XaeIs2O7XZ6SbGu4QvICpR
	 d33Hk6TmcWDgkP5xz8nBRvgXa/C75n6ID01DPFoz+1tt1iMoVK0y8W8JDgs0yyPsqHr+h
	 YDPy54Ajnti1jhsg2vi+2XTRUFltJ5ZXr7jah8v0KciojwFjJ5Sy9xLyGsySCx+lBNmnk
	 cW2hMj6hAiaOthZuvUWOUMqUQ3uWKrKOvBND5hQa30JGikFW779vPIQpLDgm+ETCsNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
	b=j4X5mQYQ81y2bYkTZPIiynzpi2iG1Sy2S9d/FKJol8AgF+aAYZAzOpK1P6JSTQxKQl83
	 ZrP6z9/9UfYGUGtj9n2EvkQGr/p9mBsZ0CJmtLVK7tKg9EKYv+yu1ChtkT1yha5VsNo0m
	 wVsra+bAqEgDh4BqXcgS5YSQ+C/8wNhp/Jpe+QL8x9AiEpC4JPOnZJXtszmzR61OmR7+1
	 F76xUh3ozNStqUKgb/PjW24bfsCwpxIL6PjHsPssQa9VOurllZm3xVg96mRbE8AZx7ntB
	 b+uB8M2lvxBWghxQ+NHpQwwP9+ZaMUk+/l3K19NxaYJO2KIzpm/zJqVeG6sM+9ME8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VIZZXVa8;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD5A606A332
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VIZZXVa8
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55bd96affd2so1200731cf.1
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235189; x=1796839989; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=VIZZXVa88q222DtsyC6k4DBtNmiTWmtw4A2NTftLawQSSd8C0ZtsaPPjCWanBnnw9g
         iT6QzfI+p1t7i92yRLaFkJAbCXELzNy4P+ectuu2SUoQH2z+9JQMSryUvupwylibHQ3w
         D7KiPZJnlc60baLUJqbidNF2WLp9ZiqPiw42qTvMdJJiTPtg3ny/j4i+zunrv5gfVvvL
         cwCWp4eQNI0K0Ct91xHrbco6bioedDT47aFBWC+2vs8U0eMgEmBu0euK17BMATr0hIoC
         /JtwEuO14nd03pTU9LeIoNPmWby0Ax1PQLhM81HC4XdixmYb50oTw5atXfUNS4TnvG1v
         ZGgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235189; x=1796839989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=mYOh8eXXT+9ZcxEZ74HGn3mdVHN2BwDA+IHoJQGfStlSMkP/0+TlZaXdIi1kZyVCW6
         k9PC5Ny5wv7+qhScpq6DLj46W7tEUXEZXXVTuYKUl/nzrs4Wlibc+IyBfSWYkA0zxpgu
         y+0dwB+E7q2JsZ5VNMAfoQCxn4mqI7o7uVwa88aItWXq9QjALc8F8YDgILy0EEqop4jk
         Px/w8Ya/qHw6k6uupDWE2o5ObcoVsnK4BGybNIr279rK2kuz/1OyTUDj+RB9bn8sYWPD
         oAMcuqy5E0EJOO9frB/EJxRCFj5LEoXXLHUhFRURlR1Y6gjGryiUDC1c/TYOWWxW6sdP
         BBKg==
X-Forwarded-Encrypted: i=1; AL+hErHqBjbuCAE0SBesakttdCgMb0LNdFyESudywppVFyHOYEG0Inj5nbxXa/5+1z3Aj5C1EFMX+cTxULF+ExK98Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z95/HaKu1/8iqziP08huJfGiwHwq6w+zX/jKc9M5w/HXbzjAlrE
	GsnUiGiqOuJIkjNNzcUo8B3XNS7sJMBeoNUluJx+CBnMF5C4A7nQa89fEKtP+8VXVVI=
X-Gm-Gg: AZFdTZcTrodEB/wS3ddp86WlB0QUQBwtEfZ8eTw3wwG8TIZYPCgxbLa5tRacu7Ywi3u
	NuyzfKOx1cMfjWhSvP4F95o+k/M83i0NmS8T5g9p/xt03eefQHj/Bxdu02ZNGZ+cMMcPCgx0Fi6
	kf6OKZUkDiquWn9c0HZn4Vwtuu739erb4bM/Dagl0A+AYaDBQ6zkRkWQiMvCvAy4EI0qfb70pmL
	kY/C17kkkB9TT671R9LbpgobigIKtoH+LBS5jv5uMYG5dLWe3OdTSe6ElTLel2jLXsDdxMp+CAF
	DuwkdCAj4+gehZrr9b30X4YlZCnhvPsim3togWRsdTSKTrpTJsGEK3C+os4qdwYmg9W5jAvwWLD
	14onu7TgblGWtHVrtPaWPPK5+Na0pJQlEgGkeKJFCqspCbzryOj5nvScfiToy+n2DyLYXZ3edmy
	M00GiLPqk+x/JgMImcptzb72BTUocg8/4M6Qki/tE/WHAuPAP6rHZskQVwDIIcD7NyMEYy/OUjw
	JpGBvoGVqt0wpT+RNOJfTiC7f2kBnM0D4eEbe2DIZibEeMscATgPMFY06Poq2uT7Dpcds5ua+FP
	ZcnqR9Sqs3Jvjj5cnFgw3XpMk3TC2l0Y1KN/zpxYd5Nrul1J3OHT6Gew6ZZqPApl7c2VhXJBGA8
	l
X-Received: by 2002:a05:622a:e413:10b0:55c:4ffd:df8b with SMTP id d75a77b69052e-55d6fcabd6bmr530108341cf.8.1796235188990;
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm354817226d6.39.2026.12.02.10.13.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: wait for EOM before reporting SEQPACKET readable
Date: Wed,  2 Dec 2026 13:13:07 -0500
Message-ID: <20261202181307.73934-1-bugs@stellman-greene.com>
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

virtio_transport_notify_poll_in() compares queued bytes with the
receive low-water mark for every socket type, but SEQPACKET recv() only
returns a message once its EOM packet has arrived. When only the first
packet of a message larger than 64 KiB is queued, poll() and epoll
report the socket readable and a nonblocking recv() returns EAGAIN.

Use the completed-message count for SEQPACKET, as recv() does. An
incomplete message is no longer reported readable, and SO_RCVLOWAT no
longer affects SEQPACKET poll.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 (7.4.0-rc5) in arm64 QEMU with KASAN
over vsock loopback, with a test-only three-second delay after the
first packet: before the fix poll() and epoll reported the socket
readable while recv() returned EAGAIN, and with the fix they didn't.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..d659986bb48b 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	/* A SEQPACKET message is readable only after its EOM packet arrives. */
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

