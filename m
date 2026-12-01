Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087246;
	b=k+IzdA0ON6MQFTpMPWQQgQG179aQQV5u8MN2URISz817t5FE2ZjrYFl7QrxtQPDKMTg0
	 3Dwvzo+BFUQgDxOJguQzyXvMJYPnk8BGQqIEpeSkNk/7MSTiwNIky1zKvaFmxGgMj6nxH
	 sPT1t2rKByOv1kY5ND6EFF9F1LrkBwFuA0L7yCsz8StshiVFO9Od1pr3pUwOxoo7Sp5dv
	 36QDJuZhNtLRx5XFQQXSgo6zPbZcxGIInWKC+KDG45jj+hHS1SrmPcYrEAS0i/vCY6JzC
	 np7JdeXifqJibN9wajlnLNys4/Pt1HtELDq9ed5NZ2TjirWB0Aj9a/q+lkj3MalDf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=4nu/TBPkR8qMOWwjzmiFpAr7RHOjU6lAJRgoEG2e+pI=;
	b=EPaQ1Wpc4YToBAnuOtOaxOnErEvc2Ud4YHaaAJkPPX2V2McdQW+e4jBCzTem14Zm7PY3
	 84YJV9VhSrHQWaghCW5xJJKOJfJ/L8AEbN/0P8nVdVvY74IuWO2ArIT6JtQVTOoWJvVxE
	 MkyKDC/RCEDA7nrnPYeycRjvf+BArqIjNXdjoyKr7U7Rk6epGFiIgWG/f8Iwr6maoPA8u
	 rfjdMRbmGJFr//VaRChMY+zJoVvdZT9fkxixweJxO85J0SFhDFACdq5WSzKkqoXL5PlzM
	 RF+4rbLDLdEvVat2yW44aZe6EuHgmFRN4oFUMJ0mUB5WymsXImk/YE+h75bNDnhbepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mcNpbcIw;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F236606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F236606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mcNpbcIw
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKVdQP1640770;
	Mon, 30 Nov 2026 17:07:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=4nu/TBPkR8qMOWwjzmiFpAr7RHOjU6lAJRgoE
	G2e+pI=; b=mcNpbcIwM4sgdkZ5wMsXeCYTzCgRVZyC5255gWy8j7br5f1teLxDZ
	SQ9oZoEYaQSSrTHnEeHZM16z8lhdHeFgGtppaBcy6vt2j/VkKszp6lQ3LJMlfxhn
	9nMwdDXvI+JK5dmmXa6NqW+uolWXk/VgGnl6E+PQXR6SXlEpEfMdfdn4g0FRFm7r
	nMH3VZrdhMVKOA49ETb9yC+/OOOuRpEeY3PumacbZNYFftlXyCYwpiJHap5sUit1
	mG806kd4p1ZZqqksYcQD8ObSWOhfxhyl3TWwEA84izPN6hV8wflJobPwnwBJ81uP
	QC+IrH/yvIGOCk6ikkzThLcWp4EmRypcA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7y4nnbkq-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 30 Nov 2026 17:07:11 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 1 Dec
 2026 01:07:10 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 30 Nov 2026 17:06:51 -0800
Subject: [PATCH net-next v8 3/7] vsock: pass the netns to
 ->has_remote_cid()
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261130-vsock-guest-ns-v8-3-5fff852d325b@meta.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
In-Reply-To: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        Eric Dumazet
	<edumazet@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>,
        Bobby Eshleman <bobbyeshleman@gmail.com>,
        Bobby Eshleman
	<bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: d2EkOLkAKtOXHkgtXLAWOzAL6y87Ex81
