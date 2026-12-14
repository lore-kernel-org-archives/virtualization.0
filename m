Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228808;
	b=XY5m3bVZ1XGi1WJd/LM0Phxm/4FWjsccw9yrtHmcv7OBbuUBZiKubnNMPVEYUDcMr4dd
	 WGkmGAqJZ4pK6dA24F+QdDQSvXxrrmDjXou14Kh7/GSPZBw0f2H8gClT4fQBCc9VDojtI
	 2krxkWR8CJUlcCvKCkUqnRRpreG/rk9MEGlJiz3dY4d+0/Sc5lYJPehEPXsB9AH6UyI9b
	 V+/hEsYtdadRITtYanUHx6Epf4DrdkLaBfrIGJOu5vJ1tCepEEfgwEj4PYvn1zlPSVnk0
	 imhf+jyOdB/om9kx0hXjS9NQp/6RcoY7q+PNqJJGW6iKJ9CQxZgti9U7ffTm6JuVKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228808;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=nMhdqEZN/3DFUNF4tOcWBd16X+gMbZtpTd/fcE3GHog=;
	b=DJBrn0q9jkKbV3Pc7X6kBEP8tnRoCABge9fbUy0nYghkVVdVmjaKulxxtmoTzVwM5StQ
	 UHYoG5irQ+K2nLf+bdLsAiCRa0ncGi/8/ug8lo5rsw+uzKHIkTp5GvUUCNFx3IeLmuTTM
	 NWbjU1fV2swe3TrzffRov+0Twg015rgkhiTz2Y8+yLACx8lHosM5gwGRlLQOE1z0di2XC
	 8NtqGRYdeesd479d2s+pfghGErF/K+XT15Vc8H+LZsxnfoq3T5W6jXH22YZj3swr5/uWv
	 sqD2Y/uYa150y0qRRni+I7F07PHdJngod6+TEhFyvPNJjAPzYmF1lUcnYofyACpsgqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C17606A338
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C17606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 752ed07af78511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a5427a1e-e633-49a3-9ff7-55d254047387,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:a5427a1e-e633-49a3-9ff7-55d254047387,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:450e4dc9fc40d2f78238253aad83cb52,BulkI
	D:2612141413220ZFUAYRX,BulkQuantity:0,SF:10|38|66|78|81|82|102|123|127|136
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 752ed07af78511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 460810704; Mon, 14 Dec 2026 14:13:19 +0800
From: zhaoguohan@kylinos.cn
To: sgarzare@redhat.com,
	bobbyeshleman@meta.com
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	Arseniy Krasnov <avkrasnov@salutedevices.com>,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net 2/3] vsock/test: handle readv errors and EOF
Date: Mon, 14 Dec 2026 14:12:29 +0800
Message-ID: <20261214061241.84361-3-zhaoguohan@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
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

From: Khan Zhao <zhaoguohan@kylinos.cn>

The receive loop adds cqe->res to the size_t recv_len without checking
it. A negative result corrupts recv_len. A result of 0 means the peer
closed early, and the loop then spins forever because recv_len never
reaches data_len.

Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 tools/testing/vsock/vsock_uring_test.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
index 45e55c2916869..f2005bcc9a40a 100644
--- a/tools/testing/vsock/vsock_uring_test.c
+++ b/tools/testing/vsock/vsock_uring_test.c
@@ -150,6 +150,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
 		struct io_uring_sqe *sqe;
 		struct io_uring_cqe *cqe;
 		struct iovec iovec;
+		int res;
 
 		sqe = io_uring_get_sqe(&ring);
 		iovec.iov_base = data + recv_len;
@@ -163,8 +164,15 @@ static void vsock_io_uring_server(const struct test_opts *opts,
 		if (io_uring_wait_cqe(&ring, &cqe))
 			error(1, errno, "io_uring_wait_cqe");
 
-		recv_len += cqe->res;
+		res = cqe->res;
 		io_uring_cqe_seen(&ring, cqe);
+
+		if (res < 0)
+			error(1, -res, "io_uring readv");
+		if (res == 0)
+			break;
+
+		recv_len += res;
 	}
 
 	if (recv_len != data_len) {
-- 
2.43.0

