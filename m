Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304896;
	b=XF4QupcIbICK4kN/Ufy5PGM/oSk+JCwVBkxqeJsxYwFZAIonm1HywAZc7Fc2ZBvcULtw
	 /lk0Sqwv39PH6e7Qf17YLFx2g2y6L4NoiQV4SDyYyo8PAuZln1p3ObUoWYVXwrCxUdB1f
	 DAhcBX6W5lwqMb6ezMoH7qcfLoSNvSc3xeYcJvI2aTWSNLzhcjIYq/wgzlG4FnJG4U+FE
	 v8KZzIpN3Hn877EKy8BzetWHY7QLnC549upXFMFBFeWAlqnMGevuqJ/R78C4bVixWkUAp
	 FoJPoP2x6gL/kteVnzITH9vjOg1mCrOdKrnTQujafK2IEEKFOXLZZ8u9+uKpqsHc3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=Hv0546KXImd/uuinP9opdXkMIDoDgchRfhwsr8dFtkM=;
	b=aZIxNQyUXTLF0ChYaLqKfxl9iQgsq1a6NzSlWQFZ6g2BbE/+tMcNlFbiu2Co4Y7VCSD+
	 L864RUi6suRBnHRE+dm28iwKpBVSCDvcKTxxuRQjWGQ2XeIyqfECUmb6fI0IZ23G2hC/R
	 U1RAvTz2oLhEvfHo9Gu7UGUlD78s9f9JTjQ4wHApoNeDgSXRlN7tr/ifCZDzr+eVHJseU
	 At5SL+oc9x/jrAp8EyLBOinkripG3KuG1WxKil9pUGc4t/diOcgpGoQkGOQt18cGCnjW+
	 SskKEFP5SV1EsuAoX8wjAPCHAlU3t8vgXz0dGk43P/x6orC7+Qfhv9keyLPKJpL4oLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NfipcpaN;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7AD606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NfipcpaN
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3I96X1904229;
	Mon, 14 Dec 2026 19:21:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Hv0546KXImd/uuinP9opdXkMIDoDgchRfhwsr
	8dFtkM=; b=NfipcpaN7SOLfVS8Z62+uDe8Y2Z71olWzUbd/urOqAIYzZ76jQ/nk
	Bw7BxHnzMlXu1G3D2WJM+Zke/lWI9007aGaRb16via72l61Ee2afAotkCXLKVWpp
	//C/q1jW/kbwpEjE1H7eB8cqMVxHSFOP/E5/bI6bp/QDJM/DQX5B3s5sW2pSKx9x
	446HhydUkm+suk/ayYqYNvBZw62DdyOd6zA6yz5q1FozqiJFGInnTAJnalf/B8nG
	JWXLJGhFekSwMe7COXSuyv7Q93Fi20VUeQBogiL4hX6U04+pKJ9tlnyLtKohhObc
	rfDpYLi7CPkaBmFu3L3+jhmYTct0e6Yeg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4u1nym4-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 19:21:10 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 03:21:10 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 14 Dec 2026 19:20:55 -0800
Subject: [PATCH net-next v9 1/7] vsock: constify the transport in
 vsock_for_each_connected_socket()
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
Message-ID: <20261214-vsock-guest-ns-v9-1-6b4dce2b822a@meta.com>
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
X-Proofpoint-ORIG-GUID: k0HGpvKAyA8cwPHgLUpsqhuO3ouICSz1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX6ukZSy+0FdsW
 2/GClnAYF3E0BMbbK7U+BMbSxatB8NXD/G9fBSjqtFFUVGJ644rrWYB23A1+J7rzso+46W5OLoj
 bmmQVM4Y/HtHriP61lxwFBHz250ADT0=
X-Proofpoint-GUID: k0HGpvKAyA8cwPHgLUpsqhuO3ouICSz1
X-Authority-Analysis: v=2.4 cv=Uqv2pOwB c=1 sm=1 tr=0 ts=6b20b226 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=YkCHES2veT9o9JeyN-cA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX7ukj0bUHLf/3
 yPlOMVKdGfyfUwqC1qtG+jOpLXT9gmXwQPyUQdE3lrMPu+ytdBy4VPlOYzKO8jvTKPoSS5QAPi1
 Bw+tbTPZxaIDFb60/pPLyUnkBPNyX8mtsVmjPxGuUY3Pxbum2M3DiUHg1THsg5YDCPbRxF2Pv6B
 BPzMkXkrA542xcoMuI/G8MqtNJEp7wMiNYhUuFoIapcp6ztINfWq49cFGkRYQOy8TBcrbFYf+qS
 RPXNSP4u/8Cfro9ovD9aShi9TVFN6S+bUwLcQHXkuFQagqZQLyCmxwkdka+JCJSChJQAlblV9qq
 nyUqBxGlgaMRoWArwH3/eQgXS3F+Gf7DztP27TyA6Kgh2K+X3PdUIdS4M6AU4nS94wKZeQyFpU3
 +FcZ6zxLFZwS2QM1pT5rvWeV7TVkHb0B/c9+QJBgMC4IvWH0Hu+6pLVIegH1oWub6qYVPRinEnL
 26lW59T+MeyetXHtdvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01

Allow const transports to be passed too. The function only compares the
pointer against vsk->transport, which is itself const, and never writes
through it.

No functional change.

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 include/net/af_vsock.h   | 2 +-
 net/vmw_vsock/af_vsock.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 3e28865578eb..0ddcf2325ba5 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -234,7 +234,7 @@ bool vsock_check_source(const struct vsock_sock *vsk,
 			const struct vsock_transport *transport,
 			const struct sockaddr_vm *src);
 void vsock_remove_sock(struct vsock_sock *vsk);
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk));
 int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk);
 bool vsock_find_cid(unsigned int cid);
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 782bcb2eb956..6c9195a146a4 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -480,7 +480,7 @@ void vsock_remove_sock(struct vsock_sock *vsk)
 }
 EXPORT_SYMBOL_GPL(vsock_remove_sock);
 
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk))
 {
 	int i;

-- 
2.53.1-Meta

