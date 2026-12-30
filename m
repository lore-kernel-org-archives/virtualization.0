Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619373;
	b=YPGuCW9lUnmxsC0keqfMNYUljcQaVWNwzrCT7lo8zQvyL6bHQxi9r7TwlRQ/PEP4nUj0
	 nX8Akp8FSGLFCfbjU+zh/17+bhZTqXxMYLon4ORrpXo2LVOfHe1eOZzJUCfUIFgfa16XF
	 SOKmKDp/akEA6CivvVpx+C8kJITOVArW+u1PRrQqavpTzx4bWCJOJR1Gh/+qGvZWKMWB7
	 amW7B6jDyVsr5ZZqXUizTrEE3m2iIooUu8OsGkerTQrcPRv28pCvfndwF3SAwhL7gLasc
	 TYyNm13QZyPEZ+8hqUpsqsdnxr7M+tk7kKuUqQZ6OEdQ38+x7JHHetpBkepB88C+0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
	b=wXCy5PK7rgm/PiZCpOLylFBv+vSa2cPMWJK/SUhL33j381buRJFEJRp/pntbVzXc65dG
	 Zw1TRSZF4595n5P9Chd8ViVmvXQo3Ht2jcR3fpSRuiGb6GJyV/oDUmLSnfdQX7cg6o2ua
	 Rbu8T3QwX5WD+reR5bUBe1LpeREIw5OoqCNHC8Id6QMQMW6v4BFeq65hWmB7Vy5yOJFRJ
	 MxNYYttO/TlNTM67rwnYEnX3Sz1t0WSt8C+JLOGf3lopH98Ji8W857xX900VPsgR0jic3
	 cFliIyPvzyffW9gKZJMytBP+2Nl2eH8F5IwscFyXzmjWGeUI1oiribe9IDhLJiOitYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XZm/sls1";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA67606A682
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA67606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZm/sls1
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so306448a12.2
        for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619372; x=1799224172; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=XZm/sls1g/IhKViFuguf1N7e4JL5clFh2mR3tsryckGi1ftMV7JOMl9KztX6A8Ui7r
         XcnXLJfugMXlZP//+h5wtdAx74qPH+2Q0RGV68WmW/zw+pPueSF9Nt83FF9JoP1mkb59
         E76jT/Dip1Iwmb/lzAaXIHmgZvI2iR4sdMPjTQsfOZzTkhc4xygc7K8VRk5j32EKu6cu
         dNjFpPt3yyovLKO7kPAgvxezIET4T/U12U2mq2Shz/1T6aofhrHT2rb6HbvEYkLoRFfR
         jPAIg9LYFuFniu0OfOzLwkw6sb1tXpRGtsAWjKgdxyOHufDVkRt8nJUgGYEPTiNyMJao
         d5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619372; x=1799224172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=CqPnUaXbw5F5uQmwlKGMzarM01lGGPhJDYsO5TR1wHiOGd/8+CsJFQrLarD/aW7HPc
         +DbuKdjy4v/GbkPiBaZ6Lrm+VC5470UiBHPlJhwRH/qNhWk8fXH6fRm4uJILdXXVDLUk
         4JuN25MDP4V79IlnTtX7JQO3fBP/TRtZe7cK+aXEzRC51OXId68m6Vn5aXmlBea1tE9l
         W8ALKk40fh0Rhv94kroCue10OyxBcwvtL5DVLnzH9Fu2SKnr91yVZDbgbtETFZ9ngTeY
         mm+kxdQ2OIzF7XwDtu0awOPbSEZ9H1VA3kMBW5sHhRsLkFuYAd7pTADKP6iwhGGdcF/7
         7OBw==
X-Forwarded-Encrypted: i=1; AL+hErF6R4pwEqPBdwuQ9ck5Z0613ZqO7qAtRS1alh8i0R8ezfmqzyBP+r8q5rMyIzIILSTHBCFzkX0OoolzyCu6jA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMDRAaYBxECZ591qbloeKQqFkpoRkc7Bkl6qHWQ1wZc01NcawG
	k3oTbfCeYHFC6VRniC02A9rAjIdlZmN3TBlSKAXSZ0zwHkME6PdgAHw3
X-Gm-Gg: AZFdTZd/83jBOUbcECd0qXYJH37EOEzCb65AoHgfNrayudkRX2K1UjVyJesa1lIHEwQ
	2wkLRVppDL+3et31DUmdK5V2uzdIcwnQ+fOnS3c+jCnn/l5taYC49fqSOu0exPNhFKTxwVS8ZHU
	8xv3eW08edk62BdppX20ysHsrM2T/B3b+gMBIEAAcNpmRWBxDbG2/zJwuErBTAjLCNDD/pGnYLB
	7jjPO6xCq0CKnw5UjLQ4cOvaCwe/z5f/Hj4Rx1sq81xgUysfwpQ6tKBDTK2aw+Yb8z+P37HgwKp
	tj/6l0Ar5/LGCd+U8TimxtWeORXU0NbMER4xGBpRSKHea2bAWmbfor0Vchx16hroo1m+Djpk1CQ
	ALzTW0w+anSSmMnT0rIgvuYSGoha0KxmA9ZRDY3iwLgkNYYCbeKb1jbrJbEPFSXgGmFjgouaTgU
	UijEh9ADiuC6pSXu0f1u6+irggwBnTbgTBP9n2oG7aNk8kKrsSPkNukrJ17dMnQa5y3jBS7N99Q
	Z9CN6MqWaHeMrMzDyoLc9gkh2VGRHx3E7esCbjpkwW9MJBwLzdFk+fojqNGa8KxbHDkRrL3PJkt
	CQ+L8S1z8QE6MXFq0Uvu6s4dn9qd6v/dZF8AKBcEQPu3cBA5tEfG5+qsNmUQg9ogm/B2tzOmjGK
	u98apXcIB
