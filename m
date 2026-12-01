Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112689;
	b=MxOApfr63z1eZRGKTvGEl8wKi4Ku5rmlVsAWk4QAVP1S2xgDAf9C0wqoUkNE8TDiKHMt
	 5EGtXWouHoRhxJusd7mdHrkFEefzFd24g61TCW9CIG30hgLNSR5dU7vQwhiClLCbFeF5s
	 NcIjH1lOwpW5Si52IY7WFJFuaPdi7XdzTt9vnKamyznYf4guZjH3Qoyw+HpW0NO8lpBgz
	 KzXdJdi0AhouAiejdanPGAZJTOeUL1a+oU/D+WsqP/Z4BPfZ+9QPd3/9Mq2xljkKJD96C
	 fOlDOufent3CgL6Nqy3bMXD0vA4MwVe26oBv2PSi/fwJt6DGxX79jhMPwVTNYXkcEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112689;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVP3Dqysb6uLKOFJtBtHi1Irre+DOvzR9y8d4rAjdnM=;
	b=3YXiTKs5z2ngaskVV7w8zy45akScNySwW2JOEshQbnvQS0eVUlnPqWUXT0kF4bnBQH48
	 RlYgk7T/kAJhxYt9gHKBJ7NOBN2ifZl1H9CnNZl0qo2RU2iKvSKeFmuVBVnS23dJCPt1u
	 k0y5F+fC+ZtZ+rQ9nfZQRPahApMiaK/XWBj02Cy0VjVNfov0rDfNSqVAmVAWo+ofBPsPd
	 sdRr5t+ht7D42XnRC7e9z0P46bK9UeObrry4tbssAW4KmSC32zA7e/SLGdsliUfxUj1Cq
	 zgq8tUUtNh6bEQ5I72Ez5Eu+VTtEO0JfPtgVPkJ9LEiJGu+XvyWBfNc3iWYA61deE5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555B7606A327;
	Tue,  1 Dec 2026 08:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cab33a9eed5e11f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:35ec6d3a-080a-43d3-98f5-4fbe68028ae2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:c7e4a32641bed213d1ddb7d8b6c9973c,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|136|865|898,TC:nil,Content:0|15|50
	|99,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cab33a9eed5e11f19a56ed5b684f684d-20261201
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 652966874; Tue, 01 Dec 2026 16:11:20 +0800
Message-ID: <19f7d367-4ca8-4c4d-a36d-0e365059ba39@kylinos.cn>
Date: Tue, 1 Dec 2026 16:11:17 +0800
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
Subject: Re: [PATCH v2 2/4] virtiofs: don't abort DAX removemapping on
 allocation failure
To: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev
Cc: German Maglione <gmaglione@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
References: <20261130143728.326871-1-mszeredi@redhat.com>
 <20261130143728.326871-2-mszeredi@redhat.com>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <20261130143728.326871-2-mszeredi@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Miklos,

On 30/11/2026 22:37, Miklos Szeredi wrote:
> dmap_removemapping_list() allocates an array of fuse_removemapping_one
> entries to batch the FUSE_REMOVEMAPPING request, and returns -ENOMEM if
> that fails.
> 
> The batch array is only a convenience: dmap_removemapping_one() already
> sends a single entry entirely from the stack.  Move it above
> dmap_removemapping_list() and use it to remove the ranges one at a time
> when the array cannot be allocated.  That is slower, but it cannot fail
> for lack of memory, and it only happens under memory pressure.
> 
> While at it, initialize ret, which was left uninitialized if the list
> passed in was empty.  The current caller checks for that beforehand, so
> this is not a bug today.
> 
> Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
> Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
> ---
>  fs/fuse/dax.c | 49 +++++++++++++++++++++++++++++++------------------
>  1 file changed, 31 insertions(+), 18 deletions(-)
> 
> diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
> index e20a5ae6fecc..c5bbb5d91026 100644
> --- a/fs/fuse/dax.c
> +++ b/fs/fuse/dax.c
> @@ -248,18 +248,46 @@ static int fuse_send_removemapping(struct inode *inode,
>  	return fuse_simple_request(fm, &args);
>  }
>  
> +static int dmap_removemapping_one(struct inode *inode,
> +				  struct fuse_dax_mapping *dmap)
> +{
> +	struct fuse_removemapping_one forget_one;
> +	struct fuse_removemapping_in inarg;
> +
> +	memset(&inarg, 0, sizeof(inarg));
> +	inarg.count = 1;
> +	memset(&forget_one, 0, sizeof(forget_one));
> +	forget_one.moffset = dmap->window_offset;
> +	forget_one.len = dmap->length;
> +
> +	return fuse_send_removemapping(inode, &inarg, &forget_one);
> +}
> +
>  static int dmap_removemapping_list(struct inode *inode, unsigned int num,
>  				   struct list_head *to_remove)
>  {
>  	struct fuse_removemapping_one *remove_one, *ptr;
>  	struct fuse_removemapping_in inarg;
>  	struct fuse_dax_mapping *dmap;
> -	int ret, i = 0, nr_alloc;
> +	int ret = 0, i = 0, nr_alloc;
>  
>  	nr_alloc = min_t(unsigned int, num, FUSE_REMOVEMAPPING_MAX_ENTRY);
>  	remove_one = kmalloc_objs(*remove_one, nr_alloc, GFP_NOFS);
> -	if (!remove_one)
> -		return -ENOMEM;
> +	if (!remove_one) {
> +		/*
> +		 * The ranges are not reusable until the server has dropped
> +		 * the mappings, and the request is never retried, so failing
> +		 * here would take them out of use for good.  Fall back to

With the current virtiofs implementation, these ranges are reusable even before 
the server has dropped the mappings, and failing here wouldn't permanently 
take them out of use. Perhaps we could update this comment to reflect the 
current behavior.

Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks,
Li Wang


