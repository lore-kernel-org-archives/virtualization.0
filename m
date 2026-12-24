Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128476;
	b=Fwj5NEu0OwwIVXeNozXWgaPHbHytmLx13V4EbtnHc5uPzptBtIATux8YGNkS7h3Q9r0X
	 4FZs+Hwrp5LKV9yMbhAM5uPuoM0AyH6Y+4uXnz1cczmcTUvsS12YboYb2Tnu3uHKz2FMc
	 auV9zZvgLgzU6MlN6KctTN3b681DydE5248gqTtZU+H6nTik28LBHVLa7aPvEoC2ZBE71
	 r6kUITNfMpsm5s9QxkoWhcsgn/mum2U1wpjJT+k1Me61tdbAe1Godu4C7TFYO78mcXFlZ
	 1wFig0OKFJW96MrNR9VM5K9sA0v2Nv36fBai3/cDdOZdHBNJ9URTD7Sd32DPM4y8D0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Z+2sViKd+K6sEadCt5KHc67KrlMzyZaEAKGYQvrxmVg=;
	b=s3UjCqx4g86Pu/aDPc9mXgkEzG0LPxtktfCBG3Vwo+Ls4s86dKGnKq4gkI7G1Fg5Hyv7
	 XQqJeQnJz8FI0D/fn8og2CNEmgZ/3SXy8fcvWtObui+rWIjvl7FKHzIlweI+vTKop1edu
	 HyTu/wzoqUPAeRfOhMitFeWhiw0/9jhBa/e15ALgRaVcVq+gA5jsrln4BK4bOvGaqorGz
	 k2b2WnQnYXg5ICsVhr7hGLnC5ynaH7XTnkLosSV2UEkVZXE/X/5bcx0sVGy8SUT0/p+m5
	 BoDc3A3RQUEMZy9ZnTMw5qRGUXwfHSm8suwY4UIlG5EUsS0oRqFRrqe19otEtWiX2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hxRPFpjf;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB6C606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 16:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hxRPFpjf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Z+
	2sViKd+K6sEadCt5KHc67KrlMzyZaEAKGYQvrxmVg=; b=hxRPFpjffnUao8lFRr
	XTmD8tCA5c73df61jGkdqj416RB+aQtFblk7IU37+ZV2LQ4OxMx+ojOsfx7HJz3C
	AK0BQIOw1OCSeMeyrktBqzBYrdQ3DOAjFqFlfo9MLP/EFPbb0nKx305kdbmoAHiv
	w3W7yi1vUox0sMPlnrLIaQlfk=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3n3ZCQy1r_nHqQQ--.41486S2;
	Fri, 25 Dec 2026 00:07:40 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: netdev-bot+sinfo@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Cc: Mingshu Liu <17868388227@163.com>,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn
Subject: Re: [PATCH] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Fri, 25 Dec 2026 00:07:27 +0800
Message-Id: <20261224160727.77416-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179812733961.3287.4598153950591738642@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com> <179812733961.3287.4598153950591738642@kernel.org>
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
X-CM-TRANSID:_____wD3n3ZCQy1r_nHqQQ--.41486S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKrWrArWkWrWxGw4UAryDGFg_yoW3AFX_W3
	9rXw4rtrn5Jw48AF1UAa1IvryxJws7u3WfXrn3Xw1ft343Zw129rWqga4Fv3ZrCF4UJw1f
	Jr1qqw4qkr1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRu6wZUUUUUU==
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6g0K8WstQ00r6AAA3X

Hi,

The issue was found while testing virtio-net feature and config
combinations.

The device offered VIRTIO_NET_F_MAC, VIRTIO_NET_F_MRG_RXBUF,
VIRTIO_NET_F_STATUS and VIRTIO_NET_F_GUEST_CSUM. It did not offer
VIRTIO_NET_F_GUEST_ANNOUNCE or VIRTIO_NET_F_CTRL_VQ. The config
status field was 0xaa, so VIRTIO_NET_S_ANNOUNCE was set.

virtnet_config_changed_work() handled that bit without checking
GUEST_ANNOUNCE, called virtnet_ack_link_announce(), and
virtnet_send_command_reply() hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
The guest oopsed.

A device that does not negotiate GUEST_ANNOUNCE should not be able
to crash the guest by setting this status bit. The driver should
ignore the bit unless the feature was negotiated.

Thanks,
Mingshu Liu

