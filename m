Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269782;
	b=nk6wQkoFhC7uXg7RDHd4ZraXjFVJQ0LSUbtzqdP5ZznbI9MG47RJVE3I6rj9vzXI/Q3U
	 EEj17cMVkZDPwI2sc4C9UaxaVy4KrzrkA4BFUNxe6ajfcMpXg0lUf5/KOQp1O648LkeG8
	 FgdBcxTS+DsF50UYl2CEXFQX1DIgIOyJeFrgZI/WWVVxzfWb9aOk8oaKryx/dwr127UJd
	 2xCMbz5IQJqeF1Qmh7tmMp1Z04GUVSoUXqChs3roRRdBOWKops7huI83HExkSrJgluBFP
	 o6KNvUjhefQfNRfyYeZERPCn3FlP1kIdY1NPcftvMGdlcmV8XzFPM21gEdhtVARHyQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=urwGT9B7EqXmS/FWwvBcf7hGnhSgEbydt73MoeSM9yE=;
	b=e7nPcXbf0If0GeygTilSbrN5p+wsjuOzS0ZS8L6lWTtiYG93JsIvzysonphWNDbjrBWm
	 0mc9mQQjEim+9QwKHcQCWBNXQdoawhXQrQSqfKdEIBlRMcEjKLpsMI7dVgSHRwfavAolp
	 i3UEM260BOF4RjL8y8ASHbJ9etlNfFk8Wv3sNtwTN8gnyb0b7s5CkNrsDxmxrlnxKoY2l
	 VRPDlTJZ/NuOxg9JDmrmjxjCPzFBBeekeGsgtslS+9ILXt9TQuBeImbu6mi2DYV+Etq2E
	 1GYyYdGEv9up/OFNfzbtU2m/BXOMmIVFPwT/RajcGYcHs4TqQ7WF8n36oDbIEye88/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTwNvB6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475F3606A336;
	Mon, 14 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTwNvB6k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269782;
	b=XfD5ngbRARUke2LY87pPXIRt59y3dcIxauMBtisYuNWqY1Yly0upmdWVwiIn0Vt+l7Z0
	 8EARmIOcz38F8bCnVqvKq1FvvVMaNalb4Z1m4bSVw0EnU0FCTaS9jBs1PGEXXtzWRpPnX
	 EnEmqwxyDK8NMuSsgSh25KsWyiANGf3ylliJbnxMKfxPn6UZBVQMXLiHyoOhDWbFd7QTR
	 VIErIY/byoy0Gl2oDd8hx1NpQPeF4akAiFezA/bqfiM3vdl0dcvzJpSqhNVFnNdJX8vav
	 Sp+uf6F3ytJpkzT0q3/ZaTD2VW+5lDiIj5ADvF09N4q3Iu+7nWKFt79nsTkiXcwoIqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=urwGT9B7EqXmS/FWwvBcf7hGnhSgEbydt73MoeSM9yE=;
	b=d29M4PioiUI3pBwrPPZ6zo71gP0ifxY4kwYjUNj/L+0wQ3SChjNNYCUX7DmJ1jgBJk7I
	 6fA1qVjv4Fcdb7Ey1WNgUS8Qej5dLxsUdpExpRM0yWiFo433lWpDzhWmc5GjYJ3sOXK5m
	 i+LAeATYb1QxdK+T8QHqVHJ76ARrdUp2+nfiSah9g6JG5555BIFGqnS64HngBkwLb2P7r
	 HKNjbIX9GrSSWIURYJ+aNBJJHSqrRrRf7AFeO9fDTOtHFcg9JoJgF0zMQXiZ4NSn/Kjp2
	 KjkFiUVg53IEIH/9e/J/FwdfN13J02bvmK0CBgwhvsxORYKIabiD6u0uY8XrTIPWZ3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBE0F1F01568;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269782;
	bh=urwGT9B7EqXmS/FWwvBcf7hGnhSgEbydt73MoeSM9yE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WTwNvB6kriBLZHQQm5lRBDR1ACgda4mDzW7wrQTeXr/xfzO8V8Lr6Vi3svxauX2+S
	 511JktXSRmNHVUhNcH5C11EUgIZnOXwXsDEwoVl0+9eIiLfx2KnCgpDb+aoAXj3tFK
	 QLjOpeYEIlaciPPDq8IGHOBumzvRM4T3zqiSC+pzkhXw28EVGeFCYfKmrvlyAeRn6N
	 2LTKvl+RmcZnDIRyN6F70NUjtfQjGbLVqf6ll+f/pT8mzI/n4bClV1kwU92HudcvC1
	 S+MJdylN/IxK6M31KzIourWoi4loo1i1LslQInJHf8oaU8LOc6DHhcQMaRDYwKsVgE
	 O23tZY4wuHeiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77D8253CA5;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:36:01 +0700
