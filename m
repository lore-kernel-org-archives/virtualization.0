Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302876;
	b=C5ER1xLyGTKItyQ6qz6uAPmix+yG2xMqwZW+3rCIN0/cDHuuqaVYhtEDfNpKtcsxxmer
	 zkEKoWvxWLhRWVqFQ1Dg7U5jt2H8vEvGr+x3vLmwmkUYCUJqx9jlL/0h6+x7gevu/9C+7
	 kPX8gdbz1y9lNk7dYMecztskDE0poaC+F3JIp9w50bLpAYxNBJSYVwDF/tJP0ir2S7itD
	 xzTURRjmY2ge1HYPCb/xF+XCQiILffz/rq3ktKbn4KkrrA10Pj3eDHiCXcl/nnJXirTTZ
	 xe33EQDFBKEcQagaCmD/YWcDwxfhW/zu25FZXXWW3KMC3pzE/PJhWHjFyRZXrfZ+0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=aGvDnSP+ZBAcwdCO+W+1xlx0k7WxKKrQ+5Zucxf0StU=;
	b=PpOhM4DFeE+2KBGbOX8Fs+V9T4GXUHrzQvxwFeUaIlU8pilwrXEKsAzCo7GgT8LuMPmu
	 ckbs4YSNZd4PY5L+/527Ov7xVXaTdnpy/kNjWUZw640viaaKorW5/232RpZBdGlmFz7i3
	 lDr0GMM+tWY/6O77QCj/3x+arX3cyoIVYyTwqyA7NimiFJUBNoIGUwZK0BTksGeHsiLcs
	 CQ5OhvsAIkwZAkej/9i/UqmZLcvtY20mJJyU0D+PP83ozkvDsSZoMpl0EUrz3G1BgdscK
	 ymd8uNxmPEzLKqpKoKHXkV+zDkr5GH4RgG3TWYlUEQFVXHXBf3o+m2aG1r3CS9uufiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iZ2d3riz;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776B9606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 02:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=iZ2d3riz
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF020iA2327504;
	Mon, 14 Dec 2026 18:47:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=aGvDnSP+Z
	BAcwdCO+W+1xlx0k7WxKKrQ+5Zucxf0StU=; b=iZ2d3rizoGtxZTdi30TXrCuWf
	wwM8qkuiyPk0pt0LyB9AHMI+jMFFzjvFRo6IurARSUVZXgkB+4aPJYCQDIzAMXug
	BE4OJtHuxlO4OMs5E2LxvliBmEPOdGHI5KJwfCSXBWPnrhN/kJ4l52oYxSC2zesa
	dGTu7lZtLmOvvZ1IaLZavirdJ0GtV4940Gpk9SkzpI9dQhe9s1hH9LscgPibPwjr
	FuhjAvwq22wvtuwaBL4wTex8hxfVqoAtlG0kRTcQcMaE2Ah0GxD7ulbM9YIQzVLZ
	QawtL74kmOLCdjoPnPW+fhP5HMfLH9E3nk3wgOi2PLiBquLKkJTOS/8yfeN7g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh6eknpsc-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 18:47:51 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::8e35) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 15 Dec
 2026 02:47:50 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 14 Dec 2026 18:47:46 -0800
Subject: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state in
 reset_orphans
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
Message-ID: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
X-B4-Tracking: v=1; b=H4sIAFGqIGsC/x3MQQrDIBAF0KvIX2dAYyrUq5QubDKts9HgDKEQc
 vdC3wHeCeUhrMjuxOBDVHpDdmFyWGtpHybZkB1mP6cQoqejdjUarGzUx15LU1IrxlTuryX59RZ
 jSJgc9sFv+f7vBxobntf1AyrJy7xwAAAA
X-Change-ID: 20261130-vhost-reset-orphans-state-a9b460c53316
To: Stefan Hajnoczi <stefanha@redhat.com>,
        Stefano Garzarella
	<sgarzare@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        "David S. Miller" <davem@davemloft.net>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfXynKZ8ezY2iO+
 JygKsd99rrwynyuShNFF21UwaiYjepgtcL3rPF3vteDINBE3iaO7YnZWAU37pb7/0dp5Gg8SJU0
 TG6nSNFqNVK/NXRVYtLrnuSTVyQWI78=
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b20aa57 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22 a=VabnemYjAAAA:8
 a=M905cZCzUW-1RQNOmxcA:9 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: oiTvTisLQP_TGrL8tj0ilgGnYoU0jZIx
X-Proofpoint-ORIG-GUID: oiTvTisLQP_TGrL8tj0ilgGnYoU0jZIx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfXzKR5WeUO+l2H
 jR+VPOOPNWs1cAcG+qDYGj71U4L0IkF805Q0l3rdw5KUI1XjC877GBYOD7Hj4qCb88QRrfaZbrM
 bC11Gf41it/4MWiweY54eiRvsuMjNqaLy394rOnbZPUjb5CN5BgeIgoH6YOgrXsXvs9nMsSHOuq
 MSGXFQaHsG1lQnYb2aQUWes7OwcXbrRGn6qgoOCNn3Lm6K5+sp9J/M/D8uBzzf7KcEMfUM7dgTX
 +UHOjV3s7zEEWN3527vGlKLUjfTQhx7jiXMFi4DBnCuQq5Bq+IXil0EkBuZ+ogTXBhLJQYXMa92
 nzCWB/nOG4hfwinEWeHdX0Sro185bMDtU/Be5Jeu/IzIg3nqR//5mnxcu3LkkVgxnOR/TKfNAtY
 Khfg4xmCSZ0btgVTdr5OUnL+q9rZ33a74t3kc49PvHHobkJi+MHz4EQO9FEZXAONuK0I++FFgo8
 1BJAo5LFNFCBECdH2QA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01

Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
vhost_vsock_reset_orphans(), which still sets sk_state to
SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.

Set sk_state to TCP_CLOSE. Like other cases of the peer going away
(e.g., RST), recv() now returns EOF instead of -ECONNRESET.

Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
---
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 drivers/vhost/vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..fd224f7681d9 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
 
 	sock_set_flag(sk, SOCK_DONE);
 	vsk->peer_shutdown = SHUTDOWN_MASK;
-	sk->sk_state = SS_UNCONNECTED;
+	sk->sk_state = TCP_CLOSE;
 	sk->sk_err = ECONNRESET;
 	sk_error_report(sk);
 }

---
base-commit: 533ec433efdc11196f438da90d683053a57257ff
change-id: 20261130-vhost-reset-orphans-state-a9b460c53316

Best regards,
-- 
Bobby Eshleman <bobbyeshleman@meta.com>

