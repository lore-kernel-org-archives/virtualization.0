Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299662;
	b=C6RBojdCaxP6nhh+Dpl0JbJ3uNgMY+uYKiksl3Zv86F3vS6Jxm/ZAW0aff5RTrkDTjux
	 VSyVAzawReO7avCwL0u3W13cldwXgeoERCzmhT9QxOetZdW3FDQjRyTxJWQVeE3nbyDQi
	 fShtIZt3JY0dV87R/QU910WzqpIJwwVQWWHZ8CLn7pMF5ezaJm5wgSMYxCjMNYfGf0B9l
	 QUzRU8XlDeP3hopGpCSJ9Z6vXBuuchzGMMG1JYqR8zrF2xPFkakrFu0RpilyzdHTEA46b
	 OC+oENC6VVKaJ6cKLDgab9hN7r06F4cx22P2kh60PKoaiGU1WN6yKE2xUAdpFy7t+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299662;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
	b=BY4sLGl/W/HH8W9D5cOYHS3+Yx3r3mKLq0mMDexuKJujAIBMVeeDUdR57f+EVHcRrgel
	 vqW3TASLWs2YpoyzrSb7VZQMyLgLOk3sQDHVl9V1u07k06VBowJ2AYiAWKYE1zSZz1UTC
	 ocQDY2+i8XLN0PE/1zae41cblU/DJjr/CTK2Mbz0eoFTNDIHSwBQp9iA9MAoC2oj+VLfM
	 jLSTxbDfAzgY8rL4n+nAbHIwgMVGP4PJ6aGy8FR4IbESWQ/ZgpgqKV65ildqayva7zWol
	 v+asoCQ/sYcA6PLhjHe2kRIxRUMrbkVWXOlPVqVvTYlDfTn/CNQ22DQs/DVhKHbgJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IGI/nTZ5";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145A5606AA4E
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 12:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145A5606AA4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IGI/nTZ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796299660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
	b=IGI/nTZ5DA1T8Lc9xEQ/Sylu7JAw6Hytr3lSu+530ljS69K7tKBFAKaP96zGy1AI1xhO0D
	2oBk5UprvV5BDtvIGKBq7vwBB+aVx9sVKrBy6BLdTa1Z3y5NjTmKhJgYGuUiAj3XGJ12QR
	3gBNz2q3Wd1++iQjhXtTGsT52p4P/WI=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-312-OFW_ynR_MeyCjJ3pqZ-Z_w-1; Thu, 3 Dec 2026 12:07:32 +0000
X-MC-Unique: OFW_ynR_MeyCjJ3pqZ-Z_w-1
X-Mimecast-MFC-AGG-ID: OFW_ynR_MeyCjJ3pqZ-Z_w_1796299652
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so5247685e9.1
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 04:07:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299651; x=1796904451;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0urAu7jaUUwfABJ0h57RmnESefbsbVbMoGI2xju5oY=;
        b=hDFQ41cvuuwibPOCT2bhn2uFWl3fi0XHDvJIc4of2xt4zshWhK0LWXqCUpoX3WU4Nr
         4wBUd5T5rOvEhFmEeftGGOWlSqNWKNt3/fhCuAcGqUbR1Q5f4Fnq9Tc6pdEDHfWVygxf
         O9Q5881QqCyVnyQ3iLsbWbSBb4O8SCrzJt7plKjLbSNxyX8HHo1MPJsDCD3DEWGq5/Bi
         rxuR3XppSDwHduNsrMtDWmpn9qIW3EJeqyiEMqJy8lU1Q7jTLeBZFL1ccA1BJGnpP5G1
         Z5I1v8w4A/Fmn/dFZBylSECZTf/HYxcoBHKDQM4/wbRCkyWwEwsv2IEwUwvVKFQ9kuFt
         Cs+Q==
X-Forwarded-Encrypted: i=1; AL+hErEGI69C6lgj8ec7xW1KyrVJk/85+vv6cvGmsextPobbxbkx4KxeqyCnoRd540gmZXdGGU5MqSHx40+rwSnbdA==@lists.linux.dev
X-Gm-Message-State: APuU4Z848zKVCEhMhJeZLdq2HUqEOGJ2yNTwxM/s6zFDhweHKqHwByjm
	YLtQrQDNzVnkFXkipKBTeCRPRYv5h+2yxAjl4CWNv24wbiE28ybeJO5daEAFbiChDvCbZGbezZP
	7nkeNkY5kX8G3HK9sg53a5D4cpaQV8Zc1ZnptT/WozjazT/1wWaQUEF7YBJW1pQqFajaQ
