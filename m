Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087245;
	b=TnujhAu287wx4/EiVILoilMCiv4tOsrFCqw2z/zjlfpwhhkrcOZRRI8TzH70ks4lyQbI
	 lNnjXRNpjcirWcumtpjb2g9v3eGvPKEdeG+2XqUoOLZDW5AWsBFnW2C+3G9SSZM4L5GZt
	 /ZQMpmA9ZIAe6xp7k4+I3V5gtxAa4Ttn062MNpHQYwFR8nF3nE0dmT+iMLZOeesG3y1bH
	 qPElwoiZjAJciEbOyVmyOyqDSS3ar9YWgBqrqxn/nZENj1dk/NVU4s5F9BgwBx3Ydr52U
	 0aHHSkWgJmd2MCpWmb27kFTXyQKvRsL3g0pnsorOkxWZNvRadl69l1cl6YQTDaEHM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=PNBJZZGxoDcQOVftexbM1AEwYiMiptSu7zi27WugsxA=;
	b=qOg3qqAhHPcCol8/UWH493cZQniCYyrA7CaX6oVsn9p78gdfV6D96VJrEuDe6HAbUDG1
	 hpNkVS4nFnApTP2BVDDP+m5S+HNCDsGIhu5oQ+xhTUsmwAkXkiIS+ZnvuLqo8uIbSmw46
	 OpWIzAQNaXwokAnsz1QKvmIv0VVQ5fV1pmSXcv2EBBGdWRTvGmsi5pbKlqYDbb4e5nnSt
	 IgGdytMMZspqgkzpIK9tx5Q/Yhgbw4sbPftBQIZKP+Rc+l3muQNdWb7mIolAHgN/Yk4Je
	 WJ0jWprFvyi7klrZi6Og0aS4hNU7Hm+Xt1ybuhr0b+7Hrjgnsp91RrXfzarSSsl5N2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CmtGVQsg;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEE2606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEE2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CmtGVQsg
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUNgEw7597922;
	Mon, 30 Nov 2026 17:07:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PNBJZZGxoDcQOVftexbM1AEwYiMiptSu7zi27
	WugsxA=; b=CmtGVQsgWVnlGWVl78Bx8Hpe+fXoZ4Z0EdTk+/qGTx0mvpXp4H1h1
	9A1QrMiXLnhlLGo4+SqZ6sJydVjiFyb67Rx5PoCljmx7FsoA0NNHuhRRjQW8skvk
	diaFmLyQKwn0Kf4Xce5QNrMdn4TiJ7GxUN/QBV4oqtNs93iO0U8Nus5DQs9Azqh4
	VzhqC1HFvm52zYCo4o25g5CvFXzYP7UuQu1eHgcc5owo9ljTvLnvSNbnonqxeCJ5
	BvQzTfsZ9P/ad9MJ+ef8AxhsO9KJqww1cC5JVvtyhUbIEoHiRoQVhDuDynTsufVV
	yZo+juMKvwekCwnYPBO0bTJReOW/GHf1g==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7u52nygm-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 30 Nov 2026 17:07:07 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 1 Dec
 2026 01:07:03 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 30 Nov 2026 17:06:49 -0800
Subject: [PATCH net-next v8 1/7] vsock: constify the transport in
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
Message-ID: <20261130-vsock-guest-ns-v8-1-5fff852d325b@meta.com>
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
X-Proofpoint-GUID: jMOQq6fwgsWnk6e69Sx7XEeY9oyzNsQ5
X-Proofpoint-ORIG-GUID: jMOQq6fwgsWnk6e69Sx7XEeY9oyzNsQ5
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b0e1dbb cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22 a=20KFwNOVAAAA:8
 a=VabnemYjAAAA:8 a=YkCHES2veT9o9JeyN-cA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX+Y6/DT2BCGYa
 kmES04hj/eT4dWpoaLZjA+tEc8nwJtmZW2P9oerLEtxCwjdCmeVgMeTxevT4svQdKpSwyIZWcQn
 tzL+j4GwrawiyF8zSGDYj2IGs01FplhkPWjCO7gkPtMCpmHIaOMk2KiqNCKeNuGDUy9q4/FQkYx
 6+yrjiycqPXp1uYBOuErmbToQkgNAHaZ1BpukeW7qIKWZZ/yDwLMrJaRg+AL/ZoDYAXUjzVuE7g
 fAZVEez/KyzW9byuJ74/kdLhrtDFIa0K8v7jAPlEfovsAKywni+UwRMdtKQyGNvza3IMIODqL8m
 Q+5MgIHL9ac9jLVFpC1uyA7HmiQYzCAm8rOg+Eej2SO9uV1p99JnNTMvgEW7lkPFf8dcVzkhPDd
 SDJgzffEtXcQ2i5juavesxTOxnD/OjJft5yCJctiWTfewL/7tkUmxM2ZbeC6Aecrpn3VVZoW6IT
 RrAHyTuLBO+jbBoXNvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNCBTYWx0ZWRfX7nsG7jzKj/o2
 PdTjeko2A+4fhPePXdH+8t8MFwjBt1Hjq5YJQW+VWp/5qd0LQ4HroKKXSHEzlHagX/x9b4jjteu
 qQxIGV6ni2kf9WpugZU9t7x+DAbWc98=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01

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
index 1d7d53542724..22dd45bdfc5f 100644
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

