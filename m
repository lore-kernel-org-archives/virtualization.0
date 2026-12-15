Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304896;
	b=XH7C8wIaeMRXZtgYRjVbI4si2qi49VFaiMVC2hq2608ZMIGEBqcHU0bI/SlQJkFfcong
	 pRVP0y6NdsCmZL5fxbMbZlCznDkzoaz15h8iFLZGAdfdYKykKuFTk0blvLm55fJeOsu7v
	 nPp0SQG3Qe5loL4FJk718iMbuLNdxHTqvvVJVQDroLCFsJtdJ73QV1V+SfnTbhVvQ33IO
	 V3tqD9KrK3AhTfsqFaGfJ+zST/E+Gzl/zm9B9Vtuqo7502TIv4iaVC70RW2j778xGSvoH
	 brVDJDespGlqm0ODfkgnQO1vaekyQXkUa8CNNrsc5avcBh9m/7BIeGXMYi6ov/P7NSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=1o4Ds2VXxpmfiW3XQRxr5XmCuFvz78qqO0B4SHh/Yc0=;
	b=gyGzm2FPIaD5FdRQtUMnY9Mvhh0aRahnXtLqcT9EOTRIsrebUxwImEb83bTp+WI876pF
	 bV/Ad0omLDznp2n2MZbBVHvqUbsJrCsxkBV/pJSelhOGp/+Hhbsz4yW//VFrHoZVuacRE
	 GHdDDzKRjhkaL039E2USxrBe3ICsO7ogqy400H9aT7B9Rrx2UfjxCBU6jED8la+IZ0Ckf
	 RfJ3M9aOBlhEXiDQrarx+7pvzeD0Zf+1CILQRpyqP2Rk6ZSitkKx9kfTR/4quUWnq6xXM
	 x+8fDkzDAkCDxFSFuOyXKCW8Ke/FI6Pqgq73sbbV3dv4dHHrGbp3hfy/SSeZClZuqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="I/7YhnRq";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6022F606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6022F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=I/7YhnRq
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3IPf8483196;
	Mon, 14 Dec 2026 19:21:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=1o4Ds2VXxpmfiW3XQRxr5XmCuFvz78qqO0B4S
	Hh/Yc0=; b=I/7YhnRq5LU9+XuNW/pm15si0+KN5RXAPascdrUlvG7c/ZWFB1Qkk
	HW7wPriREZwMC8fHgAaLf+bvlgNadg4R9mlwt1oCqm9vqE77AAGyyD3DxKY7tJKG
	Gp/t1wsZWrdi5e6ersdLxG+55ckD8lcA3luehq4tcKkT4IkzdWVCs+DyeYVCzgir
	H/ILG+RR5VF3BJOPGuxSrb/oWW4zuBzntfqozIc0GkzkVSs7RiQO1b1g0TzRAvWo
	JcyPC9anpgP2bQBGJmXYa4gPtsqGhfj/J2qhvld/TK8nA8fboaqujAbHxK3CwthO
	OQPSp/ndOBzoV6MJ6qqnc/H6zfHbfeRkA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrqntskg-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 19:21:17 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 03:21:16 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 14 Dec 2026 19:20:56 -0800
Subject: [PATCH net-next v9 2/7] vsock: rename the vsock pernet operations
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
Message-ID: <20261214-vsock-guest-ns-v9-2-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX7O2NDyKmW6ye
 Qn5uiZ+z9+J6ko7yq3+PYVfrP2hCXEfp3bB0PDDP4iQpYZQuOYr6j0rFNr1n41lu7RugnqQP2re
 tgq2dTTTTMpkVxWMnAjM5ZvPd+Lv0Ts=
X-Authority-Analysis: v=2.4 cv=NedzRGD4 c=1 sm=1 tr=0 ts=6b20b22d cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=-BBy4ptD6Xa2-Mryg3AA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX2BWIlEyjCb7E
 KNTwHDGANPctVGbIzkYYWFXwkp/LQoBFEut0EEFvwQJb0grSnKGU4J1OTHgVLDenAYnj9CKSDPc
 EihMAczI4a13ZcmlRah1kgPZDRSle8r+X8qy3u2D3PeeoPiuap/rLXFWOhPvbJUzFdU1dpOEZZN
 RdchsQqG66/6bH3ErZ33bUmpOJBXh7nCnn5d4KzQUaGdA/0Ss7cnXM0E30oUw7CRwWH6HJmW1yP
 uPNq3IrgVOK7WqUQNXfjb/y/JO/aef1RI8zmML6cxBqwAILPseb7eJZKuDVQYfY/ZsUW8g5LA76
 ylDoCgLXkOvGpki6bODYzNauAkBuxBXM7i+nJYAuegA7P1SE0UMLRip/ZPGNEOAmpbk8xOQ5X/x
 EMkjTo2rKnF+75WpkIdiHs2N5Z055xH9kiYkE0MM6LVvisPQqADsXQBKigZPokkwqhwkGOz4cUy
 Pk1HOhoDQaDHcsbyoKQ==
X-Proofpoint-GUID: 1eBqOOxfm1FuBz0Q4nSkr4E_WSTen0mj
X-Proofpoint-ORIG-GUID: 1eBqOOxfm1FuBz0Q4nSkr4E_WSTen0mj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01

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
index 6c9195a146a4..9c84085e83b4 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -3119,7 +3119,7 @@ static void vsock_net_init(struct net *net)
 	net->vsock.g2h_fallback = 1;
 }
 
-static __net_init int vsock_sysctl_init_net(struct net *net)
+static __net_init int vsock_pernet_init(struct net *net)
 {
 	vsock_net_init(net);
 
@@ -3129,14 +3129,14 @@ static __net_init int vsock_sysctl_init_net(struct net *net)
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
@@ -3166,7 +3166,7 @@ static int __init vsock_init(void)
 		goto err_unregister_proto;
 	}
 
-	if (register_pernet_subsys(&vsock_sysctl_ops)) {
+	if (register_pernet_subsys(&vsock_pernet_ops)) {
 		err = -ENOMEM;
 		goto err_unregister_sock;
 	}
@@ -3190,7 +3190,7 @@ static void __exit vsock_exit(void)
 	misc_deregister(&vsock_device);
 	sock_unregister(AF_VSOCK);
 	proto_unregister(&vsock_proto);
-	unregister_pernet_subsys(&vsock_sysctl_ops);
+	unregister_pernet_subsys(&vsock_pernet_ops);
 }
 
 const struct vsock_transport *vsock_core_get_transport(struct vsock_sock *vsk)

-- 
2.53.1-Meta

