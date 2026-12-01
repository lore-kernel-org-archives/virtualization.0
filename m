Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087249;
	b=JYWp+LgDtrJYrojYETa/yHMozwq5HJz6T14W0KkZjjCF6BAW1Wq9AsYFiosKWJLes85g
	 Y1jH3WtS8ZbQCg1ZqtQT3+/gUWtzbRsLWinU0+zGY58nuexhgikvPanrgp8AD9ZEUn+Ew
	 cw1f9TwImXEfzYTzTuVlhl58VfwQr7HJozqC08hwE+dsgBKtk6b2liZ4Uq6hs+uVf5Z+a
	 hY5ZbcDsd0SKrxIoUu4iuH+9nWdh4k87kxaJDAK6D368sRCDnM9LQEt5mKxX/JifnbKDz
	 JiT9Yz08EknqafW/A9zQEnxdTtaKWccovHqy0eWerBmSbMMs+AqJ5VNaYfK9URKq0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=iklwpvmM/CHU5HRroUOHtYeHq28RW8aXweHzjAXMGcU=;
	b=Pe8HOOyTDRXbcKjGUZoR+hbjn1qp1Z7/WViPSDc5Z6kKID28Nduqqrzfx55yG/HD+PN5
	 v5iaMOw2lkGtfoBHP29+ryAXNPmRPooLdz9K/0OQH8DeXsgwjB3YdYQHSzl8h37Sx4ipe
	 Xsk/UQqVa8qCkAyHjoHz/922hXg1kN/TYEQflwRSpnQ7vPerOupTNk9FoUlprSoyUXYas
	 PSNNva3nUQo7fU1le3eh9Pn3jqiOnZMZ2PXQiluUv+IyPtOhjvHYu7Qq/enE/0KRDGUoH
	 XBm/Dk/xzl0lH1ABVPJkuo9Rr3fwGqr2lO7Wonna7iS7LE86Qbl4iLqNJ1wYGLI3i2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="NXAHAN4/";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3410606A327
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3410606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NXAHAN4/
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKVXGD1345008;
	Mon, 30 Nov 2026 17:07:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=iklwpvmM/CHU5HRroUOHtYeHq28RW8aXweHzj
	AXMGcU=; b=NXAHAN4/NEd+RUXJLzqS5QY3OzdoZEKfW761hfZlelXqD0g2PVKww
	Qsx6EhOYjFtBij1uvR0NIE03/oRFmjiZBi+Csqf9uQFMpa6tlfZbF1H1ZrV88Pen
	zIl9aIMkejRhOIM0RF6cBGoyAL4c2HDfz4tE0RRDqnacP2Ut4HKH4a9AYsh54D5Q
	3U4QrYg0h9bxOOBqm087WtgdomC8FHn7yllMgoJalbhm+tn4IffEKgNBYz4Ot59e
	9GC6+r5NkbkNAwfqAXQ8Ef3XVN/NYplG2Yb+6/g+piM5+DD0uZ5AazxhCmZ6yyLp
	3I4vcKzbalLoeeD3FPwBq8n/k0WP2RnAg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wjhpgs1-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 30 Nov 2026 17:07:10 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 1 Dec
 2026 01:07:09 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 30 Nov 2026 17:06:50 -0800
Subject: [PATCH net-next v8 2/7] vsock: rename the vsock pernet operations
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
Message-ID: <20261130-vsock-guest-ns-v8-2-5fff852d325b@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX/bzt9yLDE3yG
 6TKuDAsiyh5zKbv+PTZISkzp1Jr6aa2sZBkxM2qgcVHPZQQiigBNUTACB2Z+dcxPB8/uQRmXxqN
 9vFtxLvbL0XuSsjPYB/wfYQVsikondA=
X-Proofpoint-GUID: jUpn_ZYLjtZBGS0He4nq8jntiMw4gvOD
X-Proofpoint-ORIG-GUID: jUpn_ZYLjtZBGS0He4nq8jntiMw4gvOD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX8TkTQhamJhM2
 4y/hW2QQv6gHug7h7BpTN3eyCuE84wrBT49eHr18TbXGDSin5Yf2s2ilcsaACoJtmqZXPANd2Fv
 15U5B7Te3a433GsMxtdQyb9xM1JdgmmQDDGjfeZ2gMd+3E4mKn+3T3fJLFgKJwWk/u5mue4Lgjy
 fxBcjfCABwQQRfm5qMjyjjGzGUGAP5WqktZPFUMW51VpzUO245Qfzjl02DwV+c68xFl6tLwIDKR
 fPimbNSRMLdy/XyRX5vdDdRkHdtdGTVYJyg//6qsO8xJkGYNKXGOPUo+6aFgvVUGcE5u+o1CdL4
 +xh1dVIVuJtZ/CNcPTGmoo5mddjitcb9UYScb39TGsGkdOVZNpnPwSiaeHVDbicm7fIti+99fpM
 DFy3fToUYOg0fxYWIF9jby4NtuQm4QYs3VcqEpvnDFJMT3siNnejVR50+EpSjCBa73VayU1WBfH
 4v+Y/QZYVNjjuWX7B3w==
X-Authority-Analysis: v=2.4 cv=Kv7YSmWN c=1 sm=1 tr=0 ts=6b0e1dbe cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=-BBy4ptD6Xa2-Mryg3AA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01

vsock_sysctl_ops and its two callbacks are named for the sysctl tables
they register, but the init callback already does more than that: it
also initialises the per-namespace vsock state through vsock_net_init().

Rename them to vsock_pernet_ops, vsock_pernet_init and
vsock_pernet_exit, so that later per-namespace work can be placed here
too.

No functional change.

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 net/vmw_vsock/af_vsock.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 22dd45bdfc5f..3349baff181d 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -3107,7 +3107,7 @@ static void vsock_net_init(struct net *net)
 	net->vsock.g2h_fallback = 1;
 }
 
-static __net_init int vsock_sysctl_init_net(struct net *net)
+static __net_init int vsock_pernet_init(struct net *net)
 {
 	vsock_net_init(net);
 
@@ -3117,14 +3117,14 @@ static __net_init int vsock_sysctl_init_net(struct net *net)
 	return 0;
 }
 
-static __net_exit void vsock_sysctl_exit_net(struct net *net)
+static __net_exit void vsock_pernet_exit(struct net *net)
 {
 	vsock_sysctl_unregister(net);
 }
 
-static struct pernet_operations vsock_sysctl_ops = {
-	.init = vsock_sysctl_init_net,
-	.exit = vsock_sysctl_exit_net,
+static struct pernet_operations vsock_pernet_ops = {
+	.init = vsock_pernet_init,
+	.exit = vsock_pernet_exit,
 };
 
 static int __init vsock_init(void)
@@ -3154,7 +3154,7 @@ static int __init vsock_init(void)
 		goto err_unregister_proto;
 	}
 
-	if (register_pernet_subsys(&vsock_sysctl_ops)) {
+	if (register_pernet_subsys(&vsock_pernet_ops)) {
 		err = -ENOMEM;
 		goto err_unregister_sock;
 	}
@@ -3178,7 +3178,7 @@ static void __exit vsock_exit(void)
 	misc_deregister(&vsock_device);
 	sock_unregister(AF_VSOCK);
 	proto_unregister(&vsock_proto);
-	unregister_pernet_subsys(&vsock_sysctl_ops);
+	unregister_pernet_subsys(&vsock_pernet_ops);
 }
 
 const struct vsock_transport *vsock_core_get_transport(struct vsock_sock *vsk)

-- 
2.53.1-Meta

