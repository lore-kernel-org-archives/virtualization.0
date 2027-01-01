Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784967;
	b=wo8/I/mEYGXrz4QBAEfXvevNItdpeS9RbkthshUo11qjMpOlg2qP1X7PZ6zNPtqIoBOf
	 Qc/+vuZzxjP96UVefrVC8rXRVVobFnaUhCJo4sZoa3KNdfu+pHlxfCQaiLj/JOpqmWT4I
	 L0pG+mQNQCXJYxHKrEmIA5y8Fl8X4KzAnnqr0klKLLAx9opNozlLgfdHdMJRlZw1xA+Ow
	 CV/WE1yi673Y1n3qnTrp4UkrTyDMOecI2qaZsI1+ICrKsFRdElz95YvvuK6RUjRNLaweH
	 Hqsro5/pydRoTPsSHbszzI7Pb6aLQ4lCm6wr/39sUI19oOSYPnu94POH9UedgiOWIJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784967;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uEJe47jMsWqzeG0eLASFi+Hl6MVdOrHyFL9wXxB5w2w=;
	b=r+JGo8lxb0PJVLmvvsLUncM7dfEME5MJcI/f/bfj5BtoQkhrwIVfCDfo+bXBNJ+s1Ss1
	 4xh18FgdzBl/FyPLbGEii68LC/gD24WCST1SHJvcBD1b41N+V32gj9BIrprAdI5M2fd7O
	 hZv1S97TIlRAzLU7uahtQlxtd9E4C8rs0TYEbf9noxHTVUchkq+4b+ZWS2ZrIf1S9Vk5f
	 Csv41OSfMWG4ehxRSKSelrkW5n1WSMaFFvvXPtt94rJ0+iazo9K/no+dHLIbJGr8ufGsO
	 /qYM/EvgFmEoxll+QC7KFRrMawzmLRo9DsGeQee5Ce3i1Kt+0m6SIToKnoCOsxIn+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE327606A683
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 06:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE327606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ac186d8c05ac11f29a56ed5b684f684d-20270101
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c315f6c5-04e4-458d-9ce2-66f7300acfda,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:cfa17d4b57227e242790c52e96a84408,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|160|865|898,TC:nil,Content:0|15|5
	0|99,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:
	0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ac186d8c05ac11f29a56ed5b684f684d-20270101
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1110867688; Fri, 01 Jan 2027 14:29:18 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] virtio_net: reject unsupported adaptive RX coalescing
Date: Fri,  1 Jan 2027 14:29:19 +0800
Message-ID: <20270101062919.1583744-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB10251895CADEF83FE7B4BD9F5E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <20261231022335.1439685-1-xiongweimin@kylinos.cn> <OS3PR01MB10251895CADEF83FE7B4BD9F5E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Jiaming,

Thanks for the pointers. I'll include the netdev maintainers on v2.

I spotted the missing adaptive RX check while reviewing the fallback
path and reproduced it in a QEMU guest using vdpasim_net.
Running ethtool -C eth0 adaptive-rx on returned success, but
ethtool -c eth0 still showed adaptive RX as off. I'll add that
context and the reproduction steps to the commit message.

Thanks,
Weimin
