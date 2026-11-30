Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045048;
	b=MARhAWSViVmWlRkgkI5tVah41hnBAhXJTayYrm5p+zJ7SfPn29y8hu7rc+bVKyGV74Gw
	 uM1Rka9NyBWIGV1B2iokF4DptMbprKkRdmElZM6ErmP6hI8r6WhrXhfFtVcuutLF1ApG2
	 nCZmrxvF0/5In9Ca6dL5vE2A9kxbuXelYgX/xi24GyhhnEwePd2Ay4AI262vb/rJFXQ5t
	 cdpHuD3ItguReD18086RelmBwkZzoBZR59+QZPGlLv4LpUIHxP6aYnRGFZZCH3lQSPM6W
	 l5YEefzqq6Q2iF8q54A+0IhIOrV1QSMMim9SRIzbVu89zBc0DqjYcG0u5VKXRe1skQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vFK4qyaD4M7QoUmfiC5LZJMovPeDqqp18x8cuJbuB4k=;
	b=KkP+wXeQQiBsIa4PQ8z0K0EBvF8ae9j12QBgyF8rWlyYB0RDCNlzn4GAAEj943rV84En
	 17yDGSNUdg7vyAGBz8ImCQG9Q7DUcDy+rMyPJVRTsBRN4Ge/29e9HnMS7x5BIMLAUOaTV
	 +MhFW6Y+VCaJwt3nAbkPDshdSMs5vWwVmUyVyVQl3qeEsgPsqA0PpnB1QJQqmlhZA6y3m
	 6baA1lHGuKIeDJTRZc2fDMeAgnTjqFEZB1ELFpCivBfI94liFogh+9EuqJ0oRt2tVLne+
	 L1pRoQvdcFe7EDUVxUAbIdvCWHOJc0xlxvy2qx6xkSWGg4ltKm/o0i+ivGJn1Xd4Fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=iwxEkLcG;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4194606A33E;
	Mon, 30 Nov 2026 13:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4194606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=iwxEkLcG
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xY1Lx-007hGA-93; Mon, 30 Nov 2026 14:23:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=vFK4qyaD4M7QoUmfiC5LZJMovPeDqqp18x8cuJbuB4k=; b=iwxEkLcG1HqX9gbxwP/LUSpVhz
	GrfV8Ur6bismKDZvAV9ZuGL4vTRBs7nu3IiaeifLEX8PytGOLpwJwweaiFfwHuTIH3SFcfs8f0vxu
	wL7I5iBdNyDe7XYr9tKBXjAxDPjvqyzA6GgH2H9c7KUTATqKrvHeHIqO7Cnlv+4NedVAufKOyOmTF
	ioTkEqtvpP/5e1NOmtoO/9f61HiA80PBv01LNF0ghJagehS/hsq65fQrzQTnqabzQafuHftEhkMRM
	uKcdwJpwpMsntNpwwiYvRyJPEdW4OPMytKQtd/W5JhCHgYnxguSTS1gL/j5dR2njQ2byl8jsNf/m9
	Wo0lMkQQ==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xY1Lp-0003rw-M6; Mon, 30 Nov 2026 14:23:25 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xY1Lg-007pqZ-H5;
	Mon, 30 Nov 2026 14:23:16 +0100
Message-ID: <5f11e584-e8cf-4fa8-8fdf-cdc87235fc0a@rbox.co>
Date: Mon, 30 Nov 2026 14:23:11 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
To: Hu Xinyao <huxinyao@kylinsec.com.cn>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio Perez <eperezma@redhat.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
Content-Language: pl-PL, en-GB
In-Reply-To: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 05:59, Hu Xinyao wrote:
> virtio_transport_close() takes a socket reference and schedules
> vsk->close_work with vsk->close_work_scheduled set.
>
> Once a worker dequeues close_work, WORK_STRUCT_PENDING_BIT is cleared
> before virtio_transport_close_timeout() acquires lock_sock(sk). If a
> peer RST or SHUTDOWN arrives while close_timeout is waiting for the
> socket lock, virtio_transport_do_close(vsk, true) sets SOCK_DONE and
> calls virtio_transport_cancel_close_work(vsk, true), where
> cancel_delayed_work() returns false and skips releasing the close_work
> socket reference and removing the socket.
> 
> When virtio_transport_close_timeout() then acquires lock_sock(sk), it
> sees SOCK_DONE already set, skips virtio_transport_do_close(vsk, false),
> and clears vsk->close_work_scheduled, permanently leaking the socket
> reference (and on OP_RST, leaving the socket in the connected table).

Right, the leak is real. And netdev bot reported it some time ago [1].
Not sure what's the status of that series, though.

[1]
https://lore.kernel.org/netdev/179003303663.2160803.2038691427232135222@kernel.org/

> Call virtio_transport_cancel_close_work(vsk, false) when SOCK_DONE is
> already set so whichever side runs last completes the cleanup.
> 
> Found during a GLM-5.4-assisted code audit and verified manually against
> mainline; compile-tested only (not triggered at runtime).

I'm really curious: did you/GLM try to trigger the leak (and fail), or you
just didn't try triggering it in the first place?

thanks,
Michal

> Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
> ---
>  net/vmw_vsock/virtio_transport_common.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 1e762a4..9dade6e 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
>  		(void)virtio_transport_reset(vsk, NULL);
>  
>  		virtio_transport_do_close(vsk, false);
> +	} else {
> +		virtio_transport_cancel_close_work(vsk, false);
>  	}
>
> -	vsk->close_work_scheduled = false;
> -
>  	release_sock(sk);
>  	sock_put(sk);
>  }
