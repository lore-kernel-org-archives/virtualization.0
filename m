Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215026;
	b=IpwfS1wOmtr79TkQ4lmWPfNSjV4+Lin6oCO+dMa0csW0+9KB+ZaM0NqpKcBPE+ZwQeCa
	 FbAgB2zaQu+EjKNLIifkcfvDf8NScYZYQRh8XeaagPhc2Zt4j43dkafqxAsANvZcB2LjW
	 NtCSpP4FXzHnGkUo8LDphnonZmC2i4Gi2qf8JMW7L/Sc4Mn7+XP2TP+p+mKPC/QFfIdK+
	 FGv+8783y89t3NhkXzZF/Zzy+uZUJX7Z/PZ1OqZ7fhrAFq+uLZWGQLiiiNb0nc1Ndc0zq
	 JFfQ2pt65wPxvkdPFhyNtOVh/iDZS/8MsBbFsA0h6ig47QkMsRdqd/7wCIio2l7/s7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215026;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-O-RULE:X-CID-RULE:X-CID-O-INFO:
	 X-CID-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:X-User:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KNd29dUd/Di6+vuvJgNAZU5ZZqqSxd7Af+ltwMg5IE0=;
	b=AxsnMsarLS1RnWTNHJYY7QhSPkgX210JRy1YIfVWB6bgzVKUUGJ8Kk5JEMpzvK04k2Ws
	 Y8Hsr+6kS7Im12s4AqZmJdReY7jfuGgydA37g0sZBBQaDf8DF+/m7mpA6/+3ewPVtPKvf
	 2VGi6S/nPDIZE+ZX0ePbXEX5xb9iQhHB/MwjHTl5L49e72ULVIJfEO/mA0XEPYbeC2+FA
	 k9h/mpeItPeNUTnGdcGEQ3gNA1NSpZfj/3/O1J/wUIZ5kMS5JCYARyWH4QBYEHYpjTlhA
	 8DVeYdVZ693YvRWKVYbeCIMm0TnRpwIXFhvX2sBsVKK8HAvq3vyM3J4AG2ii4bHQEmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5059C606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 02:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5059C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5c3caed6f76511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CHARSET
	HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD
	HR_DATE_ZONE, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_CHARSET, HR_TO_CHARSET_NUM
	HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED
	SA_TRUSTED, SA_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-O-RULE: Release_Ham
X-CID-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c2ac707c-172d-4f0c-b7cb-241fd3cc9f24,IP:15,
	URL:0,TC:0,Content:0,EDM:0,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:16
X-CID-INFO: VERSION:1.3.19,REQID:c2ac707c-172d-4f0c-b7cb-241fd3cc9f24,IP:15,UR
	L:0,TC:0,Content:0,EDM:0,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:16
X-CID-META: VersionHash:7db8b62,CLOUDID:b3580f5f6a7ff7e40c65669480682d1d,BulkI
	D:261214102336FZJOZHCR,BulkQuantity:0,SF:10|38|66|78|102|123|127|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5c3caed6f76511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 917904234; Mon, 14 Dec 2026 10:23:33 +0800
From: zhaoguohan@kylinos.cn
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	virtualization@lists.linux.dev
Subject: [PATCH] tools/virtio/ringtest: kick pending buffers before guest sleeps
Date: Mon, 14 Dec 2026 10:23:08 +0800
Message-ID: <20261214022309.41837-1-zhaoguohan@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

With --sleep, run_guest() calls kick_available() only once per 'batch' buffers. 
If the inner loop ends earlier, the guest goes to wait_for_call() 
without telling the host about the queued buffers. 
If the host is already in wait_for_kick(), both threads wait forever.

Kick any pending buffers before sleeping.

Fixes: 481eaec37e91 ("tools/virtio: add ringtest utilities")
Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 tools/virtio/ringtest/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/virtio/ringtest/main.c b/tools/virtio/ringtest/main.c
index e471d8e7cfaa2..e8e488eded29f 100644
--- a/tools/virtio/ringtest/main.c
+++ b/tools/virtio/ringtest/main.c
@@ -148,6 +148,10 @@ static void __attribute__((__flatten__)) run_guest(void)
 		assert(completed <= bufs);
 		assert(started <= bufs);
 		if (do_sleep) {
+			if (tokick != batch) {
+				tokick = batch;
+				kick_available();
+			}
 			if (used_empty() && enable_call())
 				wait_for_call();
 		} else {
-- 
2.43.0

