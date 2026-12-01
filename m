Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118087;
	b=P7v6EKggYGruDTvOucFeOMO+EhxfdbIlfi27BAdmbfnDNOw2vM1pzKDG9lysvfqK6XH7
	 qSIbf55JiEgapJebLanhvpNnYY+A+hpiBsjLfYue6T0Qedg3ZXHORJeuSuajdmf86Uueo
	 qdJylZ5kGqJTL5AecKBb73sHE8bZW88DzTXozKFnyyNuteFXSi6IuBCvfgNg1px6WiSjZ
	 3/gYGmkTx2nQ10TP877Lk+i9V9G0f3P4X8peuZekhx1QDAY1sQyFWyAr1DBQfg5QlgUU4
	 VbgX92qHe58zfshp7PeUMQBAcPuHnCFB7kWY0MzpxamuKBOal9wdRTyn6fI8szp0PRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118087;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DolwJWVI8wlx0Xq+mTE8OVEySguuB5plRVunM6HSgXE=;
	b=QUzJEdQr75rEZHch5i8Z5bbXU4pv/qK8Ok8mPbkxUbgIMyxI08PRpA9n18MZHwriCRY+
	 wCLQs25fGvtH/HL/nCc4kedxBLT3evQE2G4szU/YiF6bZTRVbp4fUDRhUpPNkNrToDZNi
	 H7ue5NQ8RnO7REcXiCVZmT3WdpiGFa6fkSi/hwcKL8ZocsW1uLg7w1f6mo3o9HTgo5Tka
	 0+OsiG+6bl194FKGObLEdwe7tLGdAhdQmmt/k8CAMfmQfxInquKcn+n6RtT/fJHzGDi68
	 ZI3EVqxUuzWQgIlw9v+rvqf4eJZLTy9boE0tWdJfa6XdcXh1KFgqBU7xeVkjhRsNKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PG6JiJjy;
	arc=none smtp.remote-ip=115.124.28.170
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com [115.124.28.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD74606A32C
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 09:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD74606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PG6JiJjy
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796118076; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=DolwJWVI8wlx0Xq+mTE8OVEySguuB5plRVunM6HSgXE=;
	b=PG6JiJjyHBwIVUASVTD3daLZsCbNLK9qZiDhP8LO1C5MfuGQJye//bCB6evIjEnN2NnWLxLkkyHjOGQpD2x3KOfQjRxqCa6I4M0rUu4Fpda+QZC90Yoz9cRdefeHBuch+815yCe2kvzEsOkMwp5mYy98/BfhWOf4ejp7yRmEXik=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09639896|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.065667-0.00351377-0.930819;FP=7617729374879889147|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kE3YeJS_1796118074;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kE3YeJS_1796118074 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 17:41:15 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	"Jason Wang" <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Xie Yongji" <xieyongji@bytedance.com>,
	xiongweimin <xiongweimin@kylinos.cn>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost-vdpa: skip unmapped gap in vhost_vdpa_va_map()
Date: Tue,  1 Dec 2026 17:41:14 +0800
Message-ID: <20261201094114.70256-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <OS3PR01MB1025190F5285E8D5EC0BCF66CE7402@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <20261126072414.97199-1-fangxy@xiaopeng.com> <OS3PR01MB102513620123817B5CC67D58CE7402@OS3PR01MB10251.jpnprd01.prod.outlook.com> <OS3PR01MB1025190F5285E8D5EC0BCF66CE7402@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

> Weimin already sent the rollback fix in July [1]. I've asked him for a
> rebased v2, vma_lookup() can go on top of that.

Done, in that order: patch 1 is Weimin's July change rebased onto
v7.4-rc5 with his authorship and Eugenio's Acked-by kept, patch 2 is
your line, with Suggested-by on it.  The gap-skipping is gone.

> vma_lookup() just makes it easier to hit.

Right, and that is what puts patch 1 in front: with patch 2 alone, the
request that fails on a gap takes every mapping of the address space
with it.  The four-state numbers are in the notes of patch 1.

> Are you planning a v3? If not I'm happy to pick it up and keep you
> credited.

Posted just before this reply, as its own thread so that the cover
carries the defect:

https://lore.kernel.org/all/20261201091722.46805-1-fangxy@xiaopeng.com/

Nothing to pick up, thanks - Weimin has the choice to resend patch 1
himself, which I offered him in the cover.  Patch 1 deliberately
carries no Cc stable, for the reason in its notes; patch 2 does.

Thanks again for the pointer and the repro.

Fang Xieyan

[1] https://lore.kernel.org/all/20260716030238.124368-1-xiongwm2026@163.com/
