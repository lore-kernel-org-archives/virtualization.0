Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661794;
	b=nbR/ZULL2gfVqhLXCxFqJCFCFxXOt5G6ay2tcWHSKgDiwDEPLA3BT4TV3/mTYlua+DvD
	 NPmvCK536M98csy1ZB54gv6O3Bs5+p5tVrx3Ie+6U2gD9/GvvuezStpWXe13U1Kzx8NES
	 GW/KECp8aWUM+qaS9da6IbJi9/q+mdpDpC1RV6CPILXgQOmO5IkbI271H+DY7RwUySzqf
	 z0aRYChsqfosnKycuIAg4N+m+HwSqM2N9rscXj1mW48yZwq+OGD32Tjv7YUXv5tLhDd7b
	 U6u6iC1InroYxQmrdI5mA5g3Mb/RhHVow316j9KwVYjvQjBHCdmO8CjeDlcYAEn5G0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qY5UkJ+00OnNbf5ye7kOGUfHy1bIhiU8foh15zNoRRo=;
	b=zDDYcvWwLxEgmsMIE276Z10hjpEWuRoveIR9EtedDnj2+1xUD/mitw+nvsgpNQ8FTRcp
	 OWJ1ZLFl9F5ZaT3kfpQ1u/GjIa7ukp4sb4CfGaosvsMzl81gj8otRFv0N7vBNlSA1zSR7
	 C3CWw7F4z/jEsmQNsFmAD96nBmQHVHjD9ZG8pTsMeo+OSjfwsiOmCvCc/w6hQgDYVUHn7
	 BuKFSdMVIcP7xhzVV+Y5On1k76mfaX3C+YmJtzeeS6qvrgiGskyBm92sTIqQ5CQYOqCZb
	 QyYwba0ErtQbsWppeWt2S9C6vyEZZeUnzN+rvxdwDw7WlXEsyBwbLZcFHpLZ9J/OPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKmfKtkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18785606A31F;
	Wed, 30 Dec 2026 20:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKmfKtkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19A61F000DA;
	Wed, 30 Dec 2026 20:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661793;
	bh=qY5UkJ+00OnNbf5ye7kOGUfHy1bIhiU8foh15zNoRRo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iKmfKtkSRjGuee1KvzQWqMrmtT5Nf82lHY9bAupvj2UxbBffAvHTLsPjZU23kbdIl
	 zi8YE00jXDBfs2C2i1P8K4jgtfITOuvduR/gNpCZIxcbGKNcf3E3BguD/RsKDerLtb
	 J7UZmRPPFdg/27vERuZIqKxZclV/+nie5e2pNATWwcZXQWFEnpncnx5B5zny8pCNtI
	 1rRZATjBENknu90STqYSUxCIR6Zu3aSENiumvtECvlZrs+1Z45R8oxS+ysICEpgMEc
	 fRs1q01KvASxZrfgZBPaYaXULaMpKtgE6fyXE2AaNCLiEJC2H0TqKoxZZcHm9E16+n
	 mg5oiDLZ7DR2g==
Date: Wed, 30 Dec 2026 12:16:32 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang"
 <jasowangio@gmail.com>, "Eugenio =?UTF-8?B?UMOpcmV6?="
 <eperezma@redhat.com>, "Paolo Abeni" <pabeni@redhat.com>, "Haishuang Yan"
 <yanhaishuang@cmss.chinamobile.com>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>
Subject: Re: [PATCH net v3] virtio_net: fix teardown and queue access after
 a failed restore
Message-ID: <20261230121632.6bdd9c58@kernel.org>
In-Reply-To: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 27 Dec 2026 06:12:37 +0000 Jiaming Fan wrote:
> On suspend, freeze tears down the queues. If restore then fails, the
> queues are gone but the driver does not know it. Reading the stats later
> uses the freed queues (use-after-free), and unbinding the driver does
> the teardown a second time (oops).
> 
> freeze sets the detached flag on the netdev, and it stays set until
> restore succeeds. So use that flag: if it is set, do not touch the
> queues.
> 
> Open and attach must be atomic, so do both under RTNL. Otherwise close
> can run after open but before attach. It still sees a detached netdev,
> so it does nothing, and NAPI stays enabled on a netdev that is down.
> 
> Found by an AI code review agent while looking at the virtio_console fix
> for the same failure [1]. Reproduced in QEMU by injecting an allocation
> failure with failslab; the kernel was not modified. The reproducer
> passes with the fix. The kernel selftests were not run.

Maybe this is correct but I think we should step back and first ask what
state we want to leave the device in after failed resume.
My intuition is that we should unregister or at least close the dead
netdev?

> @@ -5830,17 +5857,24 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtio_device_ready(vdev);
>  
> +	rtnl_lock();
>  	if (netif_running(vi->dev)) {
> -		rtnl_lock();
>  		err = virtnet_open(vi->dev);
> -		rtnl_unlock();
> -		if (err)
> +		if (err) {
> +			rtnl_unlock();
>  			goto err_destroy_pools;
> +		}
> +	} else {
> +		/* The device may have been closed while detached, leaving the
> +		 * queues stopped by detach. Attach only wakes a running device.
> +		 */
> +		netif_tx_start_all_queues(vi->dev);

We are starting queues on a device which is not open?
The comment you(r LLM) added is impenetrable to my human mind.
It should explain why you're starting queues on a closed device.
-- 
pw-bot: cr