X-Authority-Analysis: v=2.4 cv=cfhHPXDM c=1 sm=1 tr=0 ts=6b0e1dbf cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=XJcQsa36eN5O9Fc7FbYA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: d2EkOLkAKtOXHkgtXLAWOzAL6y87Ex81
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX82SnheHiq2yR
 +sgiV7l7YHecMU6KZ2e70SOhTjeRSp+mtd8rdznjKmEz5QgXiP8pb0jo16ovD4US5aJwC9WIhnB
 RGNWGKZoyTRId/e+nO/FZxGWqmbg/WhBDQF3w+EZ9y8U+JQtu08LyUfnzl/E7R+UT18cpPiD7W2
 VVsmGpSpLNFKt/V9AHBLCzKhuiJC4RxIa7+TJ4P9tDrR3S1c8Wl+CC7gb0UpE5pclKyeCDLwwOp
 0HtB4rHCL0zSPfbzM7VGO1zAou5n54JbTdhcuxKu7kgka/byGNC5atdqqEtk3HKT0z8KE6YYMC0
 IeU6h79qSRZS8NkPArcVGuqzlUZ4L5ajcfJEr2rXe8OIK1BwCq0CGof2kH442IWl1pEMFrFY+6Q
 G/AO3xuZQ9FkFFzPYoYRzlcZ0X3hUpR35fNY/awkDehQszjvgD9tP+29ckFLgNDyhDZ47pmaQAB
 WS2KshNIFnyS12cz5bQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX8vOpAIinjlUL
 ebl//tTGPhdyhZmEkBgE88wNosXcCVCZSmdv1n3dqpbBbgapQywrXKGV8xtF8YLm1hHP1G8kX0Q
 TWEOfrHGRyuygBQhM6sGAF8v/21ZmCE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01

The transports only use the socket to find its network namespace. Pass
the namespace instead, so that a later patch can ask whether a CID is
taken in a namespace without necessarily having a socket on hand. This
will help with avoiding CID collisions when devices move between
namespaces.

No functional change.

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 drivers/vhost/vsock.c            | 4 +---
 include/net/af_vsock.h           | 2 +-
 net/vmw_vsock/af_vsock.c         | 6 ++++--
 net/vmw_vsock/virtio_transport.c | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 3de1f1920717..0135abe9589f 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -92,10 +92,8 @@ static struct vhost_vsock *vhost_vsock_get(u32 guest_cid, struct net *net)
 	return NULL;
 }
 
-static bool vhost_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
+static bool vhost_transport_has_remote_cid(struct net *net, u32 cid)
 {
-	struct sock *sk = sk_vsock(vsk);
-	struct net *net = sock_net(sk);
 	bool found;
 
 	rcu_read_lock();
diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 0ddcf2325ba5..2a70b961cb45 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -184,7 +184,7 @@ struct vsock_transport {
 	 * CIDs via the hypervisor (i.e. supports the fallback overlay). VMCI
 	 * does not implement this as it only serves CIDs 0 and 2.
 	 */
-	bool (*has_remote_cid)(struct vsock_sock *vsk, u32 remote_cid);
+	bool (*has_remote_cid)(struct net *net, u32 remote_cid);
 
 	/* Read a single skb */
 	int (*read_skb)(struct vsock_sock *, skb_read_actor_t);
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 3349baff181d..649bdf48d03b 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -633,11 +633,13 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 			new_transport = transport_g2h;
 		else if (transport_h2g &&
 			 (!transport_h2g->has_remote_cid ||
-			  transport_h2g->has_remote_cid(vsk, remote_cid)))
+			  transport_h2g->has_remote_cid(sock_net(sk),
+							remote_cid)))
 			new_transport = transport_h2g;
 		else if (sock_net(sk)->vsock.g2h_fallback &&
 			 transport_g2h && transport_g2h->has_remote_cid &&
-			 transport_g2h->has_remote_cid(vsk, remote_cid)) {
+			 transport_g2h->has_remote_cid(sock_net(sk),
+						       remote_cid)) {
 			vsk->remote_addr.svm_flags |= VMADDR_FLAG_TO_HOST;
 			new_transport = transport_g2h;
 		} else {
diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index b39c001260a9..1ddb6839a8fb 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -548,7 +548,7 @@ bool virtio_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
 static bool virtio_transport_seqpacket_allow(struct vsock_sock *vsk,
 					     u32 remote_cid);
 
-static bool virtio_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
+static bool virtio_transport_has_remote_cid(struct net *net, u32 cid)
 {
 	/* The CID could be implemented by the host. Always assume it is. */
 	return true;

-- 
2.53.1-Meta

