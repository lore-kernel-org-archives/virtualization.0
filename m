Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113964;
	b=Zyst2dvu0cNNSZ1j8yWxpTWe4ASXKpHgiU7NTrM4fIvrd6McSb1TaEsA4XP2i6cm+ZKX
	 P3KqkjrBWEnSolN4SDoGrViZdFxnwTxLtORux9+4IHj+DkypgCuETf54VdAJGdN2N6zMz
	 dw4EMrGe6KqJ6fefIu6LGb8f6v2R8kKx0qfYI2aFMcOTWjdBjjEw6rAANd283xes3+CQG
	 uNlAIdipWWZnARloypVMHb6FR6fQijn8Q8OJL2O+DN9eav42MSKjbyEaTfAOXpcZP1e4v
	 C8ZJzyfP5KSHD9NOvNH3bXGm0wBIofPTxdI6lYUaZRRmRHi1Q8PxF49/i09vTDGU1kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113964;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WoPnsB29hUckWtcGnITcBWAYkI4fEkgOq/g+GkQSrg=;
	b=t0wUNjNyveEuOegR8KrCy35/P/TAg3k+ktsMFKMqp9Nj6G4gU0t5VR5cfy8eNjdO7WJP
	 W+FSCV2XmO1xkFW1GSnhxBHI6M1rovfxjEicr46oHSP40hE4eC6b02j5Ct7RhD4NHkbsy
	 GdcxTnsOOh/ngjevDZqHGCPevjWki5ytvJDEvC+99HEh54WH8Ky1wHQjUM3zelQ2n0W7O
	 I7cJr7JmTw4QWX9cFRgFUmI7ppFDZ99TuFQzlUxu0GehNVVrt1Wm5mTcg9KHNOmJMFEjp
	 C+P8/bjAePY+9TNFLFUdAKDLngUHcRBsTBd8UXhpKpDbtTE8QGxix5WWnfI2y9sKm7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdUjq1lm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B375E606A31A;
	Tue,  1 Dec 2026 08:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdUjq1lm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113964;
	b=sgXhLM7JAi7WesSvzYM78Sv50U7FwByi135bT50oVYAGKysA1/GrmLyq3bSgey3RHz/b
	 cM1ghJkvzBYqOWrFndCeBL6SS+s8WRnS8gCWa+IpnpyXAzhCLr6Ttvw1pwtiir+wSrhQc
	 7Gukz9mMBt4e5FfYWTBQdOucGApRP0pCvGuVLjJd7MHkeibCYMIQhu2IXgSSJG9xcy2zQ
	 5ncUV7PAv10+Z1DGhz2OSiBwTTiOswn0pseShHYWupg+Tg8GSuqM01+TMbJyTcILQYQ4R
	 fL5H8QPgXmV9PTEmelkp9qBgJE9mPC/byvYD9jDkpnY9v9QK15CqLGVRbv6sAeu2aHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WoPnsB29hUckWtcGnITcBWAYkI4fEkgOq/g+GkQSrg=;
	b=vSdDNav+hgCWKyURo9sflEv6u9jHD0/oS0VVc4ZucRJdhrepOhqc6DNhuQBMnXKQNUcL
	 a0jxojMZh+L3ZKXzG1jjawrKahnsoO0Tpe7vUp3iYhPGE0SlpEYrvTK0ldbpe6qoaJZl0
	 F8jO2+gUDbtHfXjXCp+qaocpbAxFV1f97JSEgqZHudvFZ0NUzV2w0D1LS/JZAjkGrXL62
	 XBsDyvc08Ni41y+TwqnPiU67wDZYr3bYiAzJODBKuYBdEZj2tdFSat10X3eM1SRZFIfQL
	 i17gzmqu7gi+9IV73M76R1zPFlpdfOwJ4vR0Ghz109ztyb4QpuloBvr1s8of9xpdd+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3964C1F00893;
	Tue,  1 Dec 2026 08:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113964;
	bh=2WoPnsB29hUckWtcGnITcBWAYkI4fEkgOq/g+GkQSrg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CdUjq1lmGLSEkceVIsPK4mcMvoTlU6mzYX85UcediW9nGRqjHSuVu9sg2DayYT96A
	 N+okn6D7dxr8EWgMB4x/KM+skZh3kTHzzpZ38tiW9WmmJbulBl8ivHTfpaILlWOR4z
	 7au9/ebGN6ddyqmMJ0mg5oJHr4FI72szWOMQmSvVi9zIVLrWYHcxEBeGH+RvGI94IF
	 oWuwprZALkVJfkJ5AxUqylf+19VtAH1UNLa/+EZ/VuS+dNoWIJm4Mze5HVz5QN847f
	 JW7Y7TOKkGJIScZEJx5IrRsfbQ1XNTUhGMqVml7kjeypIhF8hGAJy9CDgUhSXNNsKK
	 JUF0tswDjFfnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9B7E4EC57;
	Tue,  1 Dec 2026 08:32:40 +0000 (UTC)
