Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673505;
	b=CBlSO3IIeNE0OujeraOiMVFJDr7u/mq9jeqRNfcLgSTdc6/YTjEZHwF8+MXUd9ATgFgW
	 oXBlbKKUgQlEEBkVb69sZKdjfRlAhwJjFA0Nb3zpiA+JVXiQHaFMw6jNWhq69hx9vRWFa
	 rkkjY51ZeB7ZN7s903X47dw8UBE1FCRltq1MHoI4pdozR6Cg2Zlm41217Rho3lUdE2loL
	 +J9hzrNDvyeGB54aO8aD2iw8bh2b/yT463bvk21i3/uft27WwBnuAUWEZZaOkcbbboQmT
	 ll4PsXSAGPPqrtkdZFG3kUqlmSPNFgmGUljBbOPf+SlKxwYFZOhq18X0qYVOMGR+ALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673505;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=xHCxF91BvGQpXN2sdB1vKFBMmq7O9kSZYA/hrBpKM5Y=;
	b=virFGt9TSe5LnD/zprgFlYKoV/yzpd4tye0eT67NEC17QILgJk0Wqjl1nIZWM1bl2AFy
	 heWBjYbuXXs8qxAWyaP69rCtTLc6u2Zz3lNFOgRaFqnBtGVxpUDHQc6tALStDfI95PiPQ
	 grUlAvQ057EN6hyKIVuImNZZ9HVJTpIpSgHttItK6+kL2GoTlInSqd4bvaHWhnhCynK9r
	 TTEGak7z0EQpr9u138xAz54V61NfZiTvluHKav+4qlzCdIFdXeWmY/rWwBHzj1t50xPOt
	 5ojiyCCJs/HbNPfRcT7zn9m58Qaae1tPbcOQL8GFXz4dcWCB/02EbaHV4JzkGskwsLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cuksgJZw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA7F606A31C
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 19:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA7F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cuksgJZw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796673503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHCxF91BvGQpXN2sdB1vKFBMmq7O9kSZYA/hrBpKM5Y=;
	b=cuksgJZwX2xizWJ07mpAxVwxFl4WKchVpmO4B9bzj07B6v0Rskbb3GQBLZT9zFr4uspPi1
	IWg7Xk4cbUMgfGW0eRsdwLlCXxT7DDfmZiUr5zY2YQCjX0A/pWdzuhaZYy0ehcuojdiCJ0
	QjVHGjcGZq1UrN5a7XyVEjq4vb04VTM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-304-APTdCm-BML6n-YgG6pOiVw-1; Mon,
 7 Dec 2026 19:58:21 +0000
X-MC-Unique: APTdCm-BML6n-YgG6pOiVw-1
X-Mimecast-MFC-AGG-ID: APTdCm-BML6n-YgG6pOiVw_1796673500
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 78BBA180539F;
	Mon,  7 Dec 2026 19:58:19 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D3C3B2EF;
	Mon,  7 Dec 2026 19:58:15 +0000 (UTC)
Date: Mon, 7 Dec 2026 20:58:13 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Alberto Faria <afaria@redhat.com>
Cc: linux-block@vger.kernel.org, virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>, Jens Axboe <axboe@kernel.dk>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Wang <jasowangio@gmail.com>
Subject: Re: [PATCH v3 1/2] virtio_blk: add fua write support
Message-ID: <axcP1YaWJJ-6UrjX@redhat.com>
References: <20261125083947.263216-1-afaria@redhat.com>
 <20261125083947.263216-2-afaria@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261125083947.263216-2-afaria@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: bsf1zZN1-480UvZ_QR4outiRiUo3mwe0MxodGkdsmDs_1796673500
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 25.11.2026 um 09:39 hat Alberto Faria geschrieben:
> Add the new virtio-blk request FUA flag uapi definitions and
> corresponding virtio-blk support.
> 
> Signed-off-by: Alberto Faria <afaria@redhat.com>
> ---
>  drivers/block/virtio_blk.c      | 29 +++++++++++++++++++++++++++--
>  include/uapi/linux/virtio_blk.h | 13 +++++++++++--
>  2 files changed, 38 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb68..7ee2e6a6a591b 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -248,7 +248,10 @@ static blk_status_t virtblk_setup_cmd(struct virtio_device *vdev,
>  		return BLK_STS_NOTSUPP;
>  
>  	/* Set fields for all request types */
> -	vbr->out_hdr.ioprio = cpu_to_virtio32(vdev, req_get_ioprio(req));
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS))
> +		vbr->out_hdr.flags = 0;
> +	else
> +		vbr->out_hdr.ioprio = cpu_to_virtio32(vdev, req_get_ioprio(req));
>  
>  	switch (req_op(req)) {
>  	case REQ_OP_READ:
> @@ -258,6 +261,11 @@ static blk_status_t virtblk_setup_cmd(struct virtio_device *vdev,
>  	case REQ_OP_WRITE:
>  		type = VIRTIO_BLK_T_OUT;
>  		sector = blk_rq_pos(req);
> +		if ((req->cmd_flags & REQ_FUA) &&
> +		    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> +		    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA))

These two conditions repeat a few times. If you have to respin for some
other reason, maybe worth having a virtblk_has_fua(vdev).

> +			vbr->out_hdr.flags |= cpu_to_virtio32(vdev,
> +				BIT(VIRTIO_BLK_REQ_FLAG_OUT_FUA));
>  		break;
>  	case REQ_OP_FLUSH:
>  		type = VIRTIO_BLK_T_FLUSH;
> @@ -1151,10 +1159,17 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
>  	virtio_cwrite8(vdev, offsetof(struct virtio_blk_config, wce), i);
>  
>  	lim = queue_limits_start_update(disk->queue);
> +
>  	if (virtblk_get_cache_mode(vdev))
>  		lim.features |= BLK_FEAT_WRITE_CACHE;
>  	else
>  		lim.features &= ~BLK_FEAT_WRITE_CACHE;
> +
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS) &&
> +	    virtio_has_feature(vdev, VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA) &&
> +	    !(lim.features & BLK_FEAT_ZONED))
> +		lim.features |= BLK_FEAT_FUA;

I don't think it causes any practical problems, but in case someone else
knows that there is in fact one, I just want to point out that this code
can in theory result in the unusual configuration of advertising
BLK_FEAT_FUA, but not BLK_FEAT_WRITE_CACHE. The pattern in other drivers
I looked at suggests that they would make BLK_FEAT_FUA dependent on
virtblk_get_cache_mode(), too.

Both of my points shouldn't lead to incorrect behaviour, so:

Reviewed-by: Kevin Wolf <kwolf@redhat.com>

