Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221403;
	b=HeH2VmUGp9RQ9dvROXW3dnHTCeYnqghEdGgNJ7nVXCfabE7fakWnmNUt9d4mzYQsFiDM
	 vz9BlyNmhoHTD2eCFcYHkuHjri2eKZ9Aiy0Sc0TaU70aU95Gpmn/Ssms3mw6CLwq34rR9
	 i1qZwPaL/e9M4+wnxxaDQ/p9wAezpkp2Ij8xc9RqCZyZOLqm1GN3x419Nv8kO2lslBGBF
	 PLED4T1RwlFrEVcDDIBwfMxcDo6tktEzx9t/5u6l92pi4tFr4UgaWult7RZerPkbNFyL9
	 tWWqz5fwYDOGyZUodftfFf05HTmiOTKu+Q8JIS0IiOTrv4qsnSLhnnjT0OOULGzpXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221403;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
	b=C8bo5iqFOk9YNU/WNbFzkUOS0+B2StkfZy2fFba2rsu9t14w5xkgtoaxBu1TBUhIDXGH
	 ZV0hLPmMkxJnDTyTpY6ijs6YGYP6jIsMNPnYxZhfkg2fxJRrE794HGPmC2WFg+6iRCizE
	 js1svO0e/pMmzIRbr+wRZQPXe4urlnHV7DCDDGb04Hio/yPvHYDObQJs6Xs/fz+zdXmEA
	 vwpNqPdlpNRdXNotTOVplzfzBBSPLKLVebLNEZvXl9VlJwX3fgv7G+ZyOHEI5eHFwRi3j
	 P761+oarHdSVpg+dylH8+zOWxrcfi+ajiNh6We+Blp8PE0qF7vkzIFZjWUCSpN+7oHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a78Z/v4X";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD516606A320
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD516606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a78Z/v4X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798221401;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
	b=a78Z/v4XlAr4hJ1M8L3gr6EhtxJPIiDTCsxukRqoFuWfQCFmXdekCOibVcB8pS4s14cXXb
	vvcgQwjDElzScpGVCwFR+1/gt8RrboxPPa/tE/HD1F+aXdL/XHgD+vipWcB4TIKqaervM6
	+R7NlSjUWgQdL5zpfqNvyy6lsyt0xmI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-427-aPij8qCyPjWfctpK-GQmKA-1; Fri, 25 Dec 2026 17:56:39 +0000
X-MC-Unique: aPij8qCyPjWfctpK-GQmKA-1
X-Mimecast-MFC-AGG-ID: aPij8qCyPjWfctpK-GQmKA_1798221398
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so29669285e9.0
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 09:56:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221398; x=1798826198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycosHsovEGIqI3JmkWIYa1jGq0fT4BLTQfKse95Z4rs=;
        b=Bvjuv7GWxV6HKhTWCP7vjFjH6Tru1OY6dwodmPYL11FabwZGHhb5Qm0RZnSICsjCy3
         NB70fvf0Y5uL/PAOHfeLVwfmxdmP+VV6/NIhBHKItfacE5jzI0xm2lXwzDTJU9NEq6SP
         vEGXGNquTxRikjtAOJuzDSuMWxkMHtehx4tdzwciJC7agio0VYHHfKd1mEkICDu35XDw
         Kt5Vj777xMHS1xGHZ2jaIF8Bs0oiw7qYRXwLEtbuWY3y4mtA7r4LZ+qtAtJGKPiHLH0H
         6mTxXqS5Kpm5Iwr/Unht57b2FuamPlKujicZccqkhLWqJot0kNXiUKIXDJsd73KbbpAY
         rgsw==
X-Forwarded-Encrypted: i=1; AL+hErG5LyKO32qt+3B7NGIyfDREcHG1Ryneus0s+CNWQHm/EJvpnBlTpVWjtXs/ewampY0mQbopQ0ktk1T5FotOsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHtQXbPjipErHfB8Pu8jvEjV+he1PJ9z/NErxZiykZYZ4fK3ooc
	m/AdP2japQztXfHbowLinSCe35JMlidAfz9wgXJQGZE9GhCjulkB6oGtpO2pNDHNGtsITr0PVdc
	+q6zldRwSu27LSo5a5BmXGSltBn2MRAaQLCv4efIMc81pHBnfV/dBIPm9WuvVdzkjI96K
X-Gm-Gg: AZFdTZeR86XEsxSamzKqLCx8UxrAMyI3j223ObScjIIOrBU7EQ5G/RxGgy5D9zpw9Z/
	bxrcKfT4aoUhfIWvOdvQ1drj3UZghXtSSLnkDctWwUHIRN98IcY8NjNGSxAsPR+f3dAY+MMS9Pz
	3tJhwANbhHtXZQzKI/AEli8VmTIxIBg00eL9R+AfJAybslhN0lLg3xw7xrZKFOw22VTKKLfwpEN
	7VrqtiOwro0IvD1cbtYO1TCW+PWGMNX86yWkiT3cixevpSp03qCxqBiFWopG9jvtGlcN7ve4crQ
	KJgLegPza7f9eYbZlsOhUfqL+hX9NtjpZZBY9sJOb3Zn9RYWc41Bno+Dzj/vYhdPH+QjMGPJsqL
	2ZYdzkNRF792GrLe8Ba33zmOdlV/NwW2cMXHdXvW4XO+8JsQX6FSu
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr128194775e9.24.1798221398247;
        Fri, 25 Dec 2026 09:56:38 -0800 (PST)
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr128194585e9.24.1798221397696;
        Fri, 25 Dec 2026 09:56:37 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm26036531f8f.33.2026.12.25.09.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:56:37 -0800 (PST)
