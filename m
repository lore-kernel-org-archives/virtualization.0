Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438425;
	b=fj4RZ2Aaxh+3ItkW5+dZGktBsC8w9snXdD6L6S0AAXxiYuOWCgRXrzdmxu/7p0LrtOPC
	 t0iQM81Iz5Qx6wB5YaA8eiAbWZZfbuDT6cGaxLlU7d7rG/ardQBDLcFsoxTSwVVCZ1ZD+
	 6p0FvIrq5+jj9XbPYBPB8+dpR0znszi9Qg4yosfgJJZ106advrqu8N7lINe0JEP2/ExAk
	 Qx2mghEMtejMIX9iHAwoyl+DCrD9m0y2jdbZk1Yo4z3thLIet1ftPPgkkr4JWnEJWUd/O
	 DOcn26xpiGvs2c0BaniJESgEzMeoDDbNn6jbVf3/LH2fSHy8Def/IrjW5QSr6Z981xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438425;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OQDAQDE4FVFfCr7rNgYKlNZkTXUC2vrg7ET+ea7VDNM=;
	b=yE0xrH59BTBfXTNM2Vlopd1WAV3pP0ZbYG3pADVfhE/08SiL3mls6iGXuZBnn7GaO8AT
	 H2mpkCa+0LEZGbA7cdbfwURxv4szTyyFvTH76pzjb/WtjlYpwRNWT82g8osKl2t9P2WUW
	 UfXSnxVy/3bqS/e3n/gMAPt9IQIALymnIeeaorvqSDTZB6QVZjBcHnfQyTKEN5mjjlrvn
	 Mv430Lw/tzQhTm5uesfUvaJRLH3DWmE75DqwKgD2nLT6hUcQFmFWTybTIwtz9KIbuJ3x8
	 Qbyrf3EVuFad/YBltYUdZBts1MDNfI+5HKoesgmX3DDRgV7dRFZgHxdGEk/LXm4/8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XM1K8MY9;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF398606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF398606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XM1K8MY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=XM1K8MY9lI4jwdL0DdjV3uGJPbvwOH+uvqO9l/bvd9WXpMYAp/ZfvAxI2YzNdfjgM+J6ng4NKi/dw
	 eNjhay0PZf7NSfjXFK1bGkMWPp2KRCrmTzqTsAUdLpB5N8bqWwEy/zKDd4hBc1mzmYci/fGakCaoyg
	 6fxBHCgaF9EAmh3M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b31fe0ffe0-b1ce9;
	Mon, 28 Dec 2026 14:13:35 +0800 (CST)
X-RM-TRANSID:2ee26b31fe0ffe0-b1ce9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b31fdfb84a-63a0e;
	Mon, 28 Dec 2026 14:13:35 +0800 (CST)
X-RM-TRANSID:2ee96b31fdfb84a-63a0e
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v6 3/3] virtio_net: keep the XDP program across suspend
Date: Sun, 27 Dec 2026 22:13:07 -0800
Message-ID: <20261228061315.14533-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-289931@kernel.org>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com> <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com> <sashiko-outbox-289931@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Severity: High]
> Can recreating the virtqueues in virtnet_setup_vqs() cause a heap
> out-of-bounds write into rq->xsk_buffs on resume?

[ ... ]

> When the fill queue has more entries than the shrunk ring size,
> xp_alloc_new_from_fq() writes xdp_buff pointers past the end of
> rq->xsk_buffs.

Yes, I can reproduce it: with the RX ring reduced to 64 before the bind,
KASAN reports a slab-out-of-bounds write in xp_alloc_batch() on resume.

Please don't apply this patch. v7 will only have the MAC and VLAN patches,
and I will rework this one separately.

> [Severity: Medium]
> Can removing the bpf_prog_put() loop here leak vi->max_queue_pairs
> references to the attached bpf_prog on virtnet_remove()?

> [Severity: Medium]
> Can dropping rtnl_lock() before err_destroy_pools race free_unused_bufs()
> with virtnet_xsk_pool_disable()?

Both look right from the code, I have not reproduced them. The rework will
cover them.

> [Severity: Medium]
> Does zeroing vi->sq[i].intr_coal here break the invariant with
> vi->sq[i].napi.weight on devices with VIRTIO_NET_F_VQ_NOTF_COAL?

This is not new: without the patch, resume allocates zeroed queues and
sets the same weight. Restoring the coalescing settings is a separate fix.

I will look at the other points in the rework too.

pw-bot: cr


