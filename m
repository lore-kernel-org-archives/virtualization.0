Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086434;
	b=g4rw2kvcx821xQegy7JZQv+NIUGnJ3UZ5aGxRaBQWqQMLabaR/hybUL3hXlu2Srp7Nhf
	 bK6IBkoZZ565IGveO/Zc8tuTKHxy7kkBedcZf1UDH8s19tq1CjuZwVdS8XtZaZNAhAzZm
	 Nbusrvzu9XeBpL9eRRRRylS+NE1/Cr0fmg5+y4Y4agn9oWuRjVMLIcAvRoDdJ2ezOXlcU
	 bJMV5/3x54d3qruW+UVpCvX2xo92jja9e1VzV4XO4y83ALtFN5Ct6UhqPpvGvtmRCw8Sn
	 7GZ39KgorAygDog8PARTFnrVdk7VCEQJsXLFFMoI8T0RwsZuxvF8WuIL65qtRyofdzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=AbwfQLsZqNjkki2jlUN1e2Oi1OCjFMB3qHzxGgfQ6Tw=;
	b=zm4ZVz5aK7fRbrZQrrgfUsM3HI7/Y6dE2FoDqeXH99LqvVlZCI3KjTs8iFG2g4edNfV/
	 kDgixkNbLMJy8bgAik49tuxp03Bfi5EStung+obnAm7pfi11a1e/zr+cPUMT+pD/4266U
	 01Vmk6PKiBEEDYW50Xg/Hk5F4BWTbOo/gzPMK0+zN3N6/KFzOZDSCTvxTiW0Mtlrd+id1
	 AzoJ9ACQ3gML2o3G9oSTWk3H1WeBxbrOCjLLegD7Zi7u80qyOa07CYAu61tYYlJuXE5Ry
	 euBwYwjkMVzo4oi5Rw7VdCGCHN4FEjINaOvLamdJaYia/bfh3G1YKy4Xs3tsgjuQSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="A/nQuZnU";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357B7606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 00:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=A/nQuZnU
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKVSPV1362034;
	Mon, 30 Nov 2026 16:53:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=AbwfQLsZq
	Njkki2jlUN1e2Oi1OCjFMB3qHzxGgfQ6Tw=; b=A/nQuZnUIMyeM88jztWSU0g+J
	N+Fk4EGbwL/nYvr1HraQCzR5HPRR2QRej/IiMQD9YAZEhvTkji7DNVjQGRiYsgVK
	q8QUIC0a/rFikNehSfmIPaBzfNQV8ZVzmGldv+niQQdxWkrMV+5t3RHxWpfa7Ruc
	tvlvFmIkM9k3NbJDsidwZZ0XBEqi4HrQl4z/UvRQbm8hW4TtZscd4P7bsrjdHxNS
	indI77WOUNyqFDgmgbgo2L/X7BrxNzxdofTa0mBr/L30uFoSO/blCSoYLZfHleGR
	OvdSLFY5CFMzTb2IR45v9FpS1FBgFkT45nBokP7VFOkI0K42VNGYxcDCtD9Cw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wnbpfmx-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 30 Nov 2026 16:53:45 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 1 Dec
 2026 00:53:29 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 30 Nov 2026 16:52:53 -0800
Subject: [PATCH net v3] vsock: only undo SS_CONNECTING when connect() fails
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
Message-ID: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
X-B4-Tracking: v=1; b=H4sIAGQaDmsC/33NQQ6CMBBA0as0s2YM0wpFVt7DuKDtII3aGkoaD
 eHuJl2xMK5/8v4KiWfPCXqxwszZJx8D9EJVAuw0hBujd9ALkLVsiajFnKK9o40hsF3QPmJiJMN
 GW9MQ6wEqAa+ZR/8u6gUCL3CtBEw+LXH+lFOmkv6imZDwqEZDsjlp5dz5yctwsPFZuCz3hP5NS
 CR0plFdp6TSut4R27Z9Ab0wG+D9AAAA
X-Change-ID: 20261116-vsock-connect-close-1beb7cb51e7a
To: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>,
        George Zhang <georgezhang@vmware.com>, Andy King
	<acking@vmware.com>,
        Dmitry Torokhov <dtor@vmware.com>,
        Willem de Bruijn
	<willemb@google.com>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Kyle Zeng <kylebot@openai.com>,
        Michal Luczaj
	<mhal@rbox.co>, Bobby Eshleman <bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: 3tuFMPovA0wfYtEi89CJ4u2BL_-DxXUv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMyBTYWx0ZWRfX4VOMW3OvNLs2
 bys2g7hyTiUxREUUgEhlhU4hCJmLy9L6Oy1YokHViX25We4gAHDwkG0exGR2zIhlsubg4EjGhcX
 4/aE0oGw6/2X5+Y1DRKCq0OJUa1+yFhI+Em+bfuzZYYSr9bwG50nF2mcSXSsXFxvWQQePItYnTv
 aMO9OPYkX84FQeEGYqF+84Y/oIxRK6DnK/sA/SBvFlwgovXBvLi3mCsFdLZstHRcrZvWkC69/GA
 5NGeOROHTUtr6uUFxQuuzUCK4muVtwwDy5X8ikCD4rdNC+B8SsN3uQ3LabkRIAEskyHWbTHyNlz
 VtXDTxDeO6oRRz7DktTETmPLwoC7y42FgwCgacNfTsLrtlUzFvgOZri90t/BvKhDZkIMKI3IMjs
 pCS48uEvrn0Jauz8kdeUdHHxGbyQy5lqk+wkpsyVwDsRregcvGF/hAFcfAmD50EA6NA1XHwzZbs
 DI5sWZbYwRmTFUfu18Q==