X-Gm-Gg: AZFdTZfYtVNy/BuK0SSIxO6SvuO9iMZ0BIkdOZJsD/whW8eGrXy8rK6yNEPelE800MB
	b5sTpqMlV5Yv6jg0ZMsyo0R8ga43/ecDtYc8prr8Nc/aF1WHvVDc+j32Tl885kHRT+lomwlq4WI
	bw/BDgLpQ+K+en/R4AVHpijyTtYJ/u8nFjb+EIsL4EQi5PwlkPIpa46W4IsEpyAm9CXY+o5Z5kJ
	/z7ZgXG/w0SghuNQWYMRYIfulyARsUrwle6mGb55XhdUWql9x6ekbFDz/2jzXsziI6n3nmLQKVS
	ZJSc699NCpiR28Qtmp+aECIwU3BL2KKltoxEVqbEjjHnVlS2H3Z9XvPRkvpdjItgsTnknS5Dl7d
	CZ3NLLQTQc5RBbH3FYKEDEvgxPGEHTabh9pUfpFD9tA==
X-Received: by 2002:a05:600c:848d:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbe198418fmr31646705e9.10.1796299651264;
        Thu, 03 Dec 2026 04:07:31 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbe198418fmr31646225e9.10.1796299650665;
        Thu, 03 Dec 2026 04:07:30 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm77457735e9.5.2026.12.03.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:07:29 -0800 (PST)
Date: Thu, 3 Dec 2026 07:07:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Tao Cui <cui.tao@linux.dev>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mike Christie <michael.christie@oracle.com>,
	Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	linux-mm@kvack.org, akpm@linux-foundation.org, cuitao@kylinos.cn
Subject: Re: [PATCH v3] vhost: account the per-device kernel allocations to
 memcg
Message-ID: <20261203070711-mutt-send-email-mst@kernel.org>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261203120106.2607381-1-cui.tao@linux.dev>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: a05vdTK6IZpLLgOhrQ30Fp8Jy5SEIbqAkXn8Ym5NWXc_1796299652
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 08:01:06PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Everything except the worker struct is allocated with plain GFP:
> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
> count, the pending message nodes, the vhost_net/vhost_vsock device
> structs with their fallback to vmalloc, the vhost-scsi device struct
> and its vq arrays at open, the per-vq tag bitmap and command pools
> sized by max_cmds and inline_sg_cnt, the target array at
> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
> sized by config.len.  The worker has been accounted since the
> vhost_task conversion.
> 
> A container that can open /dev/vhost-net, /dev/vhost-vsock,
> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
> with passthrough, holds roughly 150KB of resident kernel memory per
> device after SET_OWNER, and a vhost-scsi device holds a few hundred
> KB more once its per-vq command pools are built.  Charge the rest the
> same way the worker already is.  Per-command allocations in the
> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
> which drivers/vdpa also calls, stay uncharged.
> 
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>


what tree is this against?

error: sha1 information is lacking or useless (drivers/vhost/net.c).



