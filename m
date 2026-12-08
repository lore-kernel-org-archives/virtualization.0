Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692774;
	b=WhLmSkORYI8C9q9LDSDYkgyYxsGo6zKkcrF4YGS5mrzJFWdoYU9cCvNXJbtQW6u9ymgy
	 IyrvttIi0dZigW/V00ZsnMZK5wJQnBwNSdDGUzwFQNs9miZVqKgG1BqeYb/E+whP8iPIj
	 T1joSPLTNE6+92fp8ZuW1NQnli78O5BS0U9PUJ7no1FpFA5q2VOVd6Py5/YtN2gZKLkS/
	 Fswy4fXcO/DMYeuSTI0EZcEoWzKDAfNmtw5PJa0l35D+vhGldSCV4o6JBdm8UJm118PAO
	 i4R1IHyUVUCuwvfcC2J/FA+4bJSD2UTRW9PsNRloY9c3hagteGM2f21cQXFZ/Su+Zxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=C9u3HLq6KOKYvVF5g9CaZyqTZ6e5pMzDuVxsQpc2tls=;
	b=hUH/KPa1J3IoBbGmKGn1wIYEWbldoqrM+J7ysfRchNajUnzRSgO6QR54mKW1NPn/co2d
	 wXujHmrhyAJPEBrJR03IEgn7nmLCMZmbHw3YdiaXoVdItaeNSLylmy1oDf1+ZNZKJFmaq
	 +TQZXqxYznEJBCiZaxf2Xx4vDYyh0HMg5amfWPa4ngj9KQ6Evm0DrjI6exWQPNvVtz2r1
	 Rhiz4o6djoai5h4jmrWL8JDfFLikUuKtpeDDnwJPwmSCjMdV5R+/6nkOJlC9607YKTzV/
	 gC/Yi+lbZCRVyTGLMv/1aoGl3TPPqVkIVEexAKs0jqOyLPc0OgSbUKT+SAUxg0kryQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Dpe9G3ux;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720F3606A32F
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 01:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Dpe9G3ux
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWKs01637492;
	Mon, 7 Dec 2026 17:19:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=C9u3HLq6KOKYvVF5g9CaZyqTZ6e5pMzDuVxsQ
	pc2tls=; b=Dpe9G3uxkW/Pz3+KXaDYQHI4iFGAX9KEpeXP8hE1uVF7yhuXCuMEv
	nzN/laDyB3bT8MgVw+9NytU27EErDLuW0yfk/VdUh4+jlYzApbaPR9DFfWfKsGdd
	zsbXEslFgJHKtWtkVQDNeSJ+8mADWyQJHkSXCqpxdVZqqCLX9Mg/so+xGY2yWZ7f
	sV42WWa5IONL35VDIeGu6spI5AFAR4PWLZFydH6+lioCLw0cJH5y1H7s6xKUILYM
	sqvyhFCkQuipowD4SbE5PIcbKX6upiGxSw9dyGsqFAgSceGk+m6dB7RVB/BTmIQc
	Ct2Grli2lkR5vhnKGydAPg62XKFctadQg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch61whay-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 17:19:29 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 8 Dec
 2026 01:19:28 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 7 Dec 2026 17:19:13 -0800
Subject: [PATCH net-next 1/3] selftests/vsock: add vng_version() helper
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
Message-ID: <20261207-vsock-vmtest-vng-v1-1-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>, Shuah Khan <shuah@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        "Paolo
 Abeni" <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        "Bobby
 Eshleman" <bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX4nJWfZ1lJttR
 PRsZCadcVgtJ/KziRcFpKOHuXwb9mEExswQzLw/r+2Nn1kLFC4WOc/35pCnRcLA/49bcN0Ekb3m
 ggL2C6qO0Moe2bZJ7moUPQdnCq4CEyY+DwCLuOdOxeh6k0Hd0pHQFWriJW6wDQCG/IwnVHLxUD5
 02DunWDLEUD0cj1HvZ3//GLdozOyv0tdyZuzQQy/xxgAtM1QNclYaZjA82TIpnMEp5QHPlJzO4b
 XJhcutuz8gNslXaeF28uxo94ka1y4y5vyfrS66skOQ0zaeFUzCL1pUGOGXWDH9o3cr28QOoE5BE
 b3CaGpNDyrm3vlYA5nmzCWto0Psia9Q/zk2qtdJly21k1kkwpYD8pl857HaqpRrnWZRzOb/tD3V
 j+5iuTq4Go6Q1RzQX6hzL4Blw871ME6D3V2xbqHok50wHpyp2OD+GWJhqWEWL74jK04JSvmW6q/
 s5/9fVc+Uce9TNHkIgw==
X-Proofpoint-ORIG-GUID: U1qeXPbE5ZsZj5eu9aSX20Q3UqJvIC1f
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b175b21 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22 a=NEAV23lmAAAA:8
 a=VabnemYjAAAA:8 a=Y32PhdF_S_0MhZi1DSIA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX53N7S4w93Ks+
 bixHJEDmICaUmD8qUvNTUk4D0wDta0VfaxVVwh/reH1nKBYrjnkXta9fVAUAcDm+JJlq6omC2Wf
 cthckmva6fk0+gXzi0U9EIzm87F5JtU=
X-Proofpoint-GUID: U1qeXPbE5ZsZj5eu9aSX20Q3UqJvIC1f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

vmtest.sh parses "vng --version" in two places, and the next patch adds
a third.  Factor it out into vng_version().

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 tools/testing/selftests/vsock/vmtest.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index 310dfc2a39ad..46232c883f43 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -346,10 +346,14 @@ version_lt() {
 	return 1
 }
 
+vng_version() {
+	vng --version | awk '{print $2}'
+}
+
 check_vng() {
 	local version
 
-	version="$(vng --version | awk '{print $2}')"
+	version="$(vng_version)"
 
 	# Supported: 1.33, or any version >= 1.36. 1.34 and 1.35 are untested.
 	if [[ "${version}" == "1.33" ]] || ! version_lt "${version}" "1.36"; then
@@ -448,7 +452,7 @@ vng_dry_run() {
 	#
 	# Fixed in 1.41 (https://github.com/arighi/virtme-ng/pull/453).
 
-	if version_lt "$(vng --version | awk '{print $2}')" "1.41"; then
+	if version_lt "$(vng_version)" "1.41"; then
 		setsid -w vng --run "$@" --dry-run &>/dev/null
 	else
 		vng --run "$@" --dry-run &>/dev/null

-- 
2.53.1-Meta