Subject: [PATCH net v3 2/4] vsock/virtio: charge the skb built by receive
 queue collapse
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
Message-Id: <20261215-vsock-l2-v3-2-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
In-Reply-To: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>, Cindy Lu <lulu@redhat.com>, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269778; l=2516;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=tWGsn+GVzoj5eA8rdhVcX58j5Aq86Kgs+biu1gyLHmk=;
 b=7WPkEwYv4RbylfGJFkJU87deFlxUZVDsWofrXdthbMFfjf7HQswGJhFMT+8fn1P03ZiL+xYYn
 Z4oyXrq4WQBAyss+KGMQZbf5v9LNNHL2840i66pzay36c+JLM/oCmzM
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

virtio_transport_collapse_rx_queue() runs when a socket's receive queue
reaches buf_alloc / SKB_TRUESIZE(0) skbs. It copies the data of small
queued skbs into a new linear skb, allocated with GFP_KERNEL, and frees
the originals. Now that queued data skbs are charged to a memcg, freeing
them uncharges that memcg while the copy stays in memory uncharged.

Allocate the copy with GFP_KERNEL_ACCOUNT, so it is charged to the
context delivering the packet. For vhost that is the device owner, the
same memcg the queued skbs from the guest are charged to. Loopback and
the virtio guest driver deliver from a kworker, which has no memcg, so
there the copy stays uncharged as before. That undercounts but doesn't
get around the limit: collapse frees little more than room for the next
packet, so the queue stays near its cap, mostly small charged skbs of at
least SKB_TRUESIZE(0) each, while the copies hold at most the queued
data, which credit limits to buf_alloc. So they can't grow past roughly
what the same socket keeps charged.

The allocation shouldn't reclaim hard or invoke the memcg OOM killer
while holding the socket lock (and, for vhost, the vq mutex), so add
__GFP_NORETRY and __GFP_NOWARN. If the allocation or the charge fails,
collapse stops and the queue is left as it is, as when there is nothing
to merge: the new packet is queued if it fits, or refused as before.

Fixes: 2a12c05aef213 ("vsock/virtio: collapse receive queue under memory pressure")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 net/vmw_vsock/virtio_transport_common.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 198ddf6765dd1..cbd69fb8bf4fa 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -541,8 +541,15 @@ virtio_transport_collapse_rx_queue(struct virtio_vsock_sock *vvs,
 				goto next;
 			}
 
+			/* The merged skb replaces charged ones, so charge it
+			 * too, to the context delivering the packet (for vhost,
+			 * the device owner). Failing is fine: the queue is
+			 * just left as it is.
+			 */
 			new_skb = virtio_vsock_alloc_linear_skb(alloc_size +
-					VIRTIO_VSOCK_SKB_HEADROOM, GFP_KERNEL);
+					VIRTIO_VSOCK_SKB_HEADROOM,
+					GFP_KERNEL_ACCOUNT | __GFP_NORETRY |
+					__GFP_NOWARN);
 			if (!new_skb)
 				break;
 

-- 
2.56.0


