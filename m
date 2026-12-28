Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460570;
	b=X/1/wQxhdsE9J7Mk5z9HADG42IMafvSz4EGFsGOL6lJCZagS9pf4LswjUcxRdZHT7Ofp
	 iD8/k9QwkdU9CkPd1P67WWT2RnlJrrYPtN71ZPb6RCVDsSFvFmmBxI0dC+zQ858vRqtjQ
	 NZaymKOCQNDXObGItAuX6bmyFKUJFFKzS6HGvb7hUNzr7yyG7JZBQGAjI2O6XShMkem2I
	 zXb72O48fbmfQwo4WK0zjdnG7MjrTRVZKiz952DijnylsZzcEeNy+Bk39qLu8oo5H74R7
	 H2x1xy7LsGiJQZppwjpD75DBMixGShM6yqd34KtNQKaaGhM7NzPtVogPnXbG/oHb+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460570;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
	b=Tx85Sjy1SJELO9x6tWqadSJ6qFRk5TwQhYB2E5HozVBAeZi5t/5uTd5/e7uBD7OxTONC
	 bdtOOk2k5HnIShwawPAIrBm+IBdY1oeYYELSBO9IDrnuIyNw3F4kM5l/yOV7UALwlSIPA
	 VyvKMJsSxEslZD5gTWGaKHA+fZbgSKUA5DOleGgdF39rASaI/mJwz8TUB1vzO00CUjTN9
	 kD2PJvRNY+UxrQZxYDnkL/Oxyrnz3T8DjqImCLx88IRIrLw7z2GZ1SUmnclwde3Qhx1yD
	 C0Q0mZO/gPzfE2tWZaCq5Ua955QBw0ZSJTlmd3NPDsyyNG1QKHbJNTYjXDeM05Hy1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=frdQgHMJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C509606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 12:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C509606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=frdQgHMJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798460568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
	b=frdQgHMJvuTLnTVNIbrEG+EYy9oBfN3MoiMJsXtDeCPxJVfYH9GM00VcosVizBFEyF3s/S
	PgB6XbN8flxiP5W7SP9fyfezFf1zts3MixuV2IDiHfll1ndJVLgV3QdELGzWxP7RQTxR3Z
	CtJ5as+qAR6zUc5DIXw+mRVYLrLfzSY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-478--MvY8UojMMCbNQOGeV8Kyw-1; Mon, 28 Dec 2026 12:22:46 +0000
X-MC-Unique: -MvY8UojMMCbNQOGeV8Kyw-1
X-Mimecast-MFC-AGG-ID: -MvY8UojMMCbNQOGeV8Kyw_1798460566
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso4364702f8f.3
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 04:22:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460565; x=1799065365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
        b=FOxUYRlKX3wkA28IylINtKggoa8yT141Ev2iIJ02tcvcWx1EwbcuRKruuDjbCd7kIV
         OnH30G3CMRWXfcQdbJYPT8hgk3CvNkPylIZFxkVwMUeriHbyzVSlszFVi5cSGka0ZNza
         CeLSF+xzvf235rr8ENeLaeMq2NU0bsWZtPvz4CviPNe55mssgz97zbUxi8HMpOJy6esQ
         TdQBOE9xHjH9jA2fn/ueXQrIfjAw3heLu7nEmEYrQSt4xu8M5u1NtVs6Fj4U9IfHeolL
         bpgjrENoMt604lUzAFUhy+957WHnDEiQEpiHy2dTNyWkjI2MAePumUsuWxUVHv1D9CbM
         63xQ==
X-Forwarded-Encrypted: i=1; AL+hErH7MLhe7DSXB5paby/4bNjdltkL01RSbDKVzSkZaFdLt88qMQXLk5nn0kJ+lrXLsmIiSo9JZQvdwJEj9jijCA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHO0er+u96tbHe2oMXWh2OiE8P/sy6IZXDNWweyNavLJyiPyp2r
	tIxg+3PINDdQF9OYu7GUT66Pu3H0Kee0PJI7BBUASAg2LlYwmiFfF5EvHGr6wQq4ncl72mY0IMW
	1Ob2XF0iRMcWlAWqfGzDcQbdtF0LX6+YbdrvWL2Z2k/3tvKRHEh2PwvyMIZ5oKly7PnOH
X-Gm-Gg: AZFdTZeQppQJaivoK8Hpo/0bHUCV8VrEX+w79jW8TAn/rla+I5/XoZ+9yLk7czLZr2H
	hZ55wzukEboCRI/q9NxUz7hHKzkpLsdkb/0wFi39lQLndfyqDbfYCgHPby0eN2q/qtKmd3TvTDr
	9rLqEvuLs+RyUvjOKKtxYjln76pfKXBSxDgl4r7HFAEDq/rY9AzTu36vZ1woSyUDhGDOag3Uy0M
	Lnb1RLHhzpJ3VuT8Yz6Gd545DGjSJyQOUrzUlocE4CFfAyTijiY+0ZVKWI3//L0A+bawJs+EFHb
	lG/r+6HAxQDQzPgCnM6CSNaha6fX7EuQSGaVisglkjQ8/JqLxsX2b5tFRMO9MczNAXQI6zmXQWl
	Tx8ReRoFdT4fjOI1upMXUT9MyPAkjuZdtXxVf1VU1ThjA89qE0IBYfg==
X-Received: by 2002:a05:6000:d8c:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4f00e1d8e8bmr23221339f8f.56.1798460565423;
        Mon, 28 Dec 2026 04:22:45 -0800 (PST)