X-Proofpoint-ORIG-GUID: 3tuFMPovA0wfYtEi89CJ4u2BL_-DxXUv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMyBTYWx0ZWRfX5K310qp9d5bB
 V5jciJFaFS2k6iMZhcrBwvTM/H2lOka1TAvI2XdxWwsG2hqt6JUN31Bd1WQiDGs9ihb0EB6BdoC
 ZTXDIlm4IdeOlbeP/maOXGV91Y/DRNM=
X-Authority-Analysis: v=2.4 cv=ct0OAF4i c=1 sm=1 tr=0 ts=6b0e1a99 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=LG5T7v2SAAAA:8 a=dWtmrrPeSTUMx1N8XlQA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01

vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
can complete the handshake, setting sock->state to SS_CONNECTED, and then
reset the connection, e.g. in vhost_vsock_reset_orphans(),
virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
connect() gets the lock back, it finds sk_err set and moves the socket
back to SS_UNCONNECTED. Userspace can then connect() the socket again,
and a connect() to a CID on another transport makes
vsock_assign_transport() release the transport the socket was connected
on.

Only move the socket back to SS_UNCONNECTED if it is still
SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
another connect() fails with -EISCONN.

Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
Otherwise a second thread blocked in connect() on the same socket can
time out after the first one failed and called listen(), and overwrite
TCP_LISTEN.

Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
Reported-by: Kyle Zeng <kylebot@openai.com>
Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing-v1-1-50298b9ccfbf@rbox.co/
Suggested-by: Michal Luczaj <mhal@rbox.co>
Reviewed-by: Michal Luczaj <mhal@rbox.co>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
Changes in v3:
- Explain why vsock_connect_close() undoes only the state that connect()
  set (Stefano)
- Pick up Michal's RoB
- Link to v2: https://lore.kernel.org/r/20261117-vsock-connect-close-v2-1-db5388323770@meta.com

Changes in v2:
- Only reset sk_state if it is still TCP_SYN_SENT, so a concurrent
  connect() caller that times out late doesn't overwrite TCP_LISTEN
  (Sashiko).
- Drop Michal's Reviewed-by since the code changed.
- Link to v1: https://lore.kernel.org/r/20261116-vsock-connect-close-v1-1-43fb125973dd@meta.com
---
 net/vmw_vsock/af_vsock.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..782bcb2eb956 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1704,6 +1704,21 @@ static void vsock_connect_timeout(struct work_struct *work)
 	sock_put(sk);
 }
 
+/* Undo only the state this connect() attempt set. While we slept, the
+ * transport may have connected and then reset the socket (it is still in
+ * vsock_connected_table, so it must not go back to SS_UNCONNECTED), or
+ * another thread may have turned it into a listener.
+ */
+static void vsock_connect_close(struct socket *sock)
+{
+	struct sock *sk = sock->sk;
+
+	if (sk->sk_state == TCP_SYN_SENT)
+		sk->sk_state = TCP_CLOSE;
+	if (sock->state == SS_CONNECTING)
+		sock->state = SS_UNCONNECTED;
+}
+
 static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 			 int addr_len, int flags)
 {
@@ -1862,8 +1877,7 @@ static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 			 * sk_state == TCP_SYN_SENT, which hereby we break.
 			 * In such case VIRTIO_VSOCK_OP_RST will follow.
 			 */
-			sk->sk_state = TCP_CLOSE;
-			sock->state = SS_UNCONNECTED;
+			vsock_connect_close(sock);
 
 			/* Try to cancel VIRTIO_VSOCK_OP_REQUEST skb sent out by
 			 * transport->connect().
@@ -1877,10 +1891,8 @@ static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 	}
 
 	err = sock_error(sk);
-	if (err) {
-		sk->sk_state = TCP_CLOSE;
-		sock->state = SS_UNCONNECTED;
-	}
+	if (err)
+		vsock_connect_close(sock);
 
 out_wait:
 	finish_wait(sk_sleep(sk), &wait);

---
base-commit: 76fca30e8d34eb151fcf4f363b51c21b7e8c4709
change-id: 20261116-vsock-connect-close-1beb7cb51e7a

Best regards,
-- 
Bobby Eshleman <bobbyeshleman@meta.com>