> ---
> Changes in v3:
> - extend the accounting to the vhost-scsi and vhost-vdpa backends,
>   whose allocations follow the same per-device pattern, per Stefano's
>   review on v2
> - rebased on next-20261202; the net/vsock/vhost.c hunks are identical
>   to v2, carrying Michael's and Bobby's acks from the earlier versions
> Link to v2: https://lore.kernel.org/r/20261120054517.526275-1-cui.tao@linux.dev
> 
> Changes in v2:
> - rebased on next-20261118, where the vq->nheads allocation now uses
>   kmalloc_objs(); the flag addition follows the new form.  No
>   functional change.  Carries Michael's Acked-by from v1.
> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
> ---
>  drivers/vhost/net.c   | 14 ++++++++------
>  drivers/vhost/scsi.c  | 23 +++++++++++++----------
>  drivers/vhost/vdpa.c  | 14 ++++++++------
>  drivers/vhost/vhost.c | 17 +++++++++++------
>  drivers/vhost/vsock.c |  5 +++--
>  5 files changed, 43 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f76..36f76327610b 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -249,7 +249,7 @@ vhost_net_ubuf_alloc(struct vhost_virtqueue *vq, bool zcopy)
>  	/* No zero copy backend? Nothing to count. */
>  	if (!zcopy)
>  		return NULL;
> -	ubufs = kmalloc_obj(*ubufs);
> +	ubufs = kmalloc_obj(*ubufs, GFP_KERNEL_ACCOUNT);
>  	if (!ubufs)
>  		return ERR_PTR(-ENOMEM);
>  	atomic_set(&ubufs->refcount, 1);
> @@ -302,7 +302,8 @@ static int vhost_net_set_ubuf_info(struct vhost_net *n)
>  		if (!zcopy)
>  			continue;
>  		n->vqs[i].ubuf_info =
> -			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV);
> +			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV,
> +				     GFP_KERNEL_ACCOUNT);
>  		if  (!n->vqs[i].ubuf_info)
>  			goto err;
>  	}
> @@ -1340,17 +1341,18 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>  	struct xdp_buff *xdp;
>  	int i;
>  
> -	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			 __GFP_ACCOUNT);
>  	if (!n)
>  		return -ENOMEM;
> -	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX);
> +	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX, GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		kvfree(n);
>  		return -ENOMEM;
>  	}
>  
>  	queue = kmalloc_array(VHOST_NET_BATCH, sizeof(void *),
> -			      GFP_KERNEL);
> +			      GFP_KERNEL_ACCOUNT);
>  	if (!queue) {
>  		kfree(vqs);
>  		kvfree(n);
> @@ -1358,7 +1360,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>  	}
>  	n->vqs[VHOST_NET_VQ_RX].rxq.queue = queue;
>  
> -	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH);
> +	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH, GFP_KERNEL_ACCOUNT);
>  	if (!xdp) {
>  		kfree(vqs);
>  		kvfree(n);
> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
> index 8beeff06a7a7..ca1bbb95f4a5 100644
> --- a/drivers/vhost/scsi.c
> +++ b/drivers/vhost/scsi.c
> @@ -2020,18 +2020,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  	if (svq->scsi_cmds)
>  		return 0;
>  
> -	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
> +	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
>  			      NUMA_NO_NODE, false, true))
>  		return -ENOMEM;
>  	svq->max_cmds = max_cmds;
>  
> -	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds);
> +	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
>  	if (!svq->scsi_cmds) {
>  		sbitmap_free(&svq->scsi_tags);
>  		return -ENOMEM;
>  	}
>  
> -	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
> +	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
> +				   GFP_KERNEL_ACCOUNT);
>  	if (!svq->upages)
>  		goto out;
>  
> @@ -2040,7 +2041,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  
>  		if (vs->inline_sg_cnt) {
>  			tv_cmd->sgl = kzalloc_objs(struct scatterlist,
> -						   vs->inline_sg_cnt);
> +						   vs->inline_sg_cnt,
> +						   GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->sgl) {
>  				pr_err("Unable to allocate tv_cmd->sgl\n");
>  				goto out;
> @@ -2050,7 +2052,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>  		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
>  		    vs->inline_sg_cnt) {
>  			tv_cmd->prot_sgl = kzalloc_objs(struct scatterlist,
> -							vs->inline_sg_cnt);
> +							vs->inline_sg_cnt,
> +							GFP_KERNEL_ACCOUNT);
>  			if (!tv_cmd->prot_sgl) {
>  				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
>  				goto out;
> @@ -2101,7 +2104,7 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
>  	}
>  
>  	len = sizeof(vs_tpg[0]) * VHOST_SCSI_MAX_TARGET;
> -	vs_tpg = kzalloc(len, GFP_KERNEL);
> +	vs_tpg = kzalloc(len, GFP_KERNEL_ACCOUNT);
>  	if (!vs_tpg) {
>  		ret = -ENOMEM;
>  		goto out;
> @@ -2380,7 +2383,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>  	struct vhost_virtqueue **vqs;
>  	int r = -ENOMEM, i, nvqs;
>  
> -	vs = kvzalloc_obj(*vs);
> +	vs = kvzalloc_obj(*vs, GFP_KERNEL_ACCOUNT);
>  	if (!vs)
>  		goto err_vs;
>  	vs->inline_sg_cnt = vhost_scsi_inline_sg_cnt;
> @@ -2389,15 +2392,15 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>  	nvqs += VHOST_SCSI_VQ_IO;
>  
>  	vs->old_inflight = kmalloc_objs(*vs->old_inflight, nvqs,
> -					GFP_KERNEL | __GFP_ZERO);
> +					GFP_KERNEL_ACCOUNT | __GFP_ZERO);
>  	if (!vs->old_inflight)
>  		goto err_inflight;
>  
> -	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs);
> +	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vs->vqs)
>  		goto err_vqs;
>  
> -	vqs = kmalloc_objs(*vqs, nvqs);
> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vqs)
>  		goto err_local_vqs;
>  
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c729efd108d0..9a5bd454fe7b 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -120,7 +120,7 @@ static struct vhost_vdpa_as *vhost_vdpa_alloc_as(struct vhost_vdpa *v, u32 asid)
>  	if (max_iotlb_entries <= 0)
>  		return NULL;
>  
> -	as = kmalloc_obj(*as);
> +	as = kmalloc_obj(*as, GFP_KERNEL_ACCOUNT);
>  	if (!as)
>  		return NULL;
>  
> @@ -385,7 +385,7 @@ static long vhost_vdpa_get_config(struct vhost_vdpa *v,
>  		return -EFAULT;
>  	if (vhost_vdpa_config_validate(v, &config))
>  		return -EINVAL;
> -	buf = kvzalloc(config.len, GFP_KERNEL);
> +	buf = kvzalloc(config.len, GFP_KERNEL_ACCOUNT);
>  	if (!buf)
>  		return -ENOMEM;
>  
> @@ -1159,7 +1159,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			!(vma->vm_flags & (VM_IO | VM_PFNMAP))))
>  			goto next;
>  
> -		map_file = kzalloc_obj(*map_file);
> +		map_file = kzalloc_obj(*map_file, GFP_KERNEL_ACCOUNT);
>  		if (!map_file) {
>  			ret = -ENOMEM;
>  			break;
> @@ -1521,7 +1521,7 @@ static int vhost_vdpa_open(struct inode *inode, struct file *filep)
>  	if (r)
>  		goto err;
>  
> -	vqs = kmalloc_objs(*vqs, nvqs);
> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		r = -ENOMEM;
>  		goto err;
> @@ -1689,7 +1689,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>  	    (vdpa->ngroups > 1 || vdpa->nas > 1))
>  		return -EOPNOTSUPP;
>  
> -	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			__GFP_ACCOUNT);
>  	if (!v)
>  		return -ENOMEM;
>  
> @@ -1711,7 +1712,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>  	v->dev.release = vhost_vdpa_release_dev;
>  	v->dev.parent = &vdpa->dev;
>  	v->dev.devt = MKDEV(MAJOR(vhost_vdpa_major), minor);
> -	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs);
> +	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs,
> +			      GFP_KERNEL_ACCOUNT);
>  	if (!v->vqs) {
>  		r = -ENOMEM;
>  		goto err;
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 2d0238aacc6a..f62ff9e5aa24 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -526,10 +526,14 @@ static long vhost_dev_alloc_iovecs(struct vhost_dev *dev)
>  
>  	for (i = 0; i < dev->nvqs; ++i) {
>  		vq = dev->vqs[i];
> -		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV);
> -		vq->log = kmalloc_objs(*vq->log, dev->iov_limit);
> -		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit);
> -		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit);
> +		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV,
> +					    GFP_KERNEL_ACCOUNT);
> +		vq->log = kmalloc_objs(*vq->log, dev->iov_limit,
> +				       GFP_KERNEL_ACCOUNT);
> +		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit,
> +					 GFP_KERNEL_ACCOUNT);
> +		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit,
> +					  GFP_KERNEL_ACCOUNT);
>  		if (!vq->indirect || !vq->log || !vq->heads || !vq->nheads)
>  			goto err_nomem;
>  	}
> @@ -2052,7 +2056,8 @@ static long vhost_set_memory(struct vhost_dev *d, struct vhost_memory __user *m)
>  		return -E2BIG;
>  	if (max_iotlb_entries <= 0)
>  		return -EINVAL;
> -	newmem = kvzalloc_flex(*newmem, regions, mem.nregions);
> +	newmem = kvzalloc_flex(*newmem, regions, mem.nregions,
> +			       GFP_KERNEL_ACCOUNT);
>  	if (!newmem)
>  		return -ENOMEM;
>  
> @@ -3414,7 +3419,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
>  {
>  	/* Make sure all padding within the structure is initialized. */
> -	struct vhost_msg_node *node = kzalloc_obj(*node);
> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
>  	if (!node)
>  		return NULL;
>  
> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 03a3b833640d..b31262a2b11f 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -719,11 +719,12 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
>  	/* This struct is large and allocation could fail, fall back to vmalloc
>  	 * if there is no other way.
>  	 */
> -	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> +	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
> +			     __GFP_ACCOUNT);
>  	if (!vsock)
>  		return -ENOMEM;
>  
> -	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs));
> +	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs), GFP_KERNEL_ACCOUNT);
>  	if (!vqs) {
>  		ret = -ENOMEM;
>  		goto out;