X-Received: by 2002:a17:90a:d2d0:b0:3bc:74d:bab5 with SMTP id 98e67ed59e1d1-3bc074dbc70mr13989137a91.60.1798619371480;
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm42059416a91.13.2026.12.30.00.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net] vsock: drop the transport of a failed connect() in listen()
Date: Wed, 30 Dec 2026 13:59:15 +0530
Message-ID: <20261230082915.47911-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(), same as connect() already does when it
switches to a different one. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
I hit this on a plain Ubuntu 24.04 VM on Azure (7.0.0-1027-azure). One CPU
gets stuck in __pv_queued_spin_lock_slowpath(), under
virtio_transport_recv_pkt(), and about 30 seconds later the VM is off the
network. hv_sock and vsock_loopback weren't loaded beforehand, opening an
AF_VSOCK socket as a normal user pulled both in.

I haven't run the fix on Hyper-V yet, only on mainline, with a small fake
G2H transport that copies struct hvsock and hv_sock's init/connect. The
crash is gone there, vsock_test over loopback gives the same results as
before, and KASAN and lockdep are quiet. VMCI looks like it has the same
problem, but that's just from reading the code.

Michal's "vsock: enforce no-transport invariant for TCP_LISTEN sockets"
from September would have closed this too. This one is smaller, and doesn't
break listen() after a failed connect().

I used Claude for a lot of this (finding it, the patch, testing). I have a
reproducer and will send it to the maintainers off-list.

 net/vmw_vsock/af_vsock.c | 51 +++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980..6455707 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -575,6 +575,27 @@ static void vsock_deassign_transport(struct vsock_sock *vsk)
 	vsk->transport = NULL;
 }
 
+/* Drop the transport left by an earlier connect() so the socket can be reused.
+ * The binding is kept. Must be called with the sock lock held.
+ */
+static void vsock_drop_transport(struct vsock_sock *vsk)
+{
+	struct sock *sk = sk_vsock(vsk);
+
+	if (!vsk->transport)
+		return;
+
+	vsk->transport->release(vsk);
+	vsock_deassign_transport(vsk);
+
+	/* transport's release() and destruct() can touch some socket state,
+	 * let's reset these fields to have a clean state.
+	 */
+	sock_reset_flag(sk, SOCK_DONE);
+	sk->sk_state = TCP_CLOSE;
+	WRITE_ONCE(vsk->peer_shutdown, 0);
+}
+
 /* Assign a transport to a socket and call the .init transport callback.
  *
  * Note: for connection oriented socket this must be called when vsk->remote_addr
@@ -663,25 +684,11 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 	 */
 	mutex_unlock(&vsock_register_mutex);
 
-	if (vsk->transport) {
-		/* transport->release() must be called with sock lock acquired.
-		 * This path can only be taken during vsock_connect(), where we
-		 * have already held the sock lock. In the other cases, this
-		 * function is called on a new socket which is not assigned to
-		 * any transport.
-		 */
-		vsk->transport->release(vsk);
-		vsock_deassign_transport(vsk);
-
-		/* transport's release() and destruct() can touch some socket
-		 * state, since we are reassigning the socket to a new transport
-		 * during vsock_connect(), let's reset these fields to have a
-		 * clean state.
-		 */
-		sock_reset_flag(sk, SOCK_DONE);
-		sk->sk_state = TCP_CLOSE;
-		WRITE_ONCE(vsk->peer_shutdown, 0);
-	}
+	/* This path can only be taken during vsock_connect(), where we have
+	 * already held the sock lock. In the other cases, this function is
+	 * called on a new socket which is not assigned to any transport.
+	 */
+	vsock_drop_transport(vsk);
 
 	if (sk->sk_type == SOCK_SEQPACKET) {
 		if (!new_transport->seqpacket_allow ||
@@ -1994,6 +2001,12 @@ static int vsock_listen(struct socket *sock, int backlog)
 		goto out;
 	}
 
+	/* A failed connect() leaves its transport assigned. Listeners must not
+	 * have one: packets for them can arrive from any transport, which would
+	 * then misinterpret vsk->trans.
+	 */
+	vsock_drop_transport(vsk);
+
 	sk->sk_max_ack_backlog = backlog;
 	sk->sk_state = TCP_LISTEN;
 
-- 
2.50.1 (Apple Git-155)