X-Received: by 2002:a05:6000:d8c:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4f00e1d8e8bmr23221289f8f.56.1798460564762;
        Mon, 28 Dec 2026 04:22:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm52046731f8f.6.2026.12.28.04.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:22:44 -0800 (PST)
Date: Mon, 28 Dec 2026 07:22:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: netdev@vger.kernel.org, jasowang@redhat.com, pabeni@redhat.com,
	virtualization@lists.linux.dev, parav@nvidia.com, yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, jgg@ziepe.ca,
	kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	edumazet@google.com, gal@nvidia.com, tariqt@nvidia.com,
	jiri@nvidia.com, feliu@nvidia.com
Subject: Re: [PATCH net 1/2] virtio_pci: Fix admin virtqueue use-after-free
 after driver unbind
Message-ID: <20261228072034-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261222153907.3967572-2-shshitrit@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261222153907.3967572-2-shshitrit@nvidia.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jGBR8WhwUUfUyFst2414yxFQmJWXmg-VfQ0lf59rGIo_1798460566
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 05:39:06PM +0200, Shahar Shitrit wrote:
> vp_del_vqs() frees the admin virtqueue but leaves vp_dev->admin_vq.info
> pointing to the freed memory. When the virtio type specific driver
> unbinds from the virtio device, the PF remains bound to virtio-pci,
> so virtio_vfio_pci can still send admin commands through it for its VFs.
> 
> For example, unloading virtio_net from the PF and then stopping a VM
> with a VF bound to virtio_vfio_pci triggers an admin command to stop
> the VF. This command accesses the freed admin virtqueue and crashes
> the host.
> 
> The pointer used to be cleared on deletion, under the same lock that
> admin commands ran under, so such a command failed with -EIO. The
> cited commit removed both, assuming that no VF exists once the admin
> virtqueue is deleted. That is not the case. The admin virtqueue
> belongs to virtio-pci, but it is deleted with the other virtqueues
> when the type specific driver unbinds. The VFs are removed only when
> virtio-pci itself unbinds from the PF.
> 
> Clear admin_vq.info under the admin virtqueue lock when deleting the
> queue, and check it under the same lock before sending a command.
> Return -EIO if the queue is gone, and skip admin virtqueue cleanup
> if it has already been deleted.
> 
> Fixes: 4199107e3912 ("virtio_pci_modern: treat vp_dev->admin_vq.info.vq pointer as static")
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> Reviewed-by: Feng Liu <feliu@nvidia.com>
> ---
>  drivers/virtio/virtio_pci_common.c | 11 +++++++++--
>  drivers/virtio/virtio_pci_modern.c | 15 ++++++---------
>  2 files changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
> index 79d3395f37050..806d26dedc8d9 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -274,11 +274,18 @@ void vp_del_vqs(struct virtio_device *vdev)
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_vq_info *info;
>  	struct virtqueue *vq, *n;
> +	unsigned long flags;
>  	int i;
>  
>  	list_for_each_entry_safe(vq, n, &vdev->vqs, list) {
> -		info = vp_is_avq(vdev, vq->index) ? vp_dev->admin_vq.info :
> -						    vp_dev->vqs[vq->index];
> +		if (vp_is_avq(vdev, vq->index)) {
> +			spin_lock_irqsave(&vp_dev->admin_vq.lock, flags);
> +			info = vp_dev->admin_vq.info;
> +			vp_dev->admin_vq.info = NULL;
> +			spin_unlock_irqrestore(&vp_dev->admin_vq.lock, flags);
> +		} else {
> +			info = vp_dev->vqs[vq->index];
> +		}
>  
>  		if (vp_dev->per_vq_vectors) {
>  			int v = info->msix_vector;
> diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
> index 28ccb2130e277..107f3d868aa79 100644
> --- a/drivers/virtio/virtio_pci_modern.c
> +++ b/drivers/virtio/virtio_pci_modern.c
> @@ -85,10 +85,6 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
>  	unsigned long flags;
>  	int ret;
>  
> -	vq = admin_vq->info->vq;
> -	if (!vq)
> -		return -EIO;
> -
>  	if (opcode != VIRTIO_ADMIN_CMD_LIST_QUERY &&
>  	    opcode != VIRTIO_ADMIN_CMD_LIST_USE &&
>  	    !((1ULL << opcode) & admin_vq->supported_cmds))
> @@ -97,10 +93,11 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
>  	init_completion(&cmd->completion);
>  
>  again:
> -	if (virtqueue_is_broken(vq))
> -		return -EIO;
> -
>  	spin_lock_irqsave(&admin_vq->lock, flags);
> +	vq = admin_vq->info ? admin_vq->info->vq : NULL;
> +	if (!vq || virtqueue_is_broken(vq))
> +		goto unlock_err;
> +
>  	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);


Actually... wow. GFP_KERNEL under a spinlock. And we never noticed.
The locking has to be rethought here.


>  	if (ret < 0) {
>  		if (ret == -ENOSPC) {
> @@ -354,10 +351,10 @@ static void vp_modern_avq_cleanup(struct virtio_device *vdev)
>  	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
>  		return;
>  
> -	vq = vp_dev->admin_vq.info->vq;
> -	if (!vq)
> +	if (!vp_dev->admin_vq.info)
>  		return;
>  
> +	vq = vp_dev->admin_vq.info->vq;
>  	while ((cmd = virtqueue_detach_unused_buf(vq))) {
>  		cmd->ret = -EIO;
>  		complete(&cmd->completion);
> -- 
> 2.49.0
> 
