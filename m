Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116288;
	b=Rl4ziEuxoqJGMEENl1ftzHZEbW+29tCGwmVk2vBNhfEb83Mxc5dkRQzHD0S0I/JcThbA
	 CzgVSUv61+7xXkaBmZn0lZCjMZxPBnhI6VUb5j8JAU5VoIO9NXNBk/ZskNVLoAISI/76H
	 yLat865QZkw3VbYb19Ky47B8+jQSSYtxiJ+3DyL578daSm6FvFiFrOWgd1AEHD0YP+MXq
	 4byaZS6eiGpdi/eGUexFFBhydG24HUoMqRJxiIvbEU45kFdeAMc8m2d627O9NpH4pg5Km
	 2qC0QNymzqmNW2jt6DJ7S80bNFsAliObwF9lCXdhQHpOFgq2xebZ/igAwqF+s7wtLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116288;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=DEnNFAYW8RdXVqgCKUUws2VnFmldr+eU9xa1bi8APFA=;
	b=uAuWV7XINuCsbPM5aihg90oC5qC8nErMgn3YZ5oaqGD8jUQgRHPAGIxiQVHIBbtDWeXk
	 BWoz3P9Gag80wEEaUPwZ+kb8QoYTC03OCVw0/I7Spiff3wGQLFRxqIYTgIddLFT/CqVJF
	 DtXxg3B1RW6AytdhlW+G7lMsOaTsxq0ciEK6dhHpOmg/d5Cp2C1yLXfWjdg6jMQvEHrpx
	 s/NwhFeyaqV+W1VqHCXqJ2MzKMc4c11LtIj2sx3zrSkkbOH5MHWqZTEq6jM2qfq6eslRV
	 KBlX/IpBgzrwtYGMKpRBHNKVbsz8wVqRXklmC1TkDtQiZWHliVF5pPH4PIhngjAd8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B58606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 09:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz17t1796116221t86a973db
X-QQ-Originating-IP: vL52l8WBeguuA4zWT7Rw0TYwfXmZzWnsKtaMV62zKtI=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 17:10:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8012552839979731237
EX-QQ-RecipientCnt: 16
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Michal Luczaj <mhal@rbox.co>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with peer close
In-Reply-To: <5f11e584-e8cf-4fa8-8fdf-cdc87235fc0a@rbox.co>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
	<5f11e584-e8cf-4fa8-8fdf-cdc87235fc0a@rbox.co>
Date: Tue, 01 Dec 2026 18:10:17 +0900
Message-ID: <2FB3056DCC961268+1796116217.35099.848-huxinyao@kylinsec.com.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MtsTqXe/+NGfKQTl+CrA+sXc8GRQOTgJAAW4Lor5H6HJeZtNHPfvZQA/
	emau0MEPQsPAEppXF6bftiU6We4ljmqzZLYa6NCx1bvcah19rdNCOfgTDmmSyKKnwiLsXFS
	CMj7wZUc6X+iF44wiTZXmr/CdmrUBJid677qhxW8b5yztH7/X2KShiB+H0bh/iFyOxDN71I
	Qpq2y5rkKv9DgHVQ0NOCSUjzwzafI0YhtAASk6RS3KIdSIRzCnnhWL8ZDSpFyyZJZ7v7oVf
	NRrYkt1Pm3cqKvoCZDRGwODNX/CA4Iq3IrkEaQZMw5vjkhaRXQOPQ9jLzyWNaWRGpH2YLug
	S+lPoxjm87k0IaaUuwpUM3EJVtGdHIHGdFVTCRoh6Ok0697k9p7r8JWlt/mefUaGAQrFxVi
	EeSEfceejHYpWTqSYw4mR19OU3fZoH1y/tX9ALJPxkwZKxn0uvO/CvqYYWZ6/BrLAajAyat
	71RAl9bTIimrteN84BDBtO6VCdqcWikxJCi9ThXVFHmzOxhKP49bf1PR19Dswt0RCfKlGUu
	ubNfKInv77NftqAhea6cMeS6Q3ok0NXG/pwcgFMSf2+H/wmzkZB/AqoB2iV50UXHixRgavI
	mlgSMBwZY3CWVzPwrCfsjb4LoW+6WAvYEqavHmyv2xTJtGL15mTSuZbWKeXrm+DCsl5IVcq
	yVHslg+r8ZPy+OErINlhPVLUYUY5szOHYY4MAE5ThBWEUdGacLKwznGajyLsbTmn0+tQ0TS
	xJvJF0cwoMJMfNirpd88Um63dcYiksE9XqeG5jOxiLGuX3/+NmRb1X/OgDb0U85GKCsWLxf
	IyLgI7+52bUl4wA9nnuAkkp5r61p6YT46AxlbDJmZMVub4wLkchPcH7JFj9IQX4I8ohxh20
	fVRDcbItqKBW8pA0koY+Q9mZrZ1k/dzkPkOCQq3OdTlZmQNznWW13Z3KFLgCVWvyHdVrilh
	Fl+kqazMlPwb1mgTRYScd+AJ4+CgmIL/vtoApjmisB6C1H04CoWI+p+4ErcomfJJwi05pqz
	Bkq7kOFlMUYjVjh4NXvums+Atju125p2hFOduMNg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

On Mon, Nov 30, 2026 at 02:23:11PM +0100, Michal Luczaj wrote:
> Right, the leak is real. And netdev bot reported it some time ago [1].
> Not sure what's the status of that series, though.
>
> [1]
> https://lore.kernel.org/netdev/179003303663.2160803.2038691427232135222@kernel.org/
>
> > Found during a GLM-5.4-assisted code audit and verified manually against
> > mainline; compile-tested only (not triggered at runtime).
>
> I'm really curious: did you/GLM try to trigger the leak (and fail), or you
> just didn't try triggering it in the first place?

Hi Michal,

Thanks for checking this and for the pointer to [1]!

To answer your question honestly: we didn't try triggering it at runtime
before sending v1 -- GLM-5.4 flagged the window between work dequeue
(clearing WORK_STRUCT_PENDING_BIT) and lock_sock(sk) during a static
audit pass, and we manually traced virtio_transport_close_timeout() vs
virtio_transport_do_close(vsk, true) against mainline and compile-tested
the patch.

Looking at current net / net-next, virtio_transport_common.c still skips
cleanup in virtio_transport_close_timeout() when SOCK_DONE is already
set, so virtio / vsock_loopback / vhost-vsock remain affected. We also
booted a QEMU kernel with CONFIG_VSOCKETS_LOOPBACK=y, CONFIG_KASAN=y,
and CONFIG_PROVE_LOCKING=y to verify the close paths with the fix
applied. Happy to follow up with a regression test under
tools/testing/vsock/ if that would be useful.

Best regards,
Hu Xinyao
