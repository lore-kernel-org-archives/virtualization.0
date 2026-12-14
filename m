Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228797;
	b=YgQgYHzmhc/ohYhKjGaci7ZUZAgpN1YITVQFUk8d2ls7ML7AwhMZELNlSr2itJ1MXN0M
	 N0K2GABSQkDiMhwe4YZF7BIRjaMKanDmnnO5gmdJ/KofrisOknrPus15vwarRRnypva7E
	 pkpj+QKo2l4HPHirejv+1RkFxYLD7Nk9flD+4i3YWo33xDTC36tpfCt3utQ4lMX56iIID
	 4+QPiWldz032b/Yyvkq7TlSag8QRjWKeZMKW8Iy3K315s9v9aJz4pbj9JMxohFffYJj6A
	 jxcfYkmnNsHdgIdbgNprPKEG+FMXAoHJVA3Q99PUivQujZjTL6CnB5NVk5LuVLOetnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228797;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lrb6oyfHNrqADt5qUfNY/s06AU2rVPJTbWBos5Nc2/M=;
	b=UUNXXNhVzuFzGR6MVFJv95+NR1f/npqECWTj+TlgajO4yEzYGPZjaMYMZVyUs7Zk8v/a
	 7qb2pvOv6sqqHOYRUZJZYe19zDfj9zSgjiEipi3JfGrIJZOs9u03Q4SDp/LPhKIW9zFPh
	 By4CfICx0+gdVtpLflwT2fBcNiHur3XYVLZoPYsI1q6yWAYYJ63GJvzyKYoDsmRhTZbzj
	 7upIS9nT7cWO8PV563W77V18mE//QgqR9IVQZqxr7kYL9ZTdwn8xEqgGZ6b4jBZxJy2eT
	 swL1vbSiAf9vEzrD0GGP9TwCKYAMSK2ij4lBAf6Tz4ofxQRcGdjk812oBOZ6KvJvIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF48E606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF48E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6ea54680f78511f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ca8a94c0-2911-4b7a-afc9-0acd5c354c8c,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ca8a94c0-2911-4b7a-afc9-0acd5c354c8c,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ab7020c04b95ddd76b7d6f8a4792a5a3,BulkI
	D:26121414131295BFHFFO,BulkQuantity:0,SF:10|38|66|78|102|123|127|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6ea54680f78511f19a56ed5b684f684d-20261214
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1391828189; Mon, 14 Dec 2026 14:13:08 +0800
From: zhaoguohan@kylinos.cn
To: sgarzare@redhat.com,
	bobbyeshleman@meta.com
Cc: Khan Zhao <zhaoguohan@kylinos.cn>,
	Arseniy Krasnov <avkrasnov@salutedevices.com>,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net 0/3] vsock/test: fix three bugs in vsock_io_uring_server()
Date: Mon, 14 Dec 2026 14:12:27 +0800
Message-ID: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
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

vsock_io_uring_server() in tools/testing/vsock/vsock_uring_test.c has
three bugs, all present since the io_uring tests were added:

1. After a short read, the iovec length is not reduced by what was
   already received, so the next readv can write past the end of the
   buffer.
2. A negative or zero readv result is added to recv_len unchecked. A
   negative result corrupts recv_len, and a zero result (peer closed
   early) makes the loop spin forever.
3. The accepted socket is never closed, so each call leaks one fd.

The patches are independent fixes, but 1 and 2 change the same loop, so
please apply them in order.

Khan Zhao (3):
  vsock/test: fix buffer overflow
  vsock/test: handle readv errors and EOF
  vsock/test: close accepted socket in vsock_io_uring_server()

 tools/testing/vsock/vsock_uring_test.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

-- 
2.43.0

