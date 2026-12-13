Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131194;
	b=F6oz3xtpWVZ7+m/k9i2gwTW1F2arYbRWY5tC9Cs6INRu/O+GhtJ8W/356xyQWqDgo0VW
	 X7pFkwxe7m3/qyyKDBgYkHAxC4nefUgo5RtBKUVbp96wH8JF+L6bxggxIr7YaZZyqk3w6
	 c9AqLmvUZGVQ9XHwF/XzuP6HJqM4J/tIxgyQyoUivl1PImMzXJG/8ZVRvLkszasrufTF9
	 Xsk6Dg/56nQoDOhi/G6AaNOeShoXI61cRQppWs7tle4N+Dhu9tGdNLJp9gUVCayK1/oR9
	 b9DLg+p2Q/sBFTzIE+NOyl4CM8SDBqrl29mZQ/pbIZtNF3/QHRIjvGyMA1TczUU6CBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YQSbrmmoKLI5xOV7zhDp5h71qKBhj+2YNYOG3uE3Fh4=;
	b=TX6RsqkIfGSVOxkaWOwaDlThsxne//bfK+/OQYQ69Vlm0EYC+FU7OMFACqUpnSesdyou
	 vPLHRdaXxMioO6KwSyMrwO3dVBzpHQ3worTlkOboQcFVevkwR8l+8qsK1Sx3Gs7EwKB0N
	 DcKpbnpb96+/1i6WajLCkt1Cq0cewHIK5E+S/qKqrD4bC1Fq5gkk7yMCq8yxByeY6EbDW
	 yPdTC0k/AxqIn8TxDhWjqTt6NTSTlEJxKWIpkNuqWR+ZmXVYncAoWrWe5xiDNj5d0Av0z
	 kyNOPF1HYRnr0fdCYQY08TOgCZcXPVFnUahTUfZ7lw4oiLRyibd5IpYXz/fhpXn86xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bruJFYee;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66825606A329;
	Sun, 13 Dec 2026 03:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bruJFYee
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797131194;
	b=DWFPDsvc9/ZA09U7+eQ5aChYDc8AkAkhVn0+Eyh4PlcmhH0651HEu+pxanl+/mYb89xm
	 BJgxlQvLsUZ1iTTe8k32RkDHkuU9iF32AJZe4mmrKgKX+VC1tpIGiI9PcsWJYm98W/Ods
	 nKjiP7Xs2pY7FUVCmGbQaB2VhUnExfEpLdoWt67smnv0Lnj6kgKQ8pZS48bl3GGwIU12M
	 +c8EEN7JkepiSi51FhB4/OIujSwxARL2sw777LNNrGIWMlIyO25F3+shYaDCvWG3ELA5s
	 1f/Sx0JZ7pR2IYkLieWX7KaDdQldajAcq05QGCeDMpdq7bRPcFrP6XDvM/TPM5nmSwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797131194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YQSbrmmoKLI5xOV7zhDp5h71qKBhj+2YNYOG3uE3Fh4=;
	b=IiL+Y1nZkJ5YIpnn/rxDwMHucS3mw+dPY2vUiIV7gVaa2OWKsW1IwHbGSM6T8nvFeE+B
	 iMU09O3j9qIh+VXFEZfRy+y/fnN+IAL9JgEdsu4oE4THUIpIpWck0Dxwmhps22UsjYnZP
	 +vRUlLmwXFdA1L6XO1Ri5K+keczZHUHzmNq++gR4siIonFPFnY3BOPLVMak9iNQTcBR7M
	 dgdJCE9cb2c1nUg6dbYbAtVjlv92iJF6GkvTsP9P/31rXOJpPRcz80cEbAmLGUlvLAYvP
	 3yvCwllWywaNvfKQG7IGtVQxJDGw+Ah+vMblOfs6xDt89EuhmUHBOl83uBFMBNzadFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 886031F01563;
	Sun, 13 Dec 2026 03:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131194;
	bh=YQSbrmmoKLI5xOV7zhDp5h71qKBhj+2YNYOG3uE3Fh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bruJFYeekN7sL8qIMA5w1hEQa7N2W/mMC2q4LBO3mRxXKwuxCnDW/cjlwy04aSUdJ
	 F+EbS7PsOhhdfiA+mqwKUG8VhbdP9WEFVA0eAfkjAuckz0fd+FUPI3ECBL+QJKScJF
	 ApYrrJvri2SsTrls70+xCaNZW6bcqpaPtUTXOcKLMj104H6jKUXYCsINpvLoAUynzp
	 Z5gAiprZ2rO8zvh3fmywDoVEPTLNhPbIqvtPsnZTUzy3lt1/3DX4JSbxuWwCk09QOh
	 U6fwcd/mNBZEz6wPTp5vTNoxYW09k868sY37CisOAJlv47fU8lOle5QSLV6Mj0LgWk
	 Er9qlMQG5k5QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 171FD531B4;
	Sun, 13 Dec 2026 03:06:33 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 10:06:22 +0700
Subject: =?utf-8?q?=5BPATCH_net_v2_1/2=5D_vsock/virtio=3A_account_TX_skbs?=
 =?utf-8?q?_to_the_sender=E2=80=99s_memcg?=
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
Message-Id: <20261213-vsock-l2-v2-1-90822a0ee463@gmail.com>
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
In-Reply-To: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797131191; l=2110;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=apePrzES6aFfHFw/AvNfA89T+ITR119pyE2YYicI5YI=;
 b=HMuj6Ejh0mNGy+zFsH0janW2R4+b6ZirXfJ3O1lwxfKSZ7CPGldeYftjD/zo0qxmV99ZYmkC7
 e5d03U4gDVxCc0apQzXXzzv50h8Ib5l+jg8bL/6GHqkrOSqpI57Dwu7
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
the memory is not accounted to any memory cgroup. A socket's receive
buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
keep sending until the buffer is full. If the receiver never reads, the
queued skbs stay in kernel memory which the sender's cgroup never sees,
so an unprivileged task can hold far more memory than its memory.max
allows.

Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
already do. This fix doesn't add a cap so a task without a memcg limit
could still queue up to the buffer size per direction.

Only packets that carry payload are charged. Control packets (credit
update, shutdown, reset, response) have none, and failing them at the
memcg limit could stall a sender waiting for credit or leave a
connection half-open.

This issue was found with the help of Claude Code and confirmed with a
reproducer.

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df49..3c844ebf31db4 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -227,7 +227,11 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
 	if (!zcopy)
 		skb_len += payload_len;
 
-	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
+	/* Only charge packets that carry payload. Control packets (credit
+	 * update, shutdown, reset) must not fail because the memcg is full.
+	 */
+	skb = virtio_vsock_alloc_skb(skb_len,
+				     payload_len ? GFP_KERNEL_ACCOUNT : GFP_KERNEL);
 	if (!skb)
 		return NULL;
 

-- 
2.56.0


