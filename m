Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328862;
	b=Y/iYmDTrSxEA7btqxct/AOsRivxaG9BNgRtWzQIx0a+s9bl50+TJr/Nzk4eH9CvLpOd0
	 1kI5XjuqcvTqdrbLoP3cDdRuqZ7Tjw4m7r/e0TAUsOcIh/MrREvsSCdf8ohkMePMD67wi
	 6kmwMfLPXnySN4jNUsxBx8LrJ8QYOyeuqobbs9QOXJ6E7skP7S42uX27KiWrZb7Pzut7M
	 8WGGqjJbAtWcoKffJ8aANc/8FERc+wXDojHWAeCYPt5ZKbb6K6q0krSwiCphdNdRrqY2S
	 RuyppgbiB4NINM8t4GSsnUNSJnQIeS9z1R4hJltb+FE0Zi7ULbbLxC3eWVeP4oEdgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xpbMEqqMxBx9KfF69NkN33PzIb4qN5JUWdbEQbZDH0w=;
	b=rT+TBBJcwnLJ9/TDCyywDe8bvxwRjtJZfFo4yFh4vFzlqPGYgvrlBiDREWDDTNjbppmg
	 72CEVg7ZjHyFmRGCnFEAzeEq/5MWKmTFtBJ+P9lAYXQb/PIu/rgB0jAGVA7tcP09/JYI4
	 ExwhEciGHTe4ykLRTdgqcUULJd3ABYmkrw15OUOnRqMVG21sYMgGmPIFqraUhJOnKltPr
	 Tp2vgwu5xNQQPNXXebzhCse8jZ+oVQTjpTQp/DHEQIylxr0YwbbUvxa95E82Mc62AMNAQ
	 pQCtcxmoWwpX9yBsLdsCSMuAqvGxgs4cP/Al736areRw0tz4Hfcqrdwfaj0XlzJTiAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9CmIoLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDB2606A335;
	Thu,  3 Dec 2026 20:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9CmIoLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5381F0092B;
	Thu,  3 Dec 2026 20:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328861;
	bh=xpbMEqqMxBx9KfF69NkN33PzIb4qN5JUWdbEQbZDH0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O9CmIoLHB3QKnWsy7qe2YsOApy2FJejYN1SRm0u74z/YA5CPX0W9DcqNVROUDgYA7
	 PZKMQZDrxltmHES8BjE7u3GX2wcMmKHiKNzg/D5hWsBfvndgboUD87zZPWO/ZAbZaT
	 CjAC4vgoDwWMz7TzaNo11nCmKbFCjOQBvNTtPEjW1CUYpGHlbHzYQ39+uMLWBfBVnO
	 X9O6GtKBvgzD6+t6ITyq9PqqlaK0AgxvmdyBIMs///kVj9YUgTDFlLInoDXz8SSaQB
	 pON620mnxWX4yWJhdiTqVsAzV1c5sG45M4ouWLvMpfZIxN0o5RbjmxIi7EfPWlhQ3g
	 JuQYgU+untlOQ==
Date: Thu, 3 Dec 2026 15:14:18 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Michal Luczaj <mhal@rbox.co>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bryan Tan <bryan-bt.tan@broadcom.com>,
	Vishnu Dasa <vishnu.dasa@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net-next RFC 5/5] vsock/hyperv: constify hvs_transport
Message-ID: <axHNmjE363iBtc/2@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
 <20261203-vsock-constify-transports-v1-5-ed0c08ca9e0c@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vsock-constify-transports-v1-5-ed0c08ca9e0c@rbox.co>

On Thu, Dec 03, 2026 at 05:32:21PM +0100, Michal Luczaj wrote:
> Struct is never modified. Add `const` qualifier, let it be moved to
> read-only section.
> 
> No functional change intended, compile tested only.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>

Reviewed-by: Hamza Mahfooz <hamza@kernel.org>

> ---
>  net/vmw_vsock/hyperv_transport.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
> index 551eabe69014..274b707e0da3 100644
> --- a/net/vmw_vsock/hyperv_transport.c
> +++ b/net/vmw_vsock/hyperv_transport.c
> @@ -862,7 +862,7 @@ int hvs_notify_set_rcvlowat(struct vsock_sock *vsk, int val)
>  	return -EOPNOTSUPP;
>  }
>  
> -static struct vsock_transport hvs_transport = {
> +static const struct vsock_transport hvs_transport = {
>  	.module                   = THIS_MODULE,
>  
>  	.get_local_cid            = hvs_get_local_cid,
> 
> -- 
> 2.56.1
> 
