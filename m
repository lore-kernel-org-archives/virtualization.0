Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228806;
	b=h84l7StrkTXA7D2BzsHXQXro6GzCgkcpY9q+SUrSGH86KMpi1fGTg3chLd/hDKSVI6xM
	 RioQw8O/jodxNP/zZM6/aooNFsVFap8C6wruyLw5cEfBiyn8HXw04Xh36uUMB+WoZoujn
	 vjXHNjZAgNs57DTh6qwCux+WoWXSjahqiLwsc6DymsiKs/4P49G5IZEjhCYszVDoRZPcA
	 MXuWV2PsAV71d4vC6HosQvqczPpE39A4R6GSKWcVN6zR+zXtfGQvBCbqHk+ADGQTHzp7x
	 aLiEJR69KrlF2ldFhOvAMuXU1lV5qAL0rBZqWjZSyzeO7klzzMaHF9smEtsxL31OB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228806;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=68xGRuihNRqycZENlNWvqpAgFVBLNtAZrHGHzGpUxkU=;
	b=3JRJOpAt33uehy03foTp+qCGw0AMC6DmR4fSGdXmnUdBCmHGovi0NU8iTSdsJuXQK9PV
	 Z/S+9MkylT/+VE6W1uyMtVoz00TB2dqvOpbHmoVXB/XqSlaFOJWXILFKvEx+3/40ZTQYx
	 TBFeY30f7X5SwjSjhiE/aEykQ4luo1753YdRQ79pMecQjDK1vL54kZ8G+77cEZcYyEnui
	 2VnmfemX8MkrKfxVyQXA73B+X2jy6IOI88nBkMv/vbMHmLKObF/oFZ3tqPc9g+xEEyCA/
	 Jz3ZrpTfx0GDVDd80+Z3nZpKD4elnMkKvtyUMSr028GswUqZVG0bCGil5n5a7Q6m8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918DC606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 73cd1d4af78511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c6ac0059-2ba2-4020-8427-b7a754aa2658,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:c6ac0059-2ba2-4020-8427-b7a754aa2658,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:7d13877fefc89c6cf6aeab2b4ecf80ca,BulkI
	D:2612141413217DWMRQAZ,BulkQuantity:0,SF:10|38|66|78|81|82|102|123|127|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 73cd1d4af78511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1853431723; Mon, 14 Dec 2026 14:13:17 +0800
From: zhaoguohan@kylinos.cn
To: sgarzare@redhat.com,
	bobbyeshleman@meta.com
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	Arseniy Krasnov <avkrasnov@salutedevices.com>,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net 1/3] vsock/test: fix buffer overflow
Date: Mon, 14 Dec 2026 14:12:28 +0800
Message-ID: <20261214061241.84361-2-zhaoguohan@kylinos.cn>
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

The receive loop reads into data + recv_len, but sets iov_len to
data_len. After a short read, the next readv can write recv_len bytes
past the end of the data buffer.

Set iov_len to data_len - recv_len.

Fixes: 8d211285c6d4 ("test/vsock: io_uring rx/tx tests")
Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 tools/testing/vsock/vsock_uring_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/vsock/vsock_uring_test.c b/tools/testing/vsock/vsock_uring_test.c
index c6cc51db7adcf..45e55c2916869 100644
--- a/tools/testing/vsock/vsock_uring_test.c
+++ b/tools/testing/vsock/vsock_uring_test.c
@@ -153,7 +153,7 @@ static void vsock_io_uring_server(const struct test_opts *opts,
 
 		sqe = io_uring_get_sqe(&ring);
 		iovec.iov_base = data + recv_len;
-		iovec.iov_len = data_len;
+		iovec.iov_len = data_len - recv_len;
 
 		io_uring_prep_readv(sqe, fd, &iovec, 1, 0);
 
-- 
2.43.0