From: Jerome Mohm via B4 Relay <devnull+jrmmhm.kernel.eldare.de@kernel.org>
Date: Tue, 01 Dec 2026 09:32:33 +0100
Subject: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvIAp2IK/MvZgbeaikEmjIoj/b
 t0e7+DuAOMsbNBWB2TexOSrBehRQf/pdGCUVBhc7Ty5mnBa54CiQ2YztCmisSZ0XfCJqEnBRyj
 tnPkt++/7BOUFXn9paxy5X+4jnOcFraP4gX4AAAA=
X-Change-ID: 20261201-kup7-ingress-skb-send-2a76d115d76b
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Alexei Starovoitov <ast@kernel.org>
Cc: Michal Luczaj <mhal@rbox.co>, linux-kernel@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Jerome Mohm <jrmmhm.kernel@eldare.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113960; l=3154;
 i=jrmmhm.kernel@eldare.de; s=20260928; h=from:subject:message-id;
 bh=l/C6wOTK3kAY5rP7XR2Bqf/RMz5IeQOwhkMDLELMwv4=;
 b=CVTQ9tZGKDiDd8YN+DmyOJIbE+iLHt+qBtlJGl2pQXjc3aOdPDazvN90DwI3cSOcAy5lbcDkO
 8zJWAe0Z2G5CgcS6xu7XU7Aur0sKLF6X5vr2ZaaxVlGok4T82oIQMMp
X-Developer-Key: i=jrmmhm.kernel@eldare.de; a=ed25519;
 pk=xRCxNXbnNottaHpmvPDAOC9NuMJxqKo24abkehKRVlo=
X-Endpoint-Received: by B4 Relay for jrmmhm.kernel@eldare.de/20260928 with
 auth_id=1075
X-Original-From: Jerome Mohm <jrmmhm.kernel@eldare.de>
Reply-To: jrmmhm.kernel@eldare.de
Content-Transfer-Encoding: 7bit

From: Jerome Mohm <jrmmhm.kernel@eldare.de>

A blocking recv() on a vsock socket in a sockmap can keep sleeping
after its data has become readable, until its timeout or a signal.

vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
__vsock_recvmsg(), which waits for transport data and never looks at
ingress_msg, where a verdict program puts the data. This happens when
the socket is the target of an egress redirect and its peer does not
read: the socket's own data queues behind the redirected skbs.

Do not count ingress_skb (tcp_bpf does not either), so the reader
stays in vsock_msg_wait_data() until the backlog has moved the data to
ingress_msg. Before the prerequisite named in the stable tag that wait
held the socket lock, so this must not be backported without it.

One behaviour change, read in the code and not run: a stream read of
at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
waits for data, as it already does when ingress_skb is empty.

Found by the netdev Sashiko review of an earlier patch to this file.
A way to trigger it, an egress redirect to a socket whose peer does
not read, was found with the help of Anthropic's Claude. Reproduced on
an unmodified kernel in a VM over vsock loopback, with stream and
seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
with its data queued. With the fix it gets the data. The vsock
vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
and sockmap_redir tests pass but do not reach this case. I did not run
this case over the virtio transport and did not test a tree without
that prerequisite.

Fixes: 634f1a7110b4 ("vsock: support sockmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
---
The review named an ingress redirect as the way into ingress_skb. For
vsock that returns SK_DROP since commit 9c5bd93edf7b ("bpf, sockmap:
SK_DROP on attempted redirects of unsupported af_vsock"); hence the
egress redirect above.

Also run: with skbs in ingress_skb the read still ends on timeout,
signal, shutdown and socket error. The test programs are available
on request.
---
 net/vmw_vsock/vsock_bpf.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/vmw_vsock/vsock_bpf.c b/net/vmw_vsock/vsock_bpf.c
index 41307759da99..c1bc4ed04680 100644
--- a/net/vmw_vsock/vsock_bpf.c
+++ b/net/vmw_vsock/vsock_bpf.c
@@ -14,7 +14,6 @@
 
 #define vsock_sk_has_data(__sk, __psock)				\
 		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
-			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
 			!list_empty(&(__psock)->ingress_msg);		\
 		})
 

---
base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
change-id: 20261201-kup7-ingress-skb-send-2a76d115d76b

Best regards,
--  
Jerome Mohm <jrmmhm.kernel@eldare.de>