Date: Fri, 25 Dec 2026 12:56:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vringh: bound indirect descriptors walked per request
Message-ID: <20261225124910-mutt-send-email-mst@kernel.org>
References: <20261225170137.6331-1-bugs@stellman-greene.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261225170137.6331-1-bugs@stellman-greene.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jkAFM4s5MsGZY1fRdOeDX9QbiX0E5mDBvHvCLtSSMtc_1798221398
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 25, 2026 at 12:01:37PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> __vringh_iov() walks an indirect table up to the length its descriptor
> claims. With vdpa_sim_net,

only with vdpa_sim_net?

> a self-looping table claiming 300000 entries

what is special about 300000?

> grows the iovec array past KMALLOC_MAX_SIZE and
> ___kmalloc_large_node() warns:
> 
> [   36.609438] ------------[ cut here ]------------
> [   36.609443] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
> [   36.609470] Modules linked in:
> [   36.609475] CPU: 7 UID: 0 PID: 398 Comm: vDPA sim worker Not tainted 7.4.0 #1 PREEMPT(full)
> [   36.609478] Hardware name: linux,dummy-virt (DT)
> [   36.609479] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> [   36.609482] pc : ___kmalloc_large_node+0x120/0x140
> [   36.609485] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
> [   36.609490] sp : ffff8000828a77a0
> [   36.609491] x29: ffff8000828a77a0 x28: ffffbc93850aa110 x27: 0000000000000000
> [   36.609495] x26: 0000000000800000 x25: 0000000000000000 x24: 00000000ffffffff
> [   36.609498] x23: 0000000000400000 x22: 0000000000800000 x21: 0000000000000001
> [   36.609501] x20: 0000000000000820 x19: ffff0000e9800000 x18: ffff0000e5f80990
> [   36.609504] x17: ffffbc93850aeebc x16: ffffbc93850aadf4 x15: 0000ffbbee4e0400
> [   36.609507] x14: 0000000000000000 x13: 0000000000000000 x12: ffff8000828a76e8
> [   36.609509] x11: 1ffff00010514f3d x10: 0000000000080000 x9 : ffff0000e5f809e0
> [   36.609512] x8 : 1fffe0001cbf0139 x7 : 0000000010000800 x6 : 0000000000000000
> [   36.609515] x5 : 0000000000000000 x4 : ffff0000ca37a200 x3 : ffffbc93850aadf4
> [   36.609518] x2 : 00000000ffffffff x1 : 0000000000000001 x0 : ffffbc93895e2000
> [   36.609521] Call trace:
> [   36.609524]  ___kmalloc_large_node+0x120/0x140 (P)
> [   36.609537]  __kmalloc_node_track_caller_noprof+0x348/0x458
> [   36.609540]  krealloc_node_align_noprof+0x19c/0x360
> [   36.609544]  __vringh_iov+0x854/0xb84
> [   36.609559]  vringh_getdesc_iotlb+0x394/0x778
> [   36.609562]  vdpasim_net_work+0x36c/0xd94
> [   36.609572]  vdpasim_work_fn+0x78/0x170
> [   36.609575]  kthread_worker_fn+0x21c/0x438
> [   36.609587]  kthread+0x36c/0x41c
> [   36.609590]  ret_from_fork+0x10/0x20
> [   36.609596] ---[ end trace 0000000000000000 ]---
> 
> Reject tables over 65536 entries in move_to_indirect(), and stop a
> request after 65536 indirect entries in total. Both cases return
> -E2BIG.

why 65536?

> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Sonnet 5.6; I reviewed
> both of them.
> 
> Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>


This is barely readable.
Can you pls write a commit log that actually explains what is going on?


> ---
> v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com
> v2: add the size check in move_to_indirect(), check for a loop before
> the total, and correct Fixes, as Sashiko's review raised.
> 
> Tested on mainline a3e4404bbb72 in arm64 QEMU with KASAN and vdpa_sim_net:
> the 300000-entry loop warned before and was rejected with no warning after.
> 
> A reproducer is available on request.
> 
>  drivers/vhost/vringh.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
> index 5094715dd8bc..aaf9d48a9582 100644
> --- a/drivers/vhost/vringh.c
> +++ b/drivers/vhost/vringh.c
> @@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
>  		vringh_bad("Invalid indirect len %u", desc->len);
>  		return -EINVAL;
>  	}
> +	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
> +		vringh_bad("Indirect buffer length too big: %u", len);
> +		return -E2BIG;
> +	}
>  
>  	/* We will check this when we follow it! */
>  	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
> @@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
>  			 void *dst, const void *src, size_t len))
>  {
>  	int err, count = 0, indirect_count = 0, up_next, desc_max;
> +	unsigned int indirect_total = 0;
>  	struct vring_desc desc, *descs;
>  	struct vringh_range range = { -1ULL, 0 }, slowrange;
>  	bool slow = false;
> @@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
>  			err = -ELOOP;
>  			goto fail;
>  		}
> +		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
> +			vringh_bad("Too many indirect descriptors in %p", descs);
> +			err = -E2BIG;
> +			goto fail;
> +		}
>  
>  		if (unlikely(desc.flags &
>  			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
> -- 
> 2.53.0
> 
